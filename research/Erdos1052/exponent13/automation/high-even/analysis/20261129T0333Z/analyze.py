"""Read-only verified dependency graph. Uses the recorded compiler version; never invokes Lean."""
from pathlib import Path
import argparse, collections, functools, hashlib, json, sys, zipfile
here=Path(__file__).resolve().parent; fc=here.parents[1]; passed_dir=fc/'high383-pass'
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--source',type=Path,default=fc.parent/'current-check/automation-resume/pass-383-sbAkHN/proof/fork/high-even/sources.zip')
parser.add_argument('--cache',type=Path,default=passed_dir/'cache')
parser.add_argument('--checkpoint-tools',type=Path,default=passed_dir/'tools')
args=parser.parse_args()
sys.path.insert(0,str(args.checkpoint_tools.resolve()))
import checkpoint as cp
snapshot=json.loads((here/'fork.json').read_text())
indices={p.name:json.loads(p.read_text()) for p in (here/'snapshot').glob('*.json')}
canonical=indices['cache-index.json']; pins=canonical['pins']
def sha(b):return hashlib.sha256(b).hexdigest()
def dump(file,obj):(here/file).write_text(json.dumps(obj,indent=2,sort_keys=True)+'\n')
def gblob(b):return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
for p in (here/'snapshot').glob('*.json'): assert gblob(p.read_bytes())==snapshot['indices'][p.name]
z=args.source; data=z.read_bytes()
assert sha(data)==snapshot['source_sha256'] and gblob(data)==snapshot['source_blob']
with zipfile.ZipFile(z) as arc:
 assert arc.testzip() is None
 raw=arc.read('audit/manifest.json'); m=json.loads(raw); order=arc.read('modules.txt').decode().splitlines()
 mods=m['modules']; keys={}; logs={}; size={}
 assert set(order)==set(mods) and len(order)==len(mods)
 assert pins['toolchain']==arc.read('lean-toolchain').decode().strip()
 assert pins['packages']=={i['name']:i['rev'] for i in json.loads(arc.read('lake-manifest.json'))['packages']}
 for n in order:
  row=mods[n]; b=arc.read(row['source'])
  assert sha(b)==row['sha256'];size[n]=len(b)
  keys[n]=cp.digest(cp.canonical([pins['lean'],m['mathlib'],row['sha256'],*[keys[d] for d in row['imports']]]))
  if 'historical_log' in row and row['historical_log']:
   l=row['historical_log'];b=arc.read(l['file']);assert sha(b)==l['sha256'] and len(b)==l['bytes']; logs[n]=b
family=cp.digest(cp.canonical([pins,[[n,keys[n]] for n in order]]))
cache=args.cache
for b,k in canonical['blobs'].items():
 rawblob=(cache/'blobs'/(b+'.bin')).read_bytes(); assert sha(rawblob)==b and len(rawblob)==k
for name,index in indices.items(): cp.verify(cache,index,(mods,order,keys,logs,pins,family),name=='cache-index.json')
valid=set.union(*(set(x['modules']) for x in indices.values()))
assert valid==set(canonical['modules'])
classifiers=set(cp.classifier_sources(mods))
@functools.cache
def before(n):
 return {n}|set().union(*(before(d) for d in mods[n]['imports']))
remaining=set(mods)-valid
depends={n:sorted(set(mods[n]['imports'])) for n in mods}
missing=lambda n:set(depends[n])-valid
def scope(nodes):
 todo=set(nodes)-valid
 if not todo:return {}
 levels={};longpath={}
 for n in order:
  if n not in todo:continue
  ds=missing(n)
  d=max(ds,key=lambda d:(levels[d],d),default=None)
  levels[n]=levels[d]+1 if d else 1
  longpath[n]=longpath[d]+[n] if d else [n]
 # Dilworth's theorem and maximum matching of strict comparabilities.
 matched={}
 def add(n,seen):
  for d in sorted((before(n)&todo)-{n}):
   if d in seen:continue
   seen.add(d)
   if d not in matched or add(matched[d],seen):matched[d]=n;return True
  return False
 for n in sorted(todo):add(n,set())
 end=max(todo,key=lambda n:(levels[n],n)); ready=sorted(n for n in todo if levels[n]==1)
 return dict(required=len(nodes),verified=len(set(nodes)&valid),missing=len(todo),ready=ready,ready_count=len(ready),maximum_antichain_width=len(todo)-len(matched),unit_duration_layers=sorted(collections.Counter(levels.values()).items()),critical_path_modules=longpath[end],critical_path_count=levels[end],unfinished_classifier_count=len(classifiers&todo),unfinished_classifiers=sorted(classifiers&todo))
scopes={n:scope(before(n)) for n in m['targets']}
scopes['all']=scope(set(mods))
# Conditional bridge imports these original modules and additionally needs the 383 classifier.
extra={'ProjectOnly383','UnifiedExtended','HighStrong','EvenSharp383Final'}
scopes['original_via_archived_conditional_bridge']=scope(set.union(*(before(k) for k in extra)))
crit=set(scopes['EvenSharp383Final']['critical_path_modules'])
graph={n:dict(state='passed' if n in valid else 'pending',is_classifier=n in classifiers,original_import_list=mods[n]['imports'],local_imports=depends[n],missing_direct=sorted(missing(n)),source_bytes=size[n],source_sha256=mods[n]['sha256'],module_key=keys[n],ancestors_pending=len(before(n)&remaining),on_one_classifier_critical_path=n in crit,dependent_pending=sorted(x for x in remaining if n in depends[x]),serves_targets=sorted(t for t in m['targets'] if n in before(t))) for n in order}
target='EvenSharp383Final'; report=dict(fork=snapshot,identity=family,source_manifest_sha256=sha(raw),dag_edge_count=sum(len(d) for d in depends.values()),total_modules=len(mods),total_passed=len(valid),canonical_passed=len(canonical['modules']),additional_from_snapshots=len(valid-set(canonical['modules'])),total_classifiers=len(classifiers),verified_classifiers=len(valid&classifiers),missing_classifiers=sorted(classifiers-valid),classifier_final_direct_missing={k:graph[k]['missing_direct'] for k in sorted(missing(target))},scopes=scopes)
dump('metrics.json',report);dump('graph.json',graph)
for n,i in scopes.items():print(n,'required',i['required'],'verified',i['verified'],'missing',i['missing'],'ready',i['ready_count'],'width',i['maximum_antichain_width'],'dependency-layers',i['critical_path_count'],'classifier-pending',i['unfinished_classifier_count'])
print('total passed',len(valid),'classifier',len(valid&classifiers),'/',len(classifiers));print('critical path:',','.join(scopes[target]['critical_path_modules']))
@functools.cache
def followers(n):
 direct=set(graph[n]['dependent_pending']) & classifiers
 return {n}|set().union(*(followers(x) for x in direct))
@functools.cache
def critical_distance(n):
 return 1+max((critical_distance(x) for x in set(graph[n]['dependent_pending'])&classifiers),default=0)
priority=[dict(name=n,critical_equiduration_depth=critical_distance(n),unfinished_cone_size=len(followers(n)),direct_unfinished_consumers=len(set(graph[n]['dependent_pending'])&classifiers),source_bytes=size[n]) for n in scopes[target]['ready']]
priority.sort(key=lambda r:(-r['critical_equiduration_depth'],-r['unfinished_cone_size'],r['source_bytes'],r['name']))
dump('ready-priorities.json',priority)
