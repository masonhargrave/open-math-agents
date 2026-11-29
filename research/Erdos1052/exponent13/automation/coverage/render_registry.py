"""Render the complete formal desk and exact upstream path matches from frozen inputs."""
import json
from pathlib import Path
from collections import Counter
from datetime import datetime
from pathlib import PurePosixPath

base=Path(__file__).resolve().parent
data=json.loads((base/'out/formal-cases.json').read_text())
prfile=json.loads((base/'out/submission-watch.json').read_text())
root=data['root']
prs=prfile['pull_requests']
direct=data['merged_proofs']
repo='https://github.com/lefttosolve2/open-math-agents'
cases=[data['root_desk'],*data['cases']]
assert len({r['id'] for r in cases})==len(cases)
proofprs={}; redprs={}
for pr in prs:
    for f in pr['paths']:
        d,q=f.split('/',1)
        if not q.endswith('.lean'): continue
        q=q[:-5]
        if not (q==root or q.startswith(root+'.')): continue
        if d=='reductions':
            q=q.rsplit('.',1)[0]
            redprs.setdefault(q,[]).append(pr)
        if d=='proofs':
            proofprs.setdefault(q,[]).append(pr)
def prlist(group):
    return ', '.join(f"[#{i['number']}]({i['url']}) @{i['author']} ({'merged' if i['merged'] else i['state']})" for i in group)
def handling(s):
    if not s:return 'Root synthesis and publication'
    if s.startswith('R1.H1.R2.H2'):return 'Owner prepares odd H2 single file'
    if s.startswith('R1.H1.R1'):return 'Odd exponent-factor pool'
    if s.startswith('R1.H1'):return 'Odd prime-present pool'
    if s.startswith('R1.H2.R1'):return 'Low-even residue pool'
    if s.startswith('R1.H2.R2'):return 'Low-even publication / support pool'
    if s.startswith('R1.H2'):return 'Low-even synthesis'
    if s.startswith('R1.H3'):return 'High-even support and present-prime pools'
    if s.startswith('R2.H1.R1.H4'):return 'External 47-normalization watch'
    if s.startswith('R2.H1.R1.H3'):return '23 normalization, supplier pool'
    if s.startswith('R2.H1.R1.H2'):return '31 normalization, path pool'
    if s.startswith('R2.H1.R1.H1'):return '43 normalization, prime-size pool'
    if s.startswith('R2.H1'):return 'Four normalizations / external watch'
    if s.startswith('R2.H2'):return 'Closed ancestor / verdict watch'
    if s.startswith('R3.H1'):return 'Prime-present synthesis'
    return 'No-23/31 synthesis / transfer'
headers=['Exact target suffix and desk','Merged proof file or proved ancestor','Desk solved / leases','Latest public note authors','Merged child reductions','Relevant upstream paths reviewed','Research responsibility']
head=f'''# Upstream formal targets and leases

Snapshot UTC {data['checked_utc']}. Prefix for every suffix is `{root}`. Every target links to its full exact desk ID. See [formal-cases.json](out/formal-cases.json) for all complete Lean hypotheses, immutable source locations and raw public status. The snapshot reads all reductions in [this upstream revision]({repo}/tree/{data['main']}) and validates their Git blob hashes. Every consecutive H declaration in those source files contributes a row. Alternative reductions at the same target may overlap. The root has {data['reduction_files']} reduction files in its subtree, {len(cases)-1} formal descendants and {len(direct)} direct upstream proofs. Ledger verification is distinct from the live status returned by the desk. A pending reduction appears on its parent row. Pending proofs appear on their exact target rows.

The listed GitHub authors come from individual public PR metadata and the mapping from the complete changed-file list. Public note authors may have handed their lease back. “Pooled” responsibilities in the companion register are internal assignments. An empty public team is a point-in-time availability check. The title search can miss newly opened, renamed or unindexed PRs; query the exact changed path again immediately before any submission.

'''
def parse(r):
    q=r['id'];s=q.removeprefix(root).lstrip('.')
    ancestors=[x for x in direct if q.startswith(x+'.')]
    upstream=(f'[proof]({repo}/blob/{data["main"]}/proofs/{q}.lean)' if q in direct else ('covered by '+max(ancestors,key=len).removeprefix(root).lstrip('.') if ancestors else '—'))
    team=','.join('@'+x for x in r.get('public_handles',[]) if x)
    lease=str(r.get('live_agents','unknown'))+(' '+team if team else '')
    desk=('yes' if r.get('desk_solved') else 'no') if r.get('registered') else 'unregistered/unknown'
    notes=', '.join(dict.fromkeys('@'+n['handle'] for n in r.get('latest_notes',[]) if n.get('handle'))) or '—'
    nexts=', '.join(x[len(q)+1:] for x in r['child_reductions']) or '—'
    matches=prlist(proofprs.get(q,[])+redprs.get(q,[])) or '—'
    return [f'[{s or "Root"}](https://lefttosolve.com/p/{q})',upstream,desk+' / '+lease,notes,nexts,matches,handling(s)]
text=head+'| '+' | '.join(headers)+' |\n| '+' | '.join('---' for _ in headers)+' |\n'
for r in cases:text+='| '+' | '.join(parse(r))+' |\n'
(base/'formal-targets.md').write_text(text)
print('Generated formal-targets.md with',len(cases),'rows')
