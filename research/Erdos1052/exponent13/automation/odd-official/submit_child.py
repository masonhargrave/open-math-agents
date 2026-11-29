"""Publish Mason's verified odd H2 under the registered upstream declaration."""
import argparse
import base64
import hashlib
import json
import subprocess
import sys
from pathlib import Path
from urllib.parse import quote, urlencode

from prepare_checker import CHILD, PARENT, UPSTREAM, FORK, get

OWNER='masonhargrave'
BRANCH='oma/exponent13-odd-absent-h2'
PROOF='proofs/'+CHILD+'.lean'

def gh(*args, data=None):
    p=subprocess.run(['gh',*args],input=json.dumps(data) if data is not None else None,
                     text=True,capture_output=True,timeout=90)
    if p.returncode:raise RuntimeError(p.stderr.strip())
    return p.stdout

def api(path,method=None,data=None):
    return json.loads(gh('api',path,*(['-X',method,'--input','-'] if method else []),data=data))

def lookup(path):
    try:return api(path)
    except RuntimeError as ex:
        if 'HTTP 404' in str(ex):return None
        raise

def post_fork(path,data):
    return api('repos/'+FORK+'/'+path,'POST',data)

def registry():
    p=subprocess.run(['curl','-qsSL','--max-time','20','--write-out','\n%{http_code}',
                      'https://lefttosolve.com/api/problems/'+CHILD],capture_output=True,text=True)
    if p.returncode:raise RuntimeError(p.stderr.strip())
    body,code=p.stdout.rsplit('\n',1)
    if code=='404':return None
    if code!='200':raise RuntimeError('Registration lookup HTTP '+code)
    d=json.loads(body)
    if d.get('id')!=CHILD:raise RuntimeError('Unexpected registration response')
    return d

def existing():
    prefix='repos/'+UPSTREAM
    heads=api(prefix+'/pulls?state=all&head='+quote(OWNER+':'+BRANCH,safe=''))
    for pr in heads:
        if pr.get('merged_at') or pr['state']=='open':return pr['html_url']
    q=f'repo:{UPSTREAM} is:pr in:title "{CHILD}"'
    page=1
    while True:
        res=api('search/issues?'+urlencode({'q':q,'per_page':100,'page':page}))
        for pr in res['items']:
            if pr['state']!='open' and pr['title'].strip()!=CHILD:continue
            files=api(prefix+f"/pulls/{pr['number']}/files?per_page=100")
            if any(x['filename']==PROOF for x in files):
                detail=api(prefix+f"/pulls/{pr['number']}")
                if detail['state']=='open' or detail.get('merged_at'):return detail['html_url']
        if page*100>=res['total_count'] or not res['items']:break
        page+=1
        if page>10:raise RuntimeError('GitHub search truncated; check coverage before submission')
    return None

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--proof',type=Path)
    p.add_argument('--report',type=Path)
    p.add_argument('--fixture',type=Path);p.add_argument('--status',action='store_true',help='Check registration and existing proofs without writing to GitHub.')
    p.add_argument('--submit',action='store_true',help='Open the upstream owner-authored PR after the checks.')
    a=p.parse_args()
    gh('auth','status','--hostname','github.com')
    if gh('api','user','--jq','.login').strip()!=OWNER:raise RuntimeError('Owner authorization required')
    prefix='repos/'+UPSTREAM
    parent=api(prefix+'/pulls/52641')
    step=registry()
    if not parent.get('merged') or not step:
        print('Waiting for parent merge and child registration.');return
    if step.get('solved') or lookup(prefix+'/contents/'+PROOF+'?ref=main'):
        print('Child already solved. Check the public attribution record.');return
    pr=existing()
    if pr:print('Existing submission '+pr);return
    if a.status:print('Child is registered and open.');return
    if not (a.proof and a.report and a.fixture):p.error('A proof, its report directory and checker fixture are required for publication.')
    v=json.loads((a.report/'verification.json').read_text())
    verdict=json.loads((a.report/'verdict.json').read_text())
    manifest_bytes=(a.fixture/'fixture.json').read_bytes()
    fixture=json.loads(manifest_bytes)
    data=a.proof.read_bytes()
    valid=(v['outcome']=='accepted' and v['target']==CHILD and v['sha256']==hashlib.sha256(data).hexdigest()
           and verdict['verdict']=='accepted' and verdict['file']==PROOF and verdict['type']=='step'
           and verdict['theorem']=='OMA.solution' and verdict['target']==fixture['target']
           and fixture['child']==CHILD and v['checker_fixture_sha256']==hashlib.sha256(manifest_bytes).hexdigest())
    if not valid:raise RuntimeError('Official checker receipt must match the candidate and exact target')
    base=api(prefix+'/branches/main')['commit']
    for e in fixture['files']:
        b=get('https://raw.githubusercontent.com/'+UPSTREAM+'/'+base['sha']+'/'+e['path'])
        if hashlib.sha256(b).hexdigest()!=e['sha256']:
            raise RuntimeError('Checker input changed. Refresh with --merged and recheck: '+e['path'])
    submitted=lookup('repos/'+FORK+'/branches/'+quote(BRANCH,safe=''))
    digest=hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()
    if not submitted:
        blob=post_fork('git/blobs',{'content':base64.b64encode(data).decode(),'encoding':'base64'})
        if blob['sha']!=digest:raise RuntimeError('Fork upload checksum mismatch')
        tree=post_fork('git/trees',{'base_tree':base['commit']['tree']['sha'],'tree':[{'path':PROOF,'mode':'100644','type':'blob','sha':digest}]})
        commit=post_fork('git/commits',{'message':'Prove the odd exponent-13 absent-primes child with bound zero','tree':tree['sha'],'parents':[base['sha']]})
        post_fork('git/refs',{'ref':'refs/heads/'+BRANCH,'sha':commit['sha']})
    compare=api(prefix+'/compare/main...'+OWNER+':'+BRANCH)
    if [(f['filename'],f['sha']) for f in compare.get('files',[])]!=[(PROOF,digest)]:
        raise RuntimeError('Fork comparison must contain exactly the checked file; reconcile the owner branch without force-pushing')
    text=(Path(__file__).parent/'pr-body.md').read_text()
    params=urlencode({'expand':1,'title':CHILD,'body':text})
    manual='https://github.com/'+UPSTREAM+'/compare/main...'+OWNER+':'+BRANCH+'?'+params
    (a.report/'manual-submission.txt').write_text(manual+'\n\n'+CHILD+'\n\n'+text)
    if not a.submit:print('Verified owner fork branch and saved manual submission details.');return
    # Final head check also makes overlapping invocations idempotent on the same branch.
    pr=existing()
    if pr:print('Existing submission '+pr);return
    try:
        url=gh('pr','create','--repo',UPSTREAM,'--base','main','--head',OWNER+':'+BRANCH,
               '--title',CHILD,'--body-file',str(Path(__file__).parent/'pr-body.md')).strip()
    except RuntimeError:
        pr=existing()
        if pr:print('Existing submission '+pr);return
        raise
    result=api(prefix+'/pulls/'+url.rsplit('/',1)[-1])
    if result['user']['login']!=OWNER or result['head']['repo']['owner']['login']!=OWNER or result['title']!=CHILD:
        raise RuntimeError('Unexpected PR metadata')
    print(url,OWNER)
    (a.report/'submission.json').write_text(json.dumps({'url':url,'author':OWNER,'commit':result['head']['sha'],'title':CHILD},indent=2)+'\n')
if __name__=='__main__':
    main()
