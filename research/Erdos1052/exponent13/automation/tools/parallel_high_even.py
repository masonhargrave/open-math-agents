"""Parallel source replay of ready modules, with an independent kernel audit before promotion.

Start with a verified pinned source archive and restored sibling cache (checkpoint.py restore).
Only this coordinator writes its work/project/replay-state. Each compile and its independent
audit use a private output directory; imported objects in the coordinator's pool are immutable.
"""
import argparse
import concurrent.futures
import contextlib
import datetime
import fcntl
import hashlib
import json
import os
import re
from pathlib import Path
import subprocess
import sys
import tempfile
import time

def timestamp():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()

def run():
    ap=argparse.ArgumentParser(description=__doc__)
    for name in ['work','tools','source','lean','mathlib-root']:
        ap.add_argument('--'+name, type=Path, required=True)
    ap.add_argument('--target', action='append', help='Specific verified-manifest target, repeatable')
    ap.add_argument('--cache', type=Path, help='Packed cache location, defaults to work/cache')
    ap.add_argument('--jobs', type=int, default=3)
    ap.add_argument('--budget-seconds', type=int, default=7200)
    ap.add_argument('--max-modules', type=int, default=444)
    ap.add_argument('--reserve', action='append', default=[])
    args=ap.parse_args()
    if min(args.jobs,args.budget_seconds,args.max_modules)<1:ap.error('Budgets must be positive')
    args.work=args.work.resolve(); args.source=args.source.resolve(); args.lean=args.lean.resolve()
    args.mathlib_root=args.mathlib_root.resolve()
    sys.path.insert(0,str(args.tools.resolve()))
    import checkpoint as ck
    p=args.work/'project'; src=p/'src'; state=p/'replay-state'; cache=(args.cache or args.work/'cache').resolve()
    evid=args.work/'evidence';evid.mkdir(exist_ok=True)
    packed=args.work/'outbox';packed.mkdir(exist_ok=True)
    start=time.monotonic()
    def emit(obj):
        event=dict(utc=timestamp(),**obj)
        with (evid/'events.jsonl').open('a') as f:f.write(json.dumps(event)+'\n')
        print(json.dumps(event),flush=True)
    lock_file=(args.work/'coordinator.lock').open('a');fcntl.flock(lock_file,fcntl.LOCK_EX|fcntl.LOCK_NB)
    # Keep a legacy replay.py from writing to this directory during parallel replay.
    state_lock=(state/'lock').open('a');fcntl.flock(state_lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    subprocess.run([sys.executable,str(p/'audit.py')],cwd=p,check=True)
    data=ck.source_info(args.source,args.lean,args.mathlib_root)
    if ck.source_info(p,args.lean,args.mathlib_root)[-1]!=data[-1]:raise ValueError('Source archive and extracted graph differ')
    mods,order,keys,_,pins,family=data
    index=ck.get_index(cache,family,pins)
    ck.verify(cache,index,data,check_payload=True)
    def check_receipt(n,idxrow):
        verified=ck.verified_state(state,n,keys[n])
        if not verified:raise ValueError('Missing verified restored object '+n)
        obj,log,_=verified
        if {f:ck.digest(b) for f,b in obj.items()}!=idxrow['products'] or ck.digest(log)!=idxrow['log']:raise ValueError('Warm import mismatch '+n)
    for n,r in index['modules'].items():check_receipt(n,r)
    binpath=str(args.lean.parent)
    project_env=dict(os.environ,PATH=binpath+os.pathsep+os.environ.get('PATH',''))
    def lake(*cmd):
        return subprocess.check_output(['lake','env',*cmd],cwd=args.mathlib_root,env=project_env,text=True).strip()
    if Path(lake('which','lean')).resolve()!=args.lean:raise ValueError('Lake resolved a different Lean compiler')
    paths=[str((args.mathlib_root/path).resolve()) for path in lake('printenv','LEAN_PATH').split(os.pathsep) if path]
    deps={}; children={n:[] for n in order}
    for n in order:
        ds=mods[n]['imports'];deps[n]=set(ds).union(*(deps[d] for d in ds))
        for d in ds:children[d].append(n)
    official_targets=json.loads((p/'audit/manifest.json').read_text())['targets']
    targets=args.target or official_targets
    if not set(targets).issubset(mods):raise ValueError('Unknown requested manifest target')
    wanted=set(targets).union(*(deps[t] for t in targets))
    classifier=set((p/'audit/classifier-order.txt').read_text().splitlines())
    verified=set(index['modules']);running={};failed={};completed=0;start_count=len(verified)
    def source_hash(n):return ck.digest((src/(n+'.lean')).read_bytes())
    def check_local(name):
        if source_hash(name)!=mods[name]['sha256']:raise ValueError('Source changed '+name)
        for d in sorted(deps[name]):
            ck.insist(d in index['modules'],'Missing source-checked dependency '+d)
            check_receipt(d,index['modules'][d])
    def work_item(n):
        times={'name':n,'started':timestamp()}; now=time.monotonic()
        folder=evid/n;folder.mkdir(exist_ok=True)
        check_local(n);times['dependency_check_s']=round(time.monotonic()-now,4)
        with tempfile.TemporaryDirectory(dir=args.work,prefix='build-'+n+'-') as staging:
            tmp=Path(staging)
            env=dict(project_env,LEAN_PATH=os.pathsep.join([str(tmp),str(state/'objects'),*paths]))
            def phase(label,cmd):
                begin=time.monotonic(); target=folder/(label+'.log')
                times[label+'_argv']=cmd
                times[label+'_cwd']=str(src)
                with target.open('wb') as out:
                    result=subprocess.run(cmd,cwd=src,env=env,stdout=out,stderr=subprocess.STDOUT)
                times[label+'_s']=round(time.monotonic()-begin,4)
                times[label+'_exit']=result.returncode
                times[label+'_log_sha256']=ck.digest(target.read_bytes())
                ck.atomic(folder/'timing.json',ck.canonical(times))
                if result.returncode or ck.has_bad_log(target.read_bytes()):
                    raise RuntimeError(f'{n} {label} failed (exit {result.returncode}): '+target.read_text(errors='replace')[-450:])
            phase('compile',[str(args.lean),'-j1','-o',str(tmp/(n+'.olean')),n+'.lean'])
            products={f.name:ck.digest(f.read_bytes()) for f in tmp.iterdir() if f.is_file()}
            ck.check_products(n,products)
            phase('kernel',[str(args.lean.parent/'leanchecker'),'-v',n])
            if set(products)!=set(f.name for f in tmp.iterdir() if f.is_file()) or any(ck.digest((tmp/f).read_bytes())!=h for f,h in products.items()):raise ValueError('Output changed during kernel audit')
            if source_hash(n)!=mods[n]['sha256']:raise ValueError('Source changed during compilation')
            # Keep outputs private until the exact object has passed leanchecker.
            (folder/'products').mkdir(exist_ok=True)
            for f in products:os.replace(tmp/f,folder/'products'/f)
            times.update(finished=timestamp(),key=keys[n],products=products,source=mods[n]['sha256'])
            ck.atomic(folder/'timing.json',ck.canonical(times)+b'\n')
        return n,times
    def promote(n,times):
        folder=evid/n
        with ck.lock(cache/'.build.lock'):
            current=ck.get_index(cache,family,pins)
            if n in current['modules']:
                if current['modules'][n]['products']!=times['products']:raise ValueError('Concurrent product conflict '+n)
                return current
            original=set(current['blobs']);writer=ck.Writer(cache,current)
            log=(folder/'compile.log').read_bytes()
            for f,h in times['products'].items():
                content=(folder/'products'/f).read_bytes()
                ck.insist(writer.put(content)==h,'Product digest mismatch')
                ck.atomic(state/'objects'/f,content)
            ck.atomic(state/'logs'/(n+'.log'),log)
            ck.atomic(state/'stamps'/(n+'.json'),ck.canonical({'key':keys[n],'products':times['products']})+b'\n')
            for label in ('compile','kernel'):
                if times[label+'_exit'] != 0 or ck.digest((folder/(label+'.log')).read_bytes())!=times[label+'_log_sha256']:
                    raise ValueError('Incomplete or altered phase evidence: '+n+' '+label)
            receipt={'key':keys[n],'source':mods[n]['sha256'],'products':times['products'],'log':writer.put(log),'receipt':'replay-stamp'}
            current['modules'][n]=receipt;writer.flush()
            current['order']=[v for v in order if v in current['modules']]
            ck.verify(cache,current,data,check_payload=True)
            index_bytes=ck.canonical(current)+b'\n'
            sha=ck.digest(index_bytes)
            for h in set(current['blobs'])-original:ck.insist(ck.digest((cache/'blobs'/(h+'.bin')).read_bytes())==h,'Pack digest mismatch')
            ck.atomic(folder/'receipt.json',ck.canonical(dict(module=n,pin=family,index_sha256=sha,receipt=receipt,phases=times))+b'\n')
            ck.atomic(packed/(sha+'.json'),index_bytes)
            ck.atomic(cache/'index.json',index_bytes)
            return current
    emit({'stage':'warm_ready','init_s':round(time.monotonic()-start,3),'jobs':args.jobs,'validated':len(verified),'classifier':len(verified&classifier),'budget_s':args.budget_seconds})
    reserve=set(args.reserve)
    def availmem():
        available = next((int(line.split()[1])*1024 for line in Path('/proc/meminfo').read_text().splitlines() if line.startswith('MemAvailable:')), 2*1024**3)
        cgroup = Path('/sys/fs/cgroup')
        limit = cgroup/'memory.max'
        current = cgroup/'memory.current'
        if limit.is_file() and current.is_file():
            cap = limit.read_text().strip()
            if cap.isdigit():available = min(available, max(0, int(cap)-int(current.read_text())))
        return available/1024**3
    def admit():
        nonlocal completed,index
        candidates=[n for n in wanted-verified-set(running.values())-reserve-set(failed) if deps[n]<=verified]
        # Prioritize classifier leaves on two slots; the remaining lane advances the original bridge.
        has_bridge=any(n not in classifier for n in running.values())
        desired_classifier=len(running)<min(2,args.jobs) or has_bridge
        def priority(n):
            return (int((n in classifier)!=desired_classifier),0 if n in targets else 1,-len(children[n]),(src/(n+'.lean')).stat().st_size,n)
        return min(candidates,key=priority) if candidates else None
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while True:
            while len(running)<args.jobs and (completed+len(running)<args.max_modules) and time.monotonic()-start<args.budget_seconds:
                n=admit()
                if not n or (running and availmem()<1.7):break
                emit({'stage':'start','module':n,'available_gib':round(availmem(),2)})
                future=pool.submit(work_item,n);running[future]=n
            if not running:break
            done,_=concurrent.futures.wait(running,timeout=3,return_when=concurrent.futures.FIRST_COMPLETED)
            for future in done:
                n=running.pop(future)
                try:
                    _,tm=future.result();before=time.monotonic();index=promote(n,tm);verified.add(n);completed+=1
                    emit({'stage':'local_receipt','module':n,'compiler_s':tm['compile_s'],'kernel_s':tm['kernel_s'],'checkpoint_s':round(time.monotonic()-before,3),'total':len(verified),'classifier':len(verified&classifier)})
                except Exception as ex:
                    failed[n]=str(ex);emit({'stage':'failed','module':n,'error':str(ex)[:650]})
    emit({'stage':'pass_finished','elapsed_s':round(time.monotonic()-start,3),'new':len(verified)-start_count,'failed':failed,'remaining':len(wanted-verified),'final_targets':{n:n in verified for n in targets}})
    if failed:raise SystemExit(2)
    if set(targets)<=verified:
        final_env=dict(project_env,LEAN_PATH=os.pathsep.join([str(state/'objects'),*paths]))
        for n in targets:
            if n not in official_targets:continue
            check_receipt(n,index['modules'][n])
            cmd=[str(args.lean.parent/'leanchecker'),'-v',n]
            with (evid/(n+'-final-kernel.log')).open('wb') as out:
                subprocess.run(cmd,cwd=src,env=final_env,stdout=out,stderr=subprocess.STDOUT,check=True)
            stdout=(state/'logs'/(n+'.log')).read_text()
            audits=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",stdout)
            if not audits or any(not set(x.strip() for x in ax.split(',')).issubset({'propext','Classical.choice','Quot.sound'}) for _,ax in audits):
                raise ValueError('Final axiom audit missing or unexpected: '+n)
            emit({'stage':'final_kernel','module':n,'cmd':cmd,'axioms':audits})
if __name__=='__main__':run()
