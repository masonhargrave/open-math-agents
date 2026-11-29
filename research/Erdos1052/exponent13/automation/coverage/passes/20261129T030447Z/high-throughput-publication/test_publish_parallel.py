"""Run an isolated publication race with real recorded compiler receipts and official validation."""
from contextlib import redirect_stdout
from copy import deepcopy
from pathlib import Path
from types import SimpleNamespace
from urllib.parse import unquote
import argparse, base64, io, json, sys, tempfile
import publish_parallel as pub
parser=argparse.ArgumentParser(description=__doc__)
for flag in ('tools','full-cache','base-cache','source','mathlib-root','lean'):
    parser.add_argument('--'+flag,type=Path,required=True)
options=parser.parse_args()
sys.path.insert(0,str(options.tools.resolve()))
import checkpoint as ck, fork_sync, merge_checkpoint
FULL=options.full_cache.resolve(); BASE=options.base_cache.resolve()
SOURCE=options.source.resolve(); PROJECT=options.mathlib_root.resolve(); LEAN=options.lean.resolve()
INDEX=pub.INDEX
def subset(index,remove):
    result=deepcopy(index)
    for n in remove:result['modules'].pop(n)
    result['order']=[n for n in result['order'] if n in result['modules']]
    used={r['log'] for r in result['modules'].values()}|{h for r in result['modules'].values() for h in r['products'].values()}
    result['files']={h:v for h,v in result['files'].items() if h in used}
    keep={part[0] for f in result['files'].values() for part in f['parts']}
    result['blobs']={h:v for h,v in result['blobs'].items() if h in keep}
    return result
def raw(obj): return ck.canonical(obj)+b'\n'
def cache(where, idx):
    where.mkdir(exist_ok=True,parents=True)
    (where/'index.json').write_bytes(raw(idx))
    for h in idx['blobs']:
        dst=where/'blobs'/(h+'.bin')
        if not dst.exists():pub.hardlink_or_copy(FULL/'blobs'/(h+'.bin'),dst)
class Fork:
    OWNER='masonhargrave'; ROOT='root'; API='repos/test'; REPO='owner/test'; BRANCH='r'
    git_hash=staticmethod(fork_sync.git_hash)
    def __init__(self, begin, race):
        self.race=race; self.h='0'; self.calls=[]
        base={INDEX:raw(begin),'high-even/sources.zip':SOURCE.read_bytes()}
        for h in json.loads((FULL/'index.json').read_text())['blobs']:
            base['high-even/cache/blobs/'+h+'.bin']=(FULL/'blobs'/(h+'.bin')).read_bytes()
        self.versions={'0':base}
    def head(self):return self.h,None
    def inventory(self,head):return {k:self.git_hash(v) for k,v in self.versions[head].items()}
    def apply(self,changes):
        d=dict(self.versions[self.h]);d.update(changes)
        self.h=str(int(self.h)+1);self.versions[self.h]=d
        return self.h
    def api(self,path,data=None):
        if path=='user':return {'login':self.OWNER}
        if path=='graphql':
            a=data['variables']['input'];self.calls.append(a['message']['headline'])
            changes={x['path'][len(self.ROOT)+1:]:base64.b64decode(x['contents']) for x in a['fileChanges']['additions']}
            if INDEX in changes and self.race:
                self.apply({INDEX:raw(self.race)});self.race=None
            if self.h!=a['expectedHeadOid']:raise RuntimeError('Expected branch to point elsewhere')
            return {'data':{'createCommitOnBranch':{'commit':{'oid':self.apply(changes)}}}}
        location,head=path.split('?ref=');n=unquote(location.split('/contents/root/')[1]);b=self.versions[head][n]
        return {'content':base64.b64encode(b).decode(),'sha':self.git_hash(b)}
def check_ambiguous_responses():
    class Reply:
        ROOT='r'; REPO='o/r'; BRANCH='branch'
        git_hash=staticmethod(fork_sync.git_hash)
        def __init__(self,mode):
            self.mode=mode;self.h='before'; self.tree={}
        def api(self,path,args):
            change=args['variables']['input']['fileChanges']['additions'][0]
            if self.mode=='applied':
                self.tree['file']=self.git_hash(base64.b64decode(change['contents']))
                self.h='after'
            if self.mode=='other writer':
                self.h='other'
            raise RuntimeError('HTTP 502: opaque GraphQL reply')
        def head(self):return self.h,None
        def inventory(self,h):return self.tree
    for mode in ('applied','other writer','unchanged'):
        f=Reply(mode)
        try:
            received=pub.commit_files(f,'before',{'file':b'payload'},'test')
            assert mode=='applied' and received=='after'
        except RuntimeError as e:
            assert mode!='applied' and 'opaque GraphQL reply' in str(e)
            assert pub.retryable(e)==(mode=='other writer')
    print('PASS ambiguous response: successful readback, changed-head retry, unchanged exact diagnostic',flush=True)

def run():
    check_ambiguous_responses()
    with tempfile.TemporaryDirectory(prefix='publish-race-test-') as t:
        tmp=Path(t); full=json.loads((FULL/'index.json').read_text());base=json.loads((BASE/'index.json').read_text())
        names=sorted(set(full['modules'])-set(base['modules']))
        assert len(names)==2,names
        donor=subset(full,[names[0]]);racer=subset(full,[names[1]]);cache(tmp/'donor',donor)
        fork=Fork(base,racer)
        e=tmp/'evidence';e.mkdir()
        (e/'original-compiler.log').write_bytes(ck.Reader(FULL,full).read(full['modules'][names[1]]['log']))
        args=SimpleNamespace(work=tmp/'work',cache=tmp/'donor',source=SOURCE,mathlib_root=PROJECT,lean=LEAN,evidence=e,run_id='race-test')
        reconciliations=[]
        def reconcile(branch,incoming,src,ml,lean,work):
            current=json.loads(fork.versions[fork.h][INDEX]); primary=work/'verified-canonical';cache(primary,current)
            with redirect_stdout(io.StringIO()):
                merge_checkpoint.merge(SimpleNamespace(cache=primary,incoming=incoming,source=src,mathlib_root=ml,lean=lean,index_sha256=ck.digest(raw(current)),incoming_sha256=ck.digest((incoming/'index.json').read_bytes())))
            reconciliations.append(len(current['modules']))
            return fork.apply({INDEX:(primary/'index.json').read_bytes()}),1
        print('two independent saved modules',names,flush=True)
        final=pub.publish(args,fork,ck,reconcile);result=json.loads(fork.versions[final][INDEX])
        assert set(result['modules'])==set(full['modules']) and reconciliations==[311]
        previous=fork.h;pub.publish(args,fork,ck,reconcile)
        assert fork.h==previous
        print('PASS canonical 310 + distinct workers 311,311 → 312, preserving every receipt; repeated run made zero writes')
if __name__=='__main__':run()
