"""Reconcile two independently verified checkpoints without dropping completed proofs."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from fork_sync import fetch,git_hash,head,publish

def reconcile(branch, incoming, source, mathlib, lean, work):
    tools=Path(__file__).resolve().parent
    key=branch+'/cache/index.json'
    incoming=incoming.resolve()
    store=work/'fork';primary=store/branch/'cache'
    blobs=primary/'blobs';blobs.mkdir(parents=True,exist_ok=True)
    for p in (incoming/'blobs').glob('*.bin'):
        if not (blobs/p.name).exists():shutil.copy2(p,blobs/p.name)
    for attempt in range(3):
        version=head()[0];fetch(store,[key],version)
        index=store/key; old=index.read_bytes(); origin=json.loads(old)
        fetch(store,[branch+'/cache/blobs/'+h+'.bin' for h in origin['blobs']],version)
        h=lambda b:hashlib.sha256(b).hexdigest()
        args=[sys.executable,str(tools/'merge_checkpoint.py'),'--cache',str(primary),'--incoming',str(incoming),
              '--source',str(source),'--mathlib-root',str(mathlib),'--lean',str(lean),
              '--index-sha256',h(old),'--incoming-sha256',h((incoming/'index.json').read_bytes())]
        print('$ '+__import__('shlex').join(args),flush=True)
        subprocess.run(args,check=True)
        merged=json.loads(index.read_text())
        with tempfile.TemporaryDirectory(dir=work) as tmp:
            stage=Path(tmp);folder=stage/branch/'cache';(folder/'blobs').mkdir(parents=True)
            shutil.copy2(index,stage/key)
            for blob in set(merged['blobs'])-set(origin['blobs']):
                name=blob+'.bin';shutil.copy2(blobs/name,folder/'blobs'/name)
            try:return publish(stage,'Merge verified '+branch+' progress without losing concurrent work',{key:git_hash(old)})
            except RuntimeError as ex:
                if attempt==2 or not any(word in str(ex) for word in ('changed','Concurrent')):raise

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--branch',choices=('high-even','joint-47'),required=True)
    for opt in ('incoming','source','mathlib-root','lean','work'):p.add_argument('--'+opt,type=Path,required=True)
    a=p.parse_args()
    print(reconcile(a.branch,a.incoming,a.source,a.mathlib_root,a.lean,a.work))
