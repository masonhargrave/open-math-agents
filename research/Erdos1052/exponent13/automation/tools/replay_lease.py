"""Reserve high-even module sets across hosts via expected-head commits on Mason's fork."""
from datetime import datetime, timedelta, timezone
import base64
import json
import subprocess
import time
from urllib.parse import quote

import fork_sync as fork

PATH = 'high-even/active-replay.json'
FULL = 'high-even-full'
TTL = timedelta(minutes=12)
REFRESH_SECONDS = 180
MUTATION = 'mutation($i:CreateCommitOnBranchInput!){createCommitOnBranch(input:$i){commit{oid}}}'

def utc():
    return datetime.now(timezone.utc)

def moment(value):
    return datetime.fromisoformat(value.replace('Z','+00:00'))

def active(record, now):
    records = [record, *record.get('peers', [])] if record else []
    return [{k:v for k,v in r.items() if k!='peers'} for r in records
            if r.get('state') not in {'released','finished'} and moment(r['expires_at'])>now]

def transition(record, action, owner, resource, modules, now):
    rows = active(record, now)
    own = next((r for r in rows if r['run_id']==owner),None)
    rest = [r for r in rows if r['run_id']!=owner]
    if action=='acquire':
        # A process with the same run ID may be alive on another host.
        if own:
            return None, own['run_id']
        for other in rest:
            if resource==FULL or other['resource']==FULL or set(other.get('modules',[]))&set(modules):
                return None, other['run_id']
    elif action=='renew':
        if not own:
            raise RuntimeError('The fork lease expired or was reassigned before renewal')
        if own['resource']!=resource or set(own.get('modules',[]))!=set(modules):
            raise RuntimeError('Fork lease scope changed during replay')
    elif action=='release':
        if not own:
            return None, None
        empty = dict(own,state='released',renewed_at=now.isoformat(),expires_at=now.isoformat())
        return (dict(rest[0],peers=rest[1:]) if rest else empty),None
    else:
        raise ValueError('Unknown replay lease transition')
    row = dict(run_id=owner,resource=resource,renewed_at=now.isoformat(),
               expires_at=(now+TTL).isoformat(),state='active')
    if resource!=FULL:
        row['modules']=sorted(set(modules))
    merged = rest+[row]
    return dict(merged[0],peers=merged[1:]),None

def read(head):
    obj=fork.api(fork.API+'/contents/'+fork.ROOT+'/'+PATH+'?ref='+head,allow_missing=True)
    return json.loads(base64.b64decode(obj['content'])) if obj else {}

class Lease:
    def __init__(self, owner, resource, modules):
        self.owner=owner
        self.resource=resource
        self.modules=modules
    def change(self, action):
        for attempt in range(6):
            head=fork.head()[0]
            record=read(head)
            new, conflict=transition(record,action,self.owner,self.resource,self.modules,utc())
            if new is None:
                return conflict
            if fork.api('user')['login'].casefold()!=fork.OWNER:
                raise RuntimeError('Mason’s fork requires the owner identity to write a replay lease')
            payload={'query':MUTATION,'variables':{'i':{
                'branch':{'repositoryNameWithOwner':fork.REPO,'branchName':fork.BRANCH},
                'expectedHeadOid':head,'message':{'headline':f'{action.capitalize()} high-even replay lease {self.owner}'},
                'fileChanges':{'additions':[{'path':fork.ROOT+'/'+PATH,'contents':base64.b64encode(
                    (json.dumps(new,sort_keys=True)+'\n').encode()).decode()}]}}}}
            cmd=subprocess.run(['gh','api','graphql','--input','-'],input=json.dumps(payload),
                               text=True,capture_output=True,timeout=35)
            if not cmd.returncode and json.loads(cmd.stdout).get('data',{}).get('createCommitOnBranch'):
                return None
            newhead=fork.head()[0]
            if read(newhead)==new:
                return None
            if head==newhead or attempt==5:
                raise RuntimeError('Failed to update replay lease: '+cmd.stderr.strip()[-360:])
            time.sleep(0.25*(1+attempt))
        raise RuntimeError('The research branch remained busy during lease update')
