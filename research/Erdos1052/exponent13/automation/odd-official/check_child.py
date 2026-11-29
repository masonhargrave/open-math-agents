"""Run the unmodified project checker on the exact one-file odd child."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from prepare_checker import CHILD, PARENT, MODULE

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('fixture',type=Path);p.add_argument('formal_conjectures',type=Path)
    p.add_argument('candidate',type=Path);p.add_argument('report_dir',type=Path)
    a=p.parse_args()
    root=a.fixture.resolve(); fc=a.formal_conjectures.resolve(); report=a.report_dir.resolve()
    report.mkdir(parents=True,exist_ok=True)
    fixture=json.loads((root/'fixture.json').read_text())
    if fixture['child']!=CHILD or fixture['import']!=MODULE:raise ValueError('Wrong checker target')
    if any(sha(root/entry['path'])!=entry['sha256'] for entry in fixture['files']):raise ValueError('Checker fixture changed')
    proof='proofs/'+CHILD+'.lean'; dest=root/proof;dest.parent.mkdir(exist_ok=True)
    data=a.candidate.read_bytes(); dest.write_bytes(data)
    env=os.environ.copy();env['OMA_FC']=str(fc)
    command=['bash','tools/check.sh',proof,str(report/'verdict.json')]
    # A stale verdict must never qualify a different proof file.
    (report/'verdict.json').unlink(missing_ok=True)
    rec={'target':CHILD,'path':proof,'proof_bytes':len(data),'sha256':sha(dest),'upstream':fixture['upstream_main'],
         'parent_sha256':sha(root/'reductions'/(PARENT+'.lean')),'import':MODULE,'command':command,
         'checker_fixture_sha256':sha(root/'fixture.json'),'cwd':str(root),'formal_conjectures':str(fc),'outcome':'started'}
    (report/'verification.json').write_text(json.dumps(rec,indent=2)+'\n')
    with (report/'stdout.log').open('w') as log:
        status=subprocess.run(command,cwd=root,env=env,stdout=log,stderr=subprocess.STDOUT).returncode
    result_path=report/'verdict.json'
    verdict=json.loads(result_path.read_text()) if result_path.exists() else {}
    good=(status==0 and verdict.get('verdict')=='accepted' and verdict.get('type')=='step'
          and verdict.get('file')==proof and verdict.get('theorem')=='OMA.solution' and verdict.get('imports')==MODULE
          and verdict.get('target')==fixture['target'] and verdict.get('needsReduction')==PARENT)
    rec.update(exit_status=status,outcome='accepted' if good else 'incomplete',checker_status=verdict.get('verdict'),reason=verdict.get('reason'))
    (report/'verification.json').write_text(json.dumps(rec,indent=2)+'\n')
    print(json.dumps(rec,indent=2))
    return 0 if good else (status or 1)

if __name__=='__main__':
    sys.exit(main())
