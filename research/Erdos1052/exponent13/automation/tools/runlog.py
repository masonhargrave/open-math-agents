"""Publish a run's start and its exact outcome to the owner's research fork."""
import argparse
from datetime import datetime,timezone
import gzip
import json
import os
from pathlib import Path
import re
import shlex
import signal
import subprocess
import sys
import tempfile
import uuid
from fork_sync import publish

def now():
    return datetime.now(timezone.utc).isoformat()

def safe_text(text):
    text=re.sub(r'(?i)(authorization\s*:\s*(?:bearer|token)\s+)\S+',r'\1[redacted]',text)
    text=re.sub(r'(?i)([?&](?:lease|token|access_token|password|secret)=)[^&\s]+',r'\1[redacted]',text)
    return re.sub(r'(?:gh[pousr]_[A-Za-z0-9]{15,}|github_pat_[A-Za-z0-9_]{15,})','[redacted]',text)

def run():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--run-id',required=True);p.add_argument('--stage',required=True)
    p.add_argument('--completed',action='append',default=[])
    p.add_argument('--recovery',required=True);p.add_argument('--cwd',type=Path,default=Path.cwd())
    p.add_argument('--timeout',type=int,default=300);p.add_argument('--outbox',type=Path,required=True)
    p.add_argument('command',nargs=argparse.REMAINDER)
    a=p.parse_args()
    argv=a.command[1:] if a.command[:1]==['--'] else a.command
    if not re.fullmatch(r'[a-zA-Z0-9_-]{1,90}',a.run_id) or not argv or a.timeout<1:
        p.error('Supply a safe run ID, positive timeout and a command after --.')
    if any(safe_text(w)!=w for w in argv):
        p.error('Put credentials in the authenticated environment, never in logged commands.')
    ident=datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')+'-'+uuid.uuid4().hex[:8]
    prefix=Path('runs')/a.run_id/ident
    folder=a.outbox/prefix
    folder.mkdir(parents=True)
    record={'run_id':a.run_id,'stage':a.stage,'started_utc':now(),'cwd':str(a.cwd.resolve()),
            'argv':argv,'command':shlex.join(argv),'completed_work':a.completed,'recovery':a.recovery,
            'timeout_seconds':a.timeout,'status':'started'}
    def event(filename):
        (folder/filename).write_text(json.dumps(record,indent=2)+'\n')
        # Upload only this event directory, even when an outbox contains older runs.
        with tempfile.TemporaryDirectory() as t:
            import shutil
            tree=Path(t)
            shutil.copytree(folder,tree/prefix)
            sha,count=publish(tree,'Research run '+a.run_id+' '+record['status']+' '+a.stage)
        print(record['status'],sha,flush=True)
    event('start.json')
    with tempfile.TemporaryFile() as output:
        try:
            process=subprocess.Popen(argv,cwd=a.cwd,stdout=output,stderr=subprocess.STDOUT,start_new_session=True)
            try:
                code=process.wait(timeout=a.timeout)
            except subprocess.TimeoutExpired:
                os.killpg(process.pid,signal.SIGTERM)
                try:process.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    os.killpg(process.pid,signal.SIGKILL);process.wait()
                code=124
                record['error']='Research step exceeded its '+str(a.timeout)+'-second time budget.'
        except OSError as exc:
            code=127;record['error']=str(exc)
        output.seek(0)
        log=safe_text(output.read().decode('utf-8',errors='replace'))
    record.update(status='completed' if code==0 else 'failed',returncode=code,finished_utc=now())
    if code!=0 and 'error' not in record:record['error']=log[-8000:] or f'Process exited with status {code} without diagnostic output.'
    record['completed_work'] += [line for line in log.splitlines() if line.startswith('Durably saved ')]
    commands=[line[2:] for line in log.splitlines() if line.startswith('$ ')]
    if code!=0:record['last_command']=commands[-1] if commands else record['command']
    data=gzip.compress(log.encode(),mtime=0)
    parts=[]
    for i,offset in enumerate(range(0,len(data),8_000_000)):
        part=f'command-output.gz.part{i:03d}'
        (folder/part).write_bytes(data[offset:offset+8_000_000]);parts.append(part)
    record['output_parts']=parts
    event('result.json')
    return code

if __name__=='__main__':
    sys.exit(run())
