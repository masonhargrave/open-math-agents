#!/usr/bin/env python3
"""Freeze, cross-check and publish complete independent high-even kernel receipts."""
import argparse
import datetime as dt
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def canonical(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':')) + '\n').encode()


def require(test, message):
    if not test:
        raise ValueError(message)


def extend(before, after):
    return (before['identity'] == after['identity'] and before['pins'] == after['pins']
            and all(after['modules'].get(n) == r for n, r in before['modules'].items()))


def read_index(path):
    raw = path.read_bytes()
    require(digest(raw) == path.stem, f'Outbox index damaged: {path.name}')
    return raw, json.loads(raw)


def freeze(a, base, raw, idx, destination, launcher):
    require(extend(base, idx), 'The immutable baseline is not a subset of this checkpoint')
    cache = destination / 'cache'
    evidence = destination / 'evidence'
    (cache / 'blobs').mkdir(parents=True)
    evidence.mkdir()
    (cache / 'index.json').write_bytes(raw)
    for h, size in idx['blobs'].items():
        require(re.fullmatch('[a-f0-9]{64}', h), 'Invalid pack hash')
        original = a.work / 'cache/blobs' / (h + '.bin')
        require(original.stat().st_size == size, 'Wrong pack length: ' + h)
        os.link(original, cache / 'blobs' / original.name)
    (evidence / 'parallel_high_even.py').write_bytes(launcher)
    names = [n for n in idx['order'] if n not in base['modules']]
    for n in names:
        require(re.fullmatch('[a-zA-Z_][a-zA-Z_0-9]*', n), 'Invalid module name')
        src = a.work / 'evidence' / n
        data = (src / 'receipt.json').read_bytes()
        r = json.loads(data)
        ph = r['phases']
        row = idx['modules'][n]
        require(r['module'] == n and r['pin'] == idx['identity'] and r['receipt'] == row,
                'Evidence/index mismatch: ' + n)
        own_hash = r['index_sha256']
        require(re.fullmatch('[a-f0-9]{64}', own_hash), 'Invalid origin index hash')
        _, own = read_index(a.work / 'outbox' / (own_hash + '.json'))
        require(own['modules'].get(n) == row and extend(own, idx), 'Invalid earlier frontier: ' + n)
        require(ph['compile_exit'] == 0 and ph['kernel_exit'] == 0 and ph['name'] == n,
                'Both phase receipts must have passed: ' + n)
        require(ph['key'] == row['key'] and ph['source'] == row['source']
                and ph['products'] == row['products'], 'Phase products or source mismatch: ' + n)
        timing = (src / 'timing.json').read_bytes()
        require(json.loads(timing) == ph and 'finished' in ph, 'Incomplete phase timings: ' + n)
        log = (src / 'compile.log').read_bytes()
        kernel = (src / 'kernel.log').read_bytes()
        require(digest(log) == row['log'] and not a.ck.has_bad_log(log), 'Invalid compiler log: ' + n)
        require(('replaying ' + n).encode() in kernel.splitlines() and not a.ck.has_bad_log(kernel),
                'Missing exact kernel replay or erroneous kernel log: ' + n)
        require(digest((a.work / 'project/src' / (n + '.lean')).read_bytes()) == row['source'],
                'Local source fingerprint mismatch: ' + n)
        for filename, h in ph['products'].items():
            require(filename in {n + suffix for suffix in a.ck.AUX}, 'Unexpected product: ' + filename)
            require(digest((src / 'products' / filename).read_bytes()) == h, 'Invalid staged product: ' + n)
        target = evidence / n
        target.mkdir()
        for filename, payload in [('receipt.json', data), ('timing.json', timing),
                                  ('compile.log', log), ('kernel.log', kernel)]:
            (target / filename).write_bytes(payload)
        record = {'module':n,'source_sha256':row['source'],'dependency_key':row['key'],
                  'coordinator_sha256':digest(launcher),'receipt_sha256':digest(data),
                  'compile_log_sha256':digest(log),'kernel_log_sha256':digest(kernel),
                  'compile_exit':ph['compile_exit'],'kernel_exit':ph['kernel_exit'],
                  'products':ph['products'],'origin_index_sha256':own_hash,
                  'argv_provenance':'Reconstructed from the pinned launcher. Its completed invocation did not record the temporary directory basename.',
                  'compile_argv':[str(a.lean),'-j1','-o','<private-stage>/'+n+'.olean',n+'.lean'],
                  'kernel_argv':[str(a.lean.parent / 'leanchecker'),'-v',n],
                  'cwd':str(a.work / 'project/src')}
        observed = [field in ph for field in ('compile_argv','kernel_argv','compile_log_sha256','kernel_log_sha256')]
        if any(observed):
            require(all(observed), 'Incomplete authenticated phase metadata: ' + n)
            require(ph['compile_log_sha256']==digest(log) and ph['kernel_log_sha256']==digest(kernel),
                    'Original phase log digest changed: ' + n)
            compile_cmd=ph['compile_argv']
            require(isinstance(compile_cmd,list) and len(compile_cmd)==5 and
                    compile_cmd[:3]==[str(a.lean),'-j1','-o'] and compile_cmd[-1]==n+'.lean' and
                    Path(compile_cmd[3]).name==n+'.olean', 'Unexpected original compiler command: '+n)
            require(ph['kernel_argv']==[str(a.lean.parent/'leanchecker'),'-v',n],
                    'Unexpected original kernel-checker command: '+n)
            require(ph['compile_cwd']==ph['kernel_cwd']==str(a.work/'project/src'),
                    'Unexpected original phase working directory: '+n)
            record.update(compile_argv=compile_cmd,kernel_argv=ph['kernel_argv'],
                          argv_provenance='Recorded in the completed producer phase timing receipt.')
        (target / 'audit.json').write_bytes(canonical(record))
    return names, cache, evidence


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('work','baseline','source','lean','mathlib-root','tools','publisher','launcher','journal'):
        parser.add_argument('--' + name,type=Path,required=True)
    parser.add_argument('--run-id',required=True)
    parser.add_argument('--interval',type=int,default=10)
    parser.add_argument('--watch-seconds',type=int,default=7200)
    parser.add_argument('--max-batch',type=int,default=12)
    parser.add_argument('--seed-cache',type=Path,action='append',default=[],help='Optional read-only compatible cache to seed the publication mirror')
    parser.add_argument('--producer-done',type=Path,help='Marker created after producer exit and final outbox write')
    parser.add_argument('--max-final-retries',type=int,default=3)
    a=parser.parse_args()
    if min(a.interval,a.max_batch,a.max_final_retries)<1 or a.watch_seconds<0:
        parser.error('Positive interval, batch and retry limits required')
    for k,v in vars(a).copy().items():
        if isinstance(v,Path):setattr(a,k,v.resolve())
    require(a.interval>0 and a.max_batch>0,'Positive scheduling intervals required')
    sys.path.insert(0,str(a.tools))
    import checkpoint
    a.ck=checkpoint
    a.journal.mkdir(parents=True,exist_ok=True)
    # The publisher reads this local journal marker afresh for every isolated batch.
    mirror_config=a.journal/'publication-cache.json'
    if not mirror_config.exists() or a.seed_cache:
        checkpoint.atomic(mirror_config,canonical({'mirror':str(a.journal/'immutable-mirror'),
                                                   'seeds':[str(p.resolve()) for p in a.seed_cache]}))
    lock=(a.journal/'lock').open('a')
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    baseline=a.baseline.read_bytes()
    base=json.loads(baseline)
    launcher=a.launcher.read_bytes()
    start=time.monotonic()
    previous=a.journal/'published.json'
    done_count=len(base['modules'])
    if previous.exists():
        old=json.loads(previous.read_bytes())
        require(old['baseline_sha256']==digest(baseline),'Journal baseline mismatch')
        done_count=old['count']
    def emit(row):
        record={'utc':dt.datetime.now(dt.timezone.utc).isoformat(),**row}
        with (a.journal/'events.jsonl').open('a') as handle:handle.write(json.dumps(record)+'\n')
        print(json.dumps(record),flush=True)
    failures_after_close=0
    while True:
        snapshots=[]
        newest=done_count
        before=done_count
        for path in (a.work/'outbox').glob('*.json'):
            raw,idx=read_index(path)
            count=len(idx['modules'])
            newest=max(newest,count)
            if done_count<count<=done_count+a.max_batch:
                snapshots.append((count,raw,idx))
        for count,raw,idx in sorted(snapshots,key=lambda row:-row[0]):
            sh=digest(raw)
            try:
                with tempfile.TemporaryDirectory(dir=a.journal,prefix='frozen-') as tmp:
                    tmp=Path(tmp)
                    names,cache,evidence=freeze(a,base,raw,idx,tmp,launcher)
                    begin=time.monotonic()
                    emit({'stage':'frozen','index':sh,'count':count,'new':count-done_count,'cumulative_evidence':names})
                    cmd=[sys.executable,str(a.publisher),'--cache',str(cache),'--source',str(a.source),
                         '--mathlib-root',str(a.mathlib_root),'--lean',str(a.lean),'--evidence',str(evidence),
                         '--work',str(tmp/'remote'),'--run-id',a.run_id,'--tools',str(a.tools)]
                    output=a.journal/(sh+'.log')
                    with output.open('a') as f:
                        f.write('COMMAND '+json.dumps(cmd)+'\n');f.flush()
                        proc=subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT)
                    if proc.returncode:
                        emit({'stage':'retry','index':sh,'exit':proc.returncode,'log':output.name});break
                    statuses=[]
                    for x in output.read_text().splitlines():
                        if x.startswith('{'):
                            try:statuses.append(json.loads(x))
                            except json.JSONDecodeError: pass
                    canonical_ok=next(j for j in reversed(statuses) if j.get('stage')=='canonical')
                    durable=next(j for j in reversed(statuses) if j.get('stage')=='durable')
                    require(durable['snapshot']==sh and canonical_ok['modules']>=count,
                            'Publisher receipt differs from frozen snapshot')
                    response={'stage':'published','count':count,'new':count-done_count,
                              'index':sh,'baseline_sha256':digest(baseline),'immutable_commit':durable['commit'],
                              'receipt':durable['receipt'],'canonical_commit':canonical_ok['commit'],
                              'canonical_count':canonical_ok['modules'],'publish_s':round(time.monotonic()-begin,3)}
                    a.ck.atomic(previous,canonical(response));emit(response);done_count=count;break
            except (FileNotFoundError,ValueError) as exc:
                emit({'stage':'deferred','index':sh,'cause':str(exc)})
                continue
        if a.producer_done and a.producer_done.is_file():
            # Re-read the frontier after observing the terminal marker; the producer
            # may have created a final immutable outbox entry while a batch was sent.
            newest=max([done_count]+[len(read_index(p)[1]['modules']) for p in (a.work/'outbox').glob('*.json')])
            if newest<=done_count:
                emit({'stage':'drained','count':done_count});return
            failures_after_close=0 if done_count>before else failures_after_close+1
            if failures_after_close>=a.max_final_retries:
                raise SystemExit(f'Final durable checkpoint blocked after {failures_after_close} attempts: published {done_count}, outbox {newest}. See the journal.')
            if done_count>before:continue
        elif time.monotonic()-start>=a.watch_seconds:
            if newest>done_count:
                raise SystemExit(f'Publication watch expired with local frontier {newest}, durable {done_count}. Resume the journal.')
            return
        time.sleep(a.interval)
if __name__=='__main__':main()
