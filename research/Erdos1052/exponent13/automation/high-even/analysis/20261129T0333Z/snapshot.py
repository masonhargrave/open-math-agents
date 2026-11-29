"""Resolve an immutable owner-branch head, then hash-check source and every checkpoint index."""
import base64, concurrent.futures, hashlib, json, subprocess
from pathlib import Path
from urllib.parse import quote
root=Path(__file__).resolve().parent; my=root.parent.parent
repo='masonhargrave/open-math-agents'; branch='research/erdos1052-exponent13'
base='research/Erdos1052/exponent13/automation/high-even/'
def api(path):
 p=subprocess.run(['gh','api','repos/'+repo+'/'+path],capture_output=True,timeout=30,check=True)
 return json.loads(p.stdout)
def blobsha(b):return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
sha=api('git/ref/heads/'+branch)['object']['sha']
def listfiles(path):return api('contents/'+base+path+'?ref='+sha)
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as ex:
 cand,canon,src=(f.result() for f in [ex.submit(listfiles,x) for x in ['snapshots','cache/index.json','sources.zip']])
snap=root/'snapshot'; snap.mkdir(exist_ok=True)
files={'cache-index.json':canon['sha'],**{i['name']:i['sha'] for i in cand if i['name'].endswith('.json')}}
local=[*sorted((my/'high383-pass/snapshots').glob('*.json')),my/'high383-pass/cache/index.json']
lookup={blobsha(p.read_bytes()):p for p in local}
def retrieve(t):
 name,s=t; out=snap/name
 if s in lookup:b=lookup[s].read_bytes()
 elif name=='cache-index.json' and canon.get('content'):b=base64.b64decode(canon['content'])
 else:b=base64.b64decode(api('git/blobs/'+s)['content'])
 assert blobsha(b)==s
 out.write_bytes(b)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:list(ex.map(retrieve,files.items()))
z=my.parent/'current-check/automation-resume/pass-383-sbAkHN/proof/fork/high-even/sources.zip'
assert blobsha(z.read_bytes())==src['sha']
receipt={'head':sha,'branch':branch,'repo':repo,'source_blob':src['sha'],'source_sha256':hashlib.sha256(z.read_bytes()).hexdigest(),'indices':files}
(root/'fork.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(sha,src['sha'],len(files))
