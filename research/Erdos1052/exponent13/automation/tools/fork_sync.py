"""Verified transfer of research run state to and from Mason's research branch."""
import argparse
import base64
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path, PurePosixPath
import subprocess
import shutil
import sys
from urllib.parse import quote

OWNER = 'masonhargrave'
REPO = OWNER + '/open-math-agents'
BRANCH = 'research/erdos1052-exponent13'
ROOT = 'research/Erdos1052/exponent13/automation'
API = 'repos/' + REPO

def git_hash(data):
    return hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()

def api(path, data=None, method='POST', allow_missing=False):
    cmd = ['gh','api',path]
    if data is not None:
        cmd += ['--method',method,'--input','-']
    if shutil.which('gh'):
        result = subprocess.run(cmd,input=json.dumps(data) if data is not None else None,
                                text=True,capture_output=True,timeout=90)
        if result.returncode==0:
            return json.loads(result.stdout)
        if allow_missing and 'HTTP 404' in result.stderr:
            return None
        error=result.stderr.strip()
    else:
        error='GitHub CLI is unavailable'
    if data is None and path.startswith(API+'/'):
        public=subprocess.run(['curl','-qfsSL','--retry','2','--max-time','40','https://api.github.com/'+path],
                              capture_output=True,text=True)
        if public.returncode==0:
            return json.loads(public.stdout)
        if allow_missing and '404' in public.stderr:return None
        raise RuntimeError(error+'; public GET: '+public.stderr.strip())
    raise RuntimeError(error)

def key(value):
    p=PurePosixPath(value)
    if p.is_absolute() or '..' in p.parts or not p.parts or str(p)!=value:
        raise ValueError('Expected a relative path inside the research archive')
    return value

def head():
    c = api(API+'/branches/'+quote(BRANCH,safe=''))['commit']
    return c['sha'], c['commit']['tree']['sha']

def inventory(commit):
    parent,leaf=ROOT.rsplit('/',1)
    files=api(API+'/contents/'+parent+'?ref='+commit)
    sub=next((x for x in files if x['name']==leaf and x['type']=='dir'),None)
    if sub is None:
        return {}
    tree=api(API+'/git/trees/'+sub['sha']+'?recursive=1')
    if tree.get('truncated'):
        raise RuntimeError('Incomplete remote file inventory')
    return {x['path']:x['sha'] for x in tree['tree'] if x['type']=='blob'}

def atomic_write(path, data):
    import tempfile,os
    path.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent,delete=False) as out:
        out.write(data)
        name=out.name
    os.replace(name,path)

def fetch(dst, prefixes, commit=None):
    commit = commit or head()[0]
    remote = inventory(commit)
    names=sorted(n for n in remote if any(n==p or n.startswith(p+'/') for p in prefixes))
    if not names or any(not any(n==p or n.startswith(p+'/') for n in names) for p in prefixes):
        raise RuntimeError('Requested file or directory missing in fork snapshot')
    def download(n):
        p=dst/key(n)
        if p.is_file() and git_hash(p.read_bytes())==remote[n]:
            return
        url=f'https://raw.githubusercontent.com/{REPO}/{commit}/{ROOT}/{quote(n)}'
        resp=subprocess.run(['curl','-qfsSL','--retry','2','--max-time','60',url],capture_output=True)
        if resp.returncode:
            obj=api(API+'/git/blobs/'+remote[n])
            b=base64.b64decode(obj['content'])
        else:
            b=resp.stdout
        if git_hash(b)!=remote[n]: raise RuntimeError('Blob checksum failed for '+n)
        atomic_write(p,b)
    with ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(download,names))
    return commit,len(names)

def publish(src, message, expected=None):
    if api('user')['login'].lower()!=OWNER:
        raise RuntimeError('GitHub owner identity required to publish')
    initial,tree=head()
    refs=inventory(initial)
    files={key(p.relative_to(src).as_posix()):p for p in src.rglob('*') if p.is_file()}
    if not files: raise RuntimeError('Empty publication')
    if any(p.is_symlink() for p in files.values()): raise RuntimeError('Refusing symlinks')
    changes=[]
    hashes={}
    for n,p in files.items():
        if p.stat().st_size>16_000_000: raise ValueError('Split this file into content-addressed chunks: '+n)
        hashes[n]=git_hash(p.read_bytes())
        if hashes[n]!=refs.get(n): changes.append(n)
    if expected:
        for n,sha in expected.items():
            if refs.get(n)!=sha and refs.get(n)!=hashes.get(n):
                raise RuntimeError('Checkpoint changed since checkout: '+n)
    if not changes: return initial,0
    def upload(n):
        data=files[n].read_bytes()
        blob=api(API+'/git/blobs',{'content':base64.b64encode(data).decode(),'encoding':'base64'})
        if blob['sha']!=hashes[n]: raise RuntimeError('Fork blob checksum failed for '+n)
        return {'path':ROOT+'/'+n,'mode':'100644','type':'blob','sha':blob['sha']}
    with ThreadPoolExecutor(max_workers=3) as pool:
        entries=list(pool.map(upload,changes))
    for attempt in range(4):
        base,tree=head()
        fresh=inventory(base) if base!=initial else refs
        conflicting=[n for n in changes if fresh.get(n) not in (refs.get(n),hashes[n])]
        if conflicting:
            raise RuntimeError('Concurrent change; restore the latest state before retrying: '+', '.join(conflicting))
        changed=[e for e in entries if fresh.get(e['path'][len(ROOT)+1:])!=e['sha']]
        if not changed: return base,0
        newtree=api(API+'/git/trees',{'base_tree':tree,'tree':changed})['sha']
        sha=api(API+'/git/commits',{'message':message,'parents':[base],'tree':newtree})['sha']
        try:
            api(API+'/git/refs/heads/'+BRANCH,{'sha':sha,'force':False},'PATCH')
            return sha,len(changed)
        except RuntimeError:
            if head()[0]==base or attempt==3: raise
    raise RuntimeError('Concurrent publications prevented update')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    sub=parser.add_subparsers(dest='op',required=True)
    f=sub.add_parser('fetch'); f.add_argument('destination',type=Path); f.add_argument('paths',nargs='+'); f.add_argument('--commit')
    w=sub.add_parser('publish'); w.add_argument('staging',type=Path); w.add_argument('--message',required=True); w.add_argument('--expect',type=Path)
    args=parser.parse_args()
    if args.op=='fetch':
        outcome=fetch(args.destination,[key(v) for v in args.paths],args.commit)
    else:
        expected=json.loads(args.expect.read_text()) if args.expect else None
        outcome=publish(args.staging,args.message,expected)
    print(json.dumps({'commit':outcome[0],'files':outcome[1]}))
