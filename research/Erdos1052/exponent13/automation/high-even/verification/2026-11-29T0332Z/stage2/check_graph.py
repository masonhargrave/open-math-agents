"""Calculate the reachable high-even modules under the two pre-verified external donors."""
import json, sys
from pathlib import Path
from zipfile import ZipFile
archive=Path(sys.argv[1])
with ZipFile(archive) as src:
    manifest=json.loads(src.read('audit/manifest.json'))
modules=manifest['modules']
reserved={'EvenW383168C03','EvenSharp383Large168'}
reached=set()
while True:
    ready={n for n,v in modules.items() if n not in reserved and set(v['imports'])<=reached}
    if ready<=reached:break
    reached.update(ready)
awaiting=set(modules)-reached
assert awaiting==reserved|{'EvenSharp383Final','HighEvenFinal'}
assert manifest['targets']==['ProjectOnly383','EvenSharp383Final','HighEvenFinal']
print(json.dumps({'manifest_count':len(modules),'reachable_without_donors':len(reached),
                  'pending_after_full_pre_donor_pass':sorted(awaiting),'target_audits':manifest['targets']},indent=2))
