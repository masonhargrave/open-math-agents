"""Reconcile a split canonical index using the official merge and a local immutable pack mirror."""
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import time
from urllib.parse import quote


def configuration(a):
    """An explicit directory or local pump journal may supply immutable object hints."""
    path=getattr(a,'publication_cache',None) or os.environ.get('OMA_HIGH_EVEN_PUBLICATION_CACHE')
    if path:
        return Path(path).resolve(), [Path(p).resolve() for p in getattr(a,'seed_cache',[]) or []]
    if a.cache.parent.name.startswith('frozen-'):
        config=a.cache.parent.parent/'publication-cache.json'
        if config.is_file():
            info=json.loads(config.read_bytes())
            return Path(info['mirror']).resolve(), [Path(p).resolve() for p in info.get('seeds',[])]
    return None


def union(a, fs, ck, pub, source_commit, primary_raw, donor, config):
    # Every canonical input, including the source check, refers to the same Git commit.
    # The caller commits the resulting index with the corresponding expected-head CAS.
    from merge_checkpoint import merge
    from types import SimpleNamespace
    mirror,seeds=config
    store=mirror/'blobs';store.mkdir(parents=True,exist_ok=True)
    before=time.monotonic()
    primary=json.loads(primary_raw)
    identity=json.loads((donor/'index.json').read_bytes())['identity']
    ck.insist(primary['identity']==identity, 'Canonical source family changed')
    inventory=fs.inventory(source_commit)
    ck.insist(inventory.get(pub.FAMILY+'/sources.zip')==fs.git_hash(a.source.read_bytes()), 'Head source archive changed')
    counts={'mirror':0,'local':0,'fetched':0,'network_bytes':0}
    with tempfile.TemporaryDirectory(dir=mirror,prefix='union-') as staging:
        stage=Path(staging);out=stage/'blobs';out.mkdir()
        (stage/'index.json').write_bytes(primary_raw)
        for h,size in primary['blobs'].items():
            ck.insist(re.fullmatch('[a-f0-9]{64}',h) and isinstance(size,int) and size>0,'Invalid remote immutable pack')
            name=h+'.bin';dest=store/name;key=pub.FAMILY+'/cache/blobs/'+name
            ck.insist(key in inventory,'Canonical pack absent from commit: '+name)
            if dest.is_file():
                counts['mirror']+=1
            else:
                local=next((p/'blobs'/name for p in [donor,*seeds] if (p/'blobs'/name).is_file()),None)
                if local:
                    payload=local.read_bytes();counts['local']+=1
                else:
                    url='https://raw.githubusercontent.com/'+fs.REPO+'/'+source_commit+'/'+quote(fs.ROOT+'/'+key)
                    proc=subprocess.run(['curl','-qfsSL','--retry','1','--max-time','30',url],capture_output=True)
                    payload=proc.stdout if not proc.returncode else pub.contents(fs,key,source_commit)
                    counts['fetched']+=1;counts['network_bytes']+=len(payload)
                ck.insist(len(payload)==size and ck.digest(payload)==h and fs.git_hash(payload)==inventory[key],
                          'Missing or corrupt source pack '+name)
                ck.atomic(dest,payload)
            ck.insist(dest.is_file() and dest.stat().st_size==size,'Corrupt persistent pack '+name)
            pub.hardlink_or_copy(dest,out/name)
        # Checks every file, complete input manifests and toolchain identity on both
        # sides, preserves the canonical product on a legitimate differing overlap.
        merge(SimpleNamespace(cache=stage,incoming=donor,source=a.source,lean=a.lean,mathlib_root=a.mathlib_root,
                              index_sha256=ck.digest(primary_raw),incoming_sha256=ck.digest((donor/'index.json').read_bytes())))
        combined=(stage/'index.json').read_bytes()
        result=json.loads(combined)
        ck.insist(pub.same_record(primary,result),'Canonical receipt changed in the union')
        ck.insist(all(n in result['modules'] and result['modules'][n]['key']==v['key']
                  for n,v in json.loads((donor/'index.json').read_bytes())['modules'].items()),'Donor coverage lost')
        print(json.dumps({'stage':'warm_union','canonical_input':source_commit,'modules':len(result['modules']),
                          'source_index_sha256':ck.digest(primary_raw),'union_index_sha256':ck.digest(combined),
                          'wall_seconds':round(time.monotonic()-before,3),**counts}),flush=True)
        return combined
