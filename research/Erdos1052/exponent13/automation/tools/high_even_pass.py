"""Take one or more source-checked Lean steps from a pinned fork checkpoint."""
import argparse
import json
from pathlib import Path
from datetime import datetime, timezone
import contextlib
import fcntl
import threading
import hashlib
import re
import signal
import os
import shlex
import shutil
import subprocess
import sys
import tempfile
import time
from zipfile import ZipFile
from fork_sync import fetch, head, git_hash, publish, key, inventory

TOOLS=Path(__file__).resolve().parent


def command(argv,cwd=None):
    cmd=list(map(str,argv)); print('$ '+shlex.join(cmd),flush=True)
    subprocess.run(cmd,cwd=cwd,check=True)

def unpack(source, dest):
    dest.mkdir(parents=True,exist_ok=True)
    with ZipFile(source) as archive:
        for name in archive.namelist():
            if name.endswith('/'):continue
            path=dest/key(name)
            path.parent.mkdir(parents=True,exist_ok=True)
            path.write_bytes(archive.read(name))

def sequential(a):
    begin=time.monotonic()
    work=a.work.resolve(); version=head()[0]; project=work/'project'; copy=work/'fork'
    folder=a.branch
    index_path=folder+'/cache/index.json'
    source_path=folder+'/sources.zip'
    fetch(copy,[source_path,index_path],version)
    src=copy/source_path;cache=copy/folder/'cache'; idx=copy/index_path
    info=json.loads(idx.read_text())
    payloads=[folder+'/cache/blobs/'+h+'.bin' for h in info['blobs']]
    if payloads:fetch(copy,payloads,version)
    unpack(src,project)
    command([sys.executable,project/'audit.py'],cwd=project)
    mathroot=a.mathlib_root.resolve() if a.mathlib_root else project
    if not a.mathlib_root and not (project/'.lake/packages/mathlib').is_dir():
        command(['lake','exe','cache','get'],cwd=project)
    lean=subprocess.check_output(['lake','env','which','lean'],cwd=mathroot,text=True).strip()
    settings=['--source',src,'--cache',cache,'--lean',lean,'--mathlib-root',mathroot]
    command([sys.executable,TOOLS/'checkpoint.py','restore',*settings,'--destination',project])
    if a.restore_only:
        print('Restored pinned fork snapshot '+version,flush=True);return
    modules=json.loads((project/'audit/manifest.json').read_text())
    order=(project/'modules.txt').read_text().splitlines()
    wanted=set()
    def visit(n):
        if n in wanted:return
        for sub in modules['modules'][n]['imports']:visit(sub)
        wanted.add(n)
    for n in (a.target or modules['targets']):visit(n)
    done=0
    while done<a.max_modules:
        missing=wanted-set(info['modules'])
        if not missing or (done and time.monotonic()-begin>=a.soft_seconds):break
        ready=[n for n in missing if set(modules['modules'][n]['imports']) <= set(info['modules'])]
        if not ready:raise RuntimeError('No unverified module has verified prerequisites.')
        # Preserve the full dependency graph. Choose a small ready step instead of
        # repeatedly timing out while rebuilding the first monolithic ancestor.
        name=min(ready,key=lambda n:(n not in a.target,
            not n.startswith(('EvenSharp383','EvenW383')),
            (project/modules['modules'][n]['source']).stat().st_size,n))
        previous=git_hash(idx.read_bytes())
        command([sys.executable,project/'replay.py','--target',name,'--mathlib-root',mathroot,'--object-audit'],cwd=project)
        command([sys.executable,TOOLS/'checkpoint.py','build',*settings,'--state',project/'replay-state'])
        updated=json.loads(idx.read_text())
        if name not in updated['modules']:raise RuntimeError('Completed module missing from checkpoint: '+name)
        with tempfile.TemporaryDirectory(dir=work) as staging:
            stage=Path(staging); (stage/folder/'cache/blobs').mkdir(parents=True)
            shutil.copy2(idx,stage/index_path)
            for h in set(updated['blobs'])-set(info['blobs']):
                f=h+'.bin';shutil.copy2(cache/'blobs'/f,stage/folder/'cache/blobs'/f)
            # The saved snapshot may advance in parallel. Never replace a newer checkpoint.
            try:
                commit,_=publish(stage,'Checkpoint '+folder+' module '+name,expected={index_path:previous})
            except RuntimeError as exc:
                if not any(word in str(exc) for word in ('changed','Concurrent')):raise
                from merge_to_fork import reconcile
                commit,_=reconcile(folder,cache,src,mathroot,lean,work/'merge')
                print('Merged concurrent proof checkpoints.',flush=True)
                print('Durably saved '+name+' at '+commit,flush=True)
                return
        print('Durably saved '+name+' at '+commit,flush=True)
        info=updated;done+=1
    print('Completed and published '+str(done)+' new modules.',flush=True)
    if wanted<=set(info['modules']):
        for n in (a.target or modules['targets']):
            command([sys.executable,project/'replay.py','--target',n,'--mathlib-root',mathroot,'--object-audit'],cwd=project)


def options(argv=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--work',required=True,type=Path)
    parser.add_argument('--branch',choices=('high-even','joint-47'),default='high-even')
    parser.add_argument('--mathlib-root',type=Path)
    parser.add_argument('--target',action='append',default=[])
    parser.add_argument('--reserve',action='append',default=[],help='Leave this module to a different worker.')
    parser.add_argument('--restore-only',action='store_true')
    parser.add_argument('--jobs',type=int)
    parser.add_argument('--soft-seconds','--budget-seconds',dest='soft_seconds',type=int)
    parser.add_argument('--max-modules',type=int)
    parser.add_argument('--full-replay',action='store_true',help='Use the long high-even budget and check up to 444 modules.')
    parser.add_argument('--run-id',help='Unique run ID for fork claims, evidence and publication.')
    a=parser.parse_args(argv)
    if a.branch=='joint-47' and (a.jobs not in (None,1) or a.full_replay or a.reserve):
        parser.error('joint-47 supports its sequential replay; parallel/long presets are high-even options')
    if a.jobs is None: a.jobs=3 if a.branch=='high-even' else 1
    if a.soft_seconds is None: a.soft_seconds=7200 if a.full_replay else 300
    if a.max_modules is None: a.max_modules=444 if a.full_replay else (12 if a.branch=='high-even' else 2)
    if min(a.jobs,a.max_modules,a.soft_seconds)<1: parser.error('positive budgets and jobs required')
    if a.run_id is None: a.run_id=datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')+'-'+a.branch
    if not re.fullmatch(r'[A-Za-z0-9_-]{1,110}',a.run_id): parser.error('run ID must be a safe single filename')
    return a

def wanted_modules(manifest,targets,reserved,passed):
    mods=manifest['modules']; chosen=set()
    unknown=(set(targets)|set(reserved))-mods.keys()
    if unknown: raise ValueError('Unregistered module names: '+', '.join(sorted(unknown)))
    def visit(n):
        if n in chosen:return
        chosen.add(n)
        for d in mods[n]['imports']:visit(d)
    for n in targets or manifest['targets']:visit(n)
    return chosen-set(reserved)-set(passed)

@contextlib.contextmanager
def invocation_lock(work):
    work.mkdir(parents=True,exist_ok=True)
    with (work/'portable-pass.lock').open('a') as guard:
        try:fcntl.flock(guard,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except BlockingIOError:raise RuntimeError('Another portable invocation is using this work directory')
        # Direct and portable schedulers share the coordinator lock.
        with (work/'coordinator.lock').open('a') as existing:
            try:fcntl.flock(existing,fcntl.LOCK_EX|fcntl.LOCK_NB)
            except BlockingIOError:raise RuntimeError('An existing coordinator is already using this work directory')
        yield

def link_blob(source,destination):
    if destination.exists():
        if source.stat().st_size!=destination.stat().st_size or hashlib.sha256(destination.read_bytes()).hexdigest()!=source.stem:
            raise ValueError('Existing pack differs from its immutable name: '+str(destination))
        return
    try:os.link(source,destination)
    except OSError:shutil.copy2(source,destination)

def restore_cache(work,copy,version,src,info,mathroot,lean):
    cache=work/'cache'; cache.mkdir(exist_ok=True)
    primary=copy/'high-even/cache'
    (cache/'blobs').mkdir(exist_ok=True)
    snapshots=sorted(n for n in inventory(version) if n.startswith('high-even/snapshots/') and n.endswith('.json'))
    if snapshots:fetch(copy,snapshots,version)
    donors=[]
    covered=set(info['modules'])
    for file in snapshots:
        path=copy/file; raw=path.read_bytes(); donor=json.loads(raw)
        if re.fullmatch(r'[a-f0-9]{64}',path.stem) and hashlib.sha256(raw).hexdigest()!=path.stem:
            raise ValueError('Immutable snapshot digest differs: '+file)
        if donor['identity']!=info['identity']:continue
        donors.append((len(donor['modules']),file,donor))
    required=set(info['blobs']); selected=[]
    for _,file,donor in sorted(donors,key=lambda z:(-z[0],z[1])):
        if set(donor['modules'])-covered:
            selected.append((file,donor));covered.update(donor['modules']);required.update(donor['blobs'])
    paths=['high-even/cache/blobs/'+b+'.bin' for b in sorted(required)]
    if paths:fetch(copy,paths,version)
    for b in required:link_blob(primary/'blobs'/(b+'.bin'),cache/'blobs'/(b+'.bin'))
    shutil.copy2(primary/'index.json',cache/'index.json')
    for file,donor in selected:
        with tempfile.TemporaryDirectory(dir=work,prefix='immutable-') as tmp:
            incoming=Path(tmp); (incoming/'blobs').symlink_to((cache/'blobs').resolve(),target_is_directory=True)
            shutil.copy2(copy/file,incoming/'index.json')
            command([sys.executable,TOOLS/'merge_checkpoint.py','--cache',cache,'--incoming',incoming,
                     '--source',src,'--mathlib-root',mathroot,'--lean',lean])
    return cache

def finish_process(process):
    if process.poll() is not None:return
    # Compilers live in the same private process group as the coordinator.
    os.killpg(process.pid,signal.SIGTERM)
    try:process.wait(timeout=15)
    except subprocess.TimeoutExpired:
        os.killpg(process.pid,signal.SIGKILL);process.wait()

def launch(a,work,src,mathroot,lean,baseline,heartbeat):
    run=work/'runs'/a.run_id
    run.mkdir(parents=True,exist_ok=False)
    base=run/'baseline.json';base.write_bytes(baseline)
    done=run/'producer-done'
    launchfile=TOOLS/'parallel_high_even.py'; pumpfile=TOOLS/'checkpoint_pump.py'
    arg=['--work',work,'--tools',TOOLS,'--source',src,'--lean',lean,'--mathlib-root',mathroot]
    cmd=[sys.executable,launchfile,*arg,'--jobs',str(a.jobs),'--budget-seconds',str(a.soft_seconds),
         '--max-modules',str(a.max_modules)]
    for n in a.target:cmd+=['--target',n]
    for n in a.reserve:cmd+=['--reserve',n]
    pump=[sys.executable,pumpfile,*arg,'--baseline',base,'--publisher',TOOLS/'publish_parallel.py',
          '--launcher',launchfile,'--journal',run/'publication','--run-id',a.run_id,
          '--watch-seconds','2147483647','--producer-done',done,'--max-final-retries','3']
    guard=TOOLS/'replay_process_guard.py'
    for path in (launchfile,pumpfile,TOOLS/'publish_parallel.py',guard):
        if not path.is_file():raise FileNotFoundError('Missing portable component '+str(path))
    print('$ '+shlex.join(map(str,pump)),flush=True)
    guarded=[sys.executable,str(guard),str(os.getpid())]
    publisher=subprocess.Popen(guarded+list(map(str,pump)),start_new_session=True)
    worker=None
    try:
        print('$ '+shlex.join(map(str,cmd)),flush=True)
        worker=subprocess.Popen(guarded+list(map(str,cmd)),start_new_session=True)
        while worker.poll() is None:
            if publisher.poll() is not None: raise RuntimeError('Checkpoint pump exited before the coordinator: '+str(publisher.returncode))
            heartbeat()
            time.sleep(1)
        done.touch()
        while publisher.poll() is None:
            heartbeat()
            time.sleep(1)
        if worker.returncode:raise subprocess.CalledProcessError(worker.returncode,cmd)
        if publisher.returncode:raise subprocess.CalledProcessError(publisher.returncode,pump)
    finally:
        if worker is not None:finish_process(worker)
        done.touch()
        finish_process(publisher)

@contextlib.contextmanager
def renew_during_pass(lease,enabled):
    from replay_lease import REFRESH_SECONDS
    stopped=threading.Event()
    lost=[]
    def maintain():
        while not stopped.wait(REFRESH_SECONDS):
            try:lease.change('renew')
            except Exception as exc:
                lost.append(exc);return
    def check():
        if lost:raise RuntimeError('Replay lease could not be renewed; stopping before further promotion') from lost[0]
    thread=threading.Thread(target=maintain,name='fork-lease-refresh',daemon=True)
    if enabled:thread.start()
    try:yield check
    finally:
        stopped.set()
        if enabled:thread.join()

def parallel_pass(a):
    from replay_lease import FULL, Lease
    basework=a.work.resolve()
    # Keep any prior unpublished outbox and proof receipts intact when a workspace is reused.
    work=basework/'passes'/a.run_id if any((basework/p).exists() for p in ['cache/index.json','runs','outbox']) else basework
    if work!=basework and work.exists():raise RuntimeError('Prior invocation already has this run ID: '+str(work))
    work.mkdir(parents=True,exist_ok=True)
    project=work/'project';copy=work/'fork'
    version=head()[0];folder='high-even';source_path=folder+'/sources.zip';index_path=folder+'/cache/index.json'
    fetch(copy,[source_path,index_path],version)
    src=copy/source_path;info=json.loads((copy/index_path).read_bytes())
    with ZipFile(src) as z:manifest=json.loads(z.read('audit/manifest.json'))
    claim=wanted_modules(manifest,a.target,a.reserve,info['modules'])
    if not a.restore_only and not claim:
        print('Requested targets already have fork checkpoint receipts.',flush=True)
        # The restore below independently verifies those receipts and their inputs.
        a.restore_only=True
    resource=FULL if not (a.target or a.reserve) else 'high-even-scoped'
    lease=Lease(a.run_id,resource,sorted(claim) if resource!=FULL else [])
    claimed=False
    if not a.restore_only:
        active=lease.change('acquire')
        if active:
            print('Existing replay '+active+' already covers the requested modules.',flush=True);return
        claimed=True
    try:
        with renew_during_pass(lease,claimed) as heartbeat:
            unpack(src,project)
            command([sys.executable,project/'audit.py'],cwd=project)
            mathroot=a.mathlib_root.resolve() if a.mathlib_root else project
            if not a.mathlib_root and not (project/'.lake/packages/mathlib').is_dir():command(['lake','exe','cache','get'],cwd=project)
            lean=Path(subprocess.check_output(['lake','env','which','lean'],cwd=mathroot,text=True).strip()).resolve()
            cache=restore_cache(work,copy,version,src,info,mathroot,lean)
            command([sys.executable,TOOLS/'checkpoint.py','restore','--source',src,'--cache',cache,'--lean',lean,
                     '--mathlib-root',mathroot,'--destination',project])
            if a.restore_only:
                print('Verified fork snapshot '+version,flush=True);return
            heartbeat()
            launch(a,work,src,mathroot,lean,(cache/'index.json').read_bytes(),heartbeat)
    finally:
        if claimed:
            active_error=sys.exc_info()[1]
            try:lease.change('release')
            except Exception as release_error:
                if active_error is None:raise
                print('Lease release failed during recovery: '+str(release_error),file=sys.stderr,flush=True)

def main(argv=None):
    def interrupted(signum,_frame):
        raise SystemExit(128+signum)
    if threading.current_thread() is threading.main_thread():
        signal.signal(signal.SIGTERM,interrupted)
        signal.signal(signal.SIGHUP,interrupted)
    a=options(argv)
    with invocation_lock(a.work.resolve()):
        if a.branch=='joint-47':sequential(a)
        else:parallel_pass(a)

if __name__=='__main__':main()
