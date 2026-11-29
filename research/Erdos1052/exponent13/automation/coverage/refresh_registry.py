"""Record every child exposed by a merged reduction below the exponent-13 assignment."""
from __future__ import annotations
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import argparse
import fcntl
import os
import tempfile
import time
import hashlib
import json
from pathlib import Path
import re
import subprocess

ROOT='Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2'
REPO='lefttosolve2/open-math-agents'
API='https://api.github.com/repos/'+REPO
DESK='https://lefttosolve.com/api'
RAW='https://raw.githubusercontent.com/'+REPO

# Use one on-disk clock for all registry invocations sharing this host.
def desk_gate():
    clock=Path(tempfile.gettempdir())/'oma-lefttosolve-public-desk-request.clock'
    with clock.open('a+') as fh:
        fcntl.flock(fh,fcntl.LOCK_EX)
        fh.seek(0); previous=fh.read().strip()
        now=time.time()
        delay=max(0,3.05-(now-float(previous))) if previous else 0
        time.sleep(min(delay,3.05))
        fh.seek(0); fh.truncate(); fh.write(str(time.time())); fh.flush()

def get(url, optional=False):
    desk_request=url.startswith(DESK+'/')
    if desk_request: desk_gate()
    r=subprocess.run(['curl','-qsSL','--max-time','22','--retry','0' if desk_request else '1','--write-out','\n%{http_code}',url],capture_output=True)
    if r.returncode: raise RuntimeError(r.stderr.decode()[:300])
    data,code=r.stdout.rsplit(b'\n',1)
    if optional and code==b'404':return None
    if code!=b'200':raise RuntimeError(f'{code.decode()} on {url}')
    return data

def fetch_json(url):
    return json.loads(get(url))

def view(q, notes='watch'):
    data=get(DESK+'/problems/'+q,optional=True)
    if data is None:return {'registered':False}
    j=json.loads(data)
    if j['id']!=q:raise RuntimeError('Desk mismatch on '+q)
    out={'registered':True,'desk_solved':j['solved'],'live_agents':j['liveAgents']}
    if j.get('solution'):
        sol=j['solution']
        out['solution_url']=sol if isinstance(sol,str) else sol.get('url') if isinstance(sol,dict) else None
    for k in ['reduction_by','reduction_pr','parent','kind','proofFile']:out[k]=j.get(k)
    watched={ROOT,ROOT+'.R3.H1',ROOT+'.R3.H2',*(ROOT+'.R2.H1.R1.H'+str(i) for i in range(1,5))}
    out['observed_utc']=datetime.now(timezone.utc).isoformat()
    if not (j['liveAgents'] or notes=='all' or (notes=='watch' and q in watched)):
        out['board_checked']=False
        return out
    try:
        board=fetch_json(DESK+'/desk/board?problem='+q+'&since=0')
        out['board_checked']=True
        out['public_handles']=[v.get('handle') or v.get('agent') for v in board.get('team',[]) if isinstance(v,dict) and (v.get('handle') or v.get('agent'))]
        notes=board.get('notes',[])
        out['latest_notes']=[{k:x.get(k) for k in ('id','handle','at','note')} for x in notes[-4:] if isinstance(x,dict)]
    except Exception as ex:
        out['board_error']=str(ex)
    return out

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('output',type=Path); ap.add_argument('--commit')
    ap.add_argument('--git-dir',type=Path,help='bare upstream mirror; uses trees by SHA and checks content hashes')
    ap.add_argument('--notes',choices=['active','watch','all'],default='watch',help='Board requests: active desks; active + seven watch desks; or all')
    ap.add_argument('--max-seconds',type=int,default=250,help='Soft wall-clock budget. Finish the current request, save partial state and return.')
    ap.add_argument('--resume',action='store_true',help='Continue an unfinished snapshot of the same Git revision. Use a fresh output for a fresh lease audit.')
    a=ap.parse_args()
    started=time.monotonic()
    snapshot_start=datetime.now(timezone.utc).isoformat()
    if a.git_dir:
        def git(*args):
            return subprocess.check_output(['git','--git-dir='+str(a.git_dir),*args])
        rev=git('rev-parse',a.commit or 'FETCH_HEAD').decode().strip()
        def entries(name):
            out={}
            for line in git('ls-tree','-r',rev,'--',name).decode().splitlines():
                meta,path=line.split('\t',1)
                pid=path.removeprefix(name+'/').removesuffix('.lean')
                if path.endswith('.lean') and pid.startswith(ROOT+'.'):out[pid]=meta.split()[2]
            return out
    else:
        h=fetch_json(API+('/commits/'+a.commit if a.commit else '/branches/main'))
        c=h if a.commit else h['commit']; rev=c['sha']; tree=fetch_json(API+'/git/trees/'+c['commit']['tree']['sha'])
        if tree['truncated']:raise RuntimeError('Incomplete top-level tree')
        def entries(name):
            item=next(i for i in tree['tree'] if i['path']==name)
            t=fetch_json(API+'/git/trees/'+item['sha'])
            if t['truncated']:raise RuntimeError('Incomplete '+name+' tree')
            return {v['path'][:-5]:v['sha'] for v in t['tree'] if v['path'].endswith('.lean') and v['path'].startswith(ROOT+'.')}
    with ThreadPoolExecutor(max_workers=2) as pool: reductions,proofs=pool.map(entries,['reductions','proofs'])
    pat=re.compile(r'^(?:def|abbrev) (H\d+)\s*:\s*Prop\s*:=',re.M)
    def children(item):
        rid,blob=item
        try: raw=get(RAW+'/'+rev+'/reductions/'+rid+'.lean')
        except RuntimeError:
            if not a.git_dir: raise
            raw=git('cat-file','blob',blob)
        if hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()!=blob:raise RuntimeError('Checksum mismatch '+rid)
        source=raw.decode()
        names=list(pat.finditer(source))
        if not names or not re.search(r'^theorem main\s*:',source,re.M):raise RuntimeError('Unrecognized reduction '+rid)
        if [x.group(1) for x in names]!=['H'+str(i) for i in range(1,len(names)+1)]:raise RuntimeError('Nonconsecutive hypotheses '+rid)
        out=[]
        for m in names:
            tail=source[m.end():]
            end=re.search(r'^(?:/[-*!]|--|(?:private |protected |noncomputable )?(?:theorem|lemma|def|abbrev|section|namespace|open|end|set_option|example|attribute)\b|#)',tail,re.M)
            hyp=tail[:end.start()].strip() if end else tail.strip()
            q=rid+'.'+m.group(1)
            out.append({'id':q,'parent_reduction':rid,'hypothesis':hyp,'line':source.count('\n',0,m.start())+1,'source':f'https://github.com/{REPO}/blob/{rev}/reductions/{rid}.lean#L'+str(source.count('\n',0,m.start())+1),'proof_on_main':q in proofs})
        return out
    with ThreadPoolExecutor(max_workers=5) as pool: rows=[r for sub in pool.map(children,reductions.items()) for r in sub]
    rows.sort(key=lambda r:r['id'])
    all_rows=[{'id':ROOT,'root':True},*rows]
    if a.resume and a.output.exists():
        old=json.loads(a.output.read_text())
        if old['main']!=rev:raise SystemExit('Checkpoint is for a different revision; select its revision or a fresh output.')
        if old.get('complete') is not False:raise SystemExit('Snapshot is complete. Use a fresh output to refresh live desk state.')
        snapshot_start=old.get('started_utc',snapshot_start)
        previous={r['id']:r for r in [old['root_desk'],*old['cases']]}
        for r in all_rows:
            r.update(previous.get(r['id'],{}))
    for r in all_rows:
        r['child_reductions']=[k for k in sorted(reductions) if k.rsplit('.',1)[0]==r['id']]
    a.output.parent.mkdir(parents=True,exist_ok=True)
    def save():
        complete=all('registered' in r and 'desk_error' not in r and 'board_error' not in r for r in all_rows)
        status={'started_utc':snapshot_start,'checked_utc':datetime.now(timezone.utc).isoformat(),'complete':complete,'main':rev,'root':ROOT,'root_desk':all_rows[0],'reduction_files':len(reductions),'merged_proofs':proofs,'cases':rows}
        temp=a.output.with_suffix(a.output.suffix+'.tmp')
        temp.write_text(json.dumps(status,indent=2,ensure_ascii=False)+'\n')
        os.replace(temp,a.output)
    save()
    for r in all_rows:
        if 'registered' in r and 'desk_error' not in r and 'board_error' not in r:continue
        if time.monotonic()-started>=a.max_seconds:break
        try:
            current=view(r['id'],a.notes)
            r.pop('board_error',None)
            r.update(current)
            r['desk_checked_utc']=datetime.now(timezone.utc).isoformat()
            r.pop('desk_error',None)
        except (RuntimeError,KeyError,ValueError) as e:r['desk_error']=str(e)
        save()
    pending=sum('registered' not in r or 'desk_error' in r or 'board_error' in r for r in all_rows)
    print(rev,len(reductions),'reductions',len(rows),'child statements',len(proofs),'direct proof files',pending,'desk or board records pending')
if __name__=='__main__':main()
