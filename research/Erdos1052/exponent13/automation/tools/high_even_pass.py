"""Take one or more source-checked Lean steps from a pinned fork checkpoint."""
import argparse
import json
from pathlib import Path
import os
import shlex
import shutil
import subprocess
import sys
import tempfile
import time
from zipfile import ZipFile
from fork_sync import fetch, head, git_hash, publish, key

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

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--work',required=True,type=Path)
    parser.add_argument('--branch',choices=('high-even','joint-47'),default='high-even')
    parser.add_argument('--mathlib-root',type=Path)
    parser.add_argument('--max-modules',type=int,default=2)
    parser.add_argument('--soft-seconds',type=int,default=300)
    parser.add_argument('--restore-only',action='store_true')
    parser.add_argument('--target',help='A requested replay target. Defaults to the final certificate.')
    a=parser.parse_args()
    if a.max_modules<1 or a.soft_seconds<1:parser.error('positive budgets required')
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
    for n in ([a.target] if a.target else modules['targets']):visit(n)
    done=0
    while done<a.max_modules:
        missing=wanted-set(info['modules'])
        if not missing or (done and time.monotonic()-begin>=a.soft_seconds):break
        ready=[n for n in missing if set(modules['modules'][n]['imports']) <= set(info['modules'])]
        if not ready:raise RuntimeError('No unverified module has verified prerequisites.')
        # Preserve the full dependency graph. Choose a small ready step instead of
        # repeatedly timing out while rebuilding the first monolithic ancestor.
        name=min(ready,key=lambda n:(n!=a.target,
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
        for n in ([a.target] if a.target else modules['targets']):
            command([sys.executable,project/'replay.py','--target',n,'--mathlib-root',mathroot,'--object-audit'],cwd=project)

if __name__=='__main__':
    main()
