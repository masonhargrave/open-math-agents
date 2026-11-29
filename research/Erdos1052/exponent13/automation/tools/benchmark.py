"""Report observed local and published rates and exact phase durations."""
from datetime import datetime
from pathlib import Path
import argparse,json,statistics
def median(v):return round(statistics.median(v),3) if v else None
def parse(s):return datetime.fromisoformat(s.replace('Z','+00:00'))
def read_events(p):
    result=[]
    if not p.is_file():return result
    for l in p.read_text().splitlines():
        try:result.append(json.loads(l))
        except ValueError:pass
    return result
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--pump',type=Path,required=True)
    a=ap.parse_args();e=read_events(a.work/'evidence/events.jsonl');pub=read_events(a.pump/'events.jsonl')
    warm=next(x for x in e if x['stage']=='warm_ready')
    checked=[x for x in e if x['stage']=='local_receipt']
    modules=set(); rows=[]
    for r in checked:
        if r['module'] not in modules:rows.append(r);modules.add(r['module'])
    if not rows:raise SystemExit('No completed module')
    elapsed=(parse(rows[-1]['utc'])-parse(warm['utc'])).total_seconds()
    amt={k:median([r[k] for r in rows]) for k in ('compiler_s','kernel_s','checkpoint_s')}
    res={'initial_modules':warm['validated'],'initial_classifier':warm['classifier'],'local_new_modules':len(rows),'local_new_classifier':rows[-1]['classifier']-warm['classifier'],'elapsed_warm_seconds':elapsed,'local_modules_per_hour':round(len(rows)*3600/elapsed,1),'median_seconds':amt,'aggregate_work_s':round(sum(sum(r[k] for k in ('compiler_s','kernel_s','checkpoint_s')) for r in rows),1),'last_module':rows[-1]['module'],'local_total':rows[-1]['total'],'local_classifier':rows[-1]['classifier'],'init_validation_s':warm['init_s'],'errors':[r for r in e if r['stage']=='failed']}
    res['pump_stages']=[{k:r[k] for k in ('stage','count','new','duration','canonical_commit','elapsed_s','utc') if k in r} for r in pub if r['stage'] in ('durable','published','failed')][-4:]
    print(json.dumps(res,indent=2))
