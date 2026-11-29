"""Fetch the official checker and complete reduction ancestors for odd H2."""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import re
import subprocess

UPSTREAM = 'lefttosolve2/open-math-agents'
FORK = 'masonhargrave/open-math-agents'
PARENT = 'Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R2'
CHILD = PARENT + '.H2'
PR_HEAD = '55bc2ec3438a8308ed0a6d8951ca34d6c0f2ea5f'
MODULE = 'OMAReductions.R_' + PARENT.replace('.', '_')

def get(url):
    return subprocess.check_output(['curl','-qfsSL','--retry','2','--max-time','45',url])
def parent_paths():
    parts=PARENT.split('.')
    return ['reductions/'+'.'.join(parts[:i+1])+'.lean' for i,p in enumerate(parts) if re.fullmatch(r'R\d+',p)]
def prepare():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('root',type=Path)
    parser.add_argument('--main',help='Pinned upstream commit. Defaults to current main.')
    parser.add_argument('--merged',action='store_true',help='Use upstream main for every file, including the parent.')
    args=parser.parse_args()
    sha=args.main or json.loads(get('https://api.github.com/repos/'+UPSTREAM+'/commits/main'))['sha']
    if not re.fullmatch(r'[0-9a-f]{40}',sha):raise ValueError('Expected a full upstream commit hash')
    reductions=parent_paths()
    files=reductions+['tools/check.sh','tools/lint.py','tools/large_proofs.txt','tools/oma_audit.lean','data/catalog.json','data/extra.json','data/extra2.json','data/extra3.json.gz','data/placeholders.json']
    def download(path):
        repo,rev=UPSTREAM,sha
        if path==reductions[-1] and not args.merged:repo,rev=FORK,PR_HEAD
        data=get(f'https://raw.githubusercontent.com/{repo}/{rev}/{path}')
        dest=args.root/path;dest.parent.mkdir(parents=True,exist_ok=True)
        dest.write_bytes(data)
        if path.endswith('.sh'):dest.chmod(0o755)
        return {'path':path,'repo':repo,'revision':rev,'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        entries=list(pool.map(download,files))
    paths={p.stem for p in (args.root/'reductions').glob('*.lean')}
    covered={'OMAReductions.R_'+p.replace('.','_') for p in paths}
    for path in reductions:
        src=(args.root/path).read_text()
        for dep in re.findall(r'^import\s+(OMAReductions\.[\w.]+)',src,re.M):
            if dep not in covered:raise ValueError('Missing upstream import '+dep)
    parent=(args.root/reductions[-1]).read_text()
    if not re.search(r'^(?:def|abbrev) H2\s*:',parent,re.M):raise ValueError('Expected H2 declaration not found')
    manifest={'child':CHILD,'import':MODULE,'target':MODULE.replace('OMAReductions.','OMA.')+'.H2','upstream_main':sha,'parent_source':'upstream main' if args.merged else 'accepted PR head before registration','files':entries}
    (args.root/'fixture.json').write_text(json.dumps(manifest,indent=2)+'\n')
    print(f'{len(reductions)} complete reduction sources, {len(files)} authenticated-by-commit source paths. Official import: {MODULE}.')
if __name__=='__main__':prepare()
