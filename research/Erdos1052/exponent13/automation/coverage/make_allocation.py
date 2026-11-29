"""Render the research assignments from the pinned register and a finite, auditable hourly rotation."""
from datetime import datetime,timedelta,timezone
from zoneinfo import ZoneInfo
from pathlib import Path
from collections import Counter
import json
p=Path(__file__).resolve().parent
base = p if (p/'out/formal-cases.json').is_file() else p.parent
data=json.loads((base/'out/formal-cases.json').read_text())
root=data['root']
ET=ZoneInfo('America/New_York')
epoch=datetime(2026,11,29,3,tzinfo=timezone.utc)
stem='https://github.com/masonhargrave/open-math-agents/blob/research/erdos1052-exponent13/research/Erdos1052/exponent13/automation/'
hours=lambda k:(epoch+timedelta(hours=k)).astimezone(ET).strftime('%b %d %H:%M %Z')
categories=['Actively being researched','Awaiting computational verification','Awaiting Lean verification','Awaiting publication','Covered by another proof','Queued due to resource constraints']
act,num,lean,pub,covered,queue=categories
roles={
'O':'Odd H2 packaging (replay383)',
'V':'High-even absence (even_present)',
'J':'Odd joint 47 (odd_only23)',
'L':'Low-even complements (low_even_verifier)',
'P':'Normalized prime-present transport (cross_branch_watch)',
'S':'Structural finiteness (prime_power_transfer)',
'R':'Original-number suppliers and publication (Mason’s lead agent)'}
rot={k:[] for k in roles}
def add(lane,key,work):
    rot[lane].append({'key':key,'work':work})
add('O','odd-H2','Link the compact certificate under the registered parent, prove ordinary-kernel obligations, and run the official exact one-file checker.')
add('V','high-even-383','Advance one unclaimed, source-hash-matched classifier module and promote its compiler and axiom receipts in the common 383 cache.')
for val in [991,1103,1151,1187,1471,1487,1583,2111,2161,2207,2851,3167,3967]:
    add('J',f'joint47-{val}',f'Odd a≥64, 23,31,47 present and least optional prime {val}. Reuse the exact row certificate if present. Otherwise certify its residual abundance windows for a>400.')
for prime,ls in [(23,[47,53,71,127]),(31,[47,53,61,71])]:
    for v in ls:
        add('L',f'low-{prime}-{v}',f'Only {prime} present, a≡8 mod 16, inherited H2 conditions, {v} first present in {ls}. Prove the remaining abundance margin or an explicit support contradiction from n.')
# Stagger both prime-presence patterns before returning to the next enumerated prime.
rot['L']=[rot['L'][i] for i in [0,4,1,5,2,6,3,7]]
for d in [20,24,33]:
    for t in ['31','23','both with 47','both without 47']:
        region=f'v₂(a)={d}' if d<33 else '2^33 divides a'
        details={'31':'Translate the normalized-31 least-support restriction after splitting on 43; justify the full original-number support.', '23':'Control the zero-charge cofactors with the normalized-23 or normalized-43 balance.', 'both with 47':'Use the exact five-charge budget and the ≥929 floor to bound off-chain abundance.', 'both without 47':'Use the high-even first-present alternatives 53,61,71,107,127,131,137,191; separate ordinary versus seed supply.'}
        add('P',f'high-{d}-{t.replace(" ","-")}',f'{region}, {t} present. '+details[t])
for v in [53,61,71,107,127,131,137,191]:
    add('P',f'high-joint-no47-first-{v}',f'Across all three high residues, joint presence with 47 absent and first present {v}. Prove a common cofactor lemma; separate residue-dependent seed inputs explicitly.')
for t in ['odd43-prime-a','odd23-common-small','odd23-common-tail','odd23-distinct']:
    details={'odd43-prime-a':'43 present, odd a and exactly one of 23/31. Reuse the normalized primality theorem, then bound the prime a itself.',
      'odd23-common-small':'Only 23, no 43, common supplier of 11 and 23. Test the five surviving q≤100000 by exact abundance and finite support.',
      'odd23-common-tail':'Same common supplier, q>100000. Bound all remaining factors under the exact balance.',
      'odd23-distinct':'Only 23, no 43, distinct suppliers of 11 and 23. Bound the product on two independent chains.'}
    add('R',t,details[t])
for v in [71,107,127,131,137,53,61]:
    if v in (53,61):
        for extra in ({53:['317 present','317 absent, 953 present','317 and 953 absent'],61:['487 present','487 absent, 1097 present','487 and 1097 absent']}[v]):
            add('R',f'odd-joint-{v}-{extra}',f'Odd joint no47 first present {v}, {extra}. Extend the certified supplier floor with exact off-path abundance.')
    else:add('R',f'odd-joint-{v}',f'Odd joint no47, first present {v}. Find a mandatory successor and bound its remaining abundance with original-number hypotheses.')
for v in [61,557,743,991,1487,2293,'tail']:
    add('R','odd31-'+str(v),f'Odd, 31 only, 43 either way, least supplier '+(f'{v}. Use the forced larger supplier to charge an additional edge.' if v!='tail' else '≥3347. Bound the remainder in the exact product.'))
# Current lead case is 71. Interleave the two unsampled single-prime families early.
rot['R']=[rot['R'][i] for i in [4,1,15,5,2,16,0,6,3,17,7,18,8,19,9,20,10,21,11,12,13,14]]
assert len({x['key'] for x in rot['R']})==22
add('S','two-path','Prove a bound on branching at a cut with fixed path roots, then seek a decreasing quantity that bounds depth.')
add('S','exponent-window-present','On the registered odd exponent-factor window children, exploit a forced prime in [401,3613] or [401,3673], tracking multiplicities.')
add('S','exponent-window-absent','For the two complementary odd windows, estimate multiple large cyclotomic factors and bound same-prime exponent growth.')
add('S','normalized47','Audit the normalized-47 target from arbitrary admissible sets U; bound path branches without assuming an original-number converse.')
add('S','prime-count','Derive the total prime-count hypothesis needed by Subbarao–Warren; test whether cut branching can still have unbounded depth.')
add('S','low-residue','Low-even residual-window route, after using two covered parent proofs. Derive a uniform bound or checked bridge for the four remaining congruence cells.')
# Additional priorities after the first certificate in a dedicated stream is exhausted.
handoff={'O':'Oldest unstaffed R task, then single-prime normalized 23 or 31. Publication remains with Mason.','V':'Oldest outstanding high-prime-present computation in P, including zero-charge support.','J':'Oldest uncovered R task after all joint-47 rows have passed.','L':'Oldest unresolved P task.','P':'Oldest unresolved R task.','S':'Stay with structural simplification or the unsolved exponent-window sibling.','R':'Pick oldest due unowned obligation, independently check an eligible proof, and publish as Mason.'}
def pos(lane,key):return next(i for i,v in enumerate(rot[lane]) if v['key']==key)
rows=[]
def label(s,c):
    direct=[k[len(root)+1:] for k in data['merged_proofs']]
    inherited=next((v for v in direct if s==v or s.startswith(v+'.')),None)
    if inherited:return covered,'Upstream',None,'Reuse upstream proof '+inherited+' under the exact ancestor hypotheses.'
    if s in ['R1.H2.R2.H1.R1.H1','R1.H2.R2.H2.R1.H1']:
        i=57047 if '.H1.R1.H1' in s.split('R2.')[-1] or s.endswith('R2.H1.R1.H1') else 57045
        return lean,'Owner publication; independent CI',None,f'Read official verdict on #{i}; repair only a real checker diagnostic. Already submitted.'
    if s=='R1.H1.R2.H2':return lean,'O','odd-H2','Dedicated compiler and packaging effort. Full original proof local; retry the single-file target.'
    if s.startswith('R1.H1.R1'):
        k='exponent-window-absent' if s.endswith('R1.H2') and s.count('R1')>=3 else 'exponent-window-present'
        return queue,'S',k,'Inspect the exact window in the linked statement; use its appropriate presence/absence plan.'
    if s.startswith('R1.H1'):return act,'R','odd-joint-71','Aggregate odd result depends on O, J and the only-23/only-31 subcases. R develops prime-present suppliers.'
    if s.startswith('R1.H2.R1'):return queue,'S','low-residue','Alternative congruence route. Use L wherever its original hypotheses cover the number. Revisit the exact remaining congruences in the structural rotation.'
    if s.startswith('R1.H2'):
        i='low-31-47' if s.startswith('R1.H2.R2.H2') else 'low-23-47'
        return act,'L',i,'Shared support and mass lemma for both H2 complements; the detailed first-present queue gives all eight children.'
    if s.startswith('R1.H3'):
        d=24 if s.endswith('.R1.H2') else 33 if s.endswith('.R1.H3') else 20
        return act,'P',f'high-{d}-31','P develops the prime-present part across residues; V checks the complementary shared absence theorem.'
    if s=='R2.H1.R1.H1':return queue,'R','odd43-prime-a','Normalized 43: reuse the independent prime-exponent result for odd a and tackle its remaining size. P handles even original-number cases.'
    if s=='R2.H1.R1.H2':return act,'P','high-20-31','Prove the checked transport into the normalized-31 result. The arbitrary-set converse needs a separate proof.'
    if s=='R2.H1.R1.H3':return queue,'R','odd23-distinct','Normalized 23: split ordinary suppliers; carry both odd and high-even hypotheses explicitly.'
    if s=='R2.H1.R1.H4':return queue,'S','normalized47','Treat the exact abstract support in its own domain; reuse the certificate only after matching premises.'
    if s=='R3.H2':return lean,'V','high-even-383','Combine the registered low absence result and local odd contradiction once V completes the shared high absence certificate.'
    if s in ['R2.H1','R3.H1','ROOT']:return act,'R','odd-joint-71','Lead synthesis with seven lanes; J, L, P and R attack different prime-presence subcases.'
    raise ValueError(s)
for c in [data['root_desk']]+data['cases']:
    s=c['id'][len(root)+1:] or 'ROOT'
    state,lane,key,obj=label(s,c)
    rows.append(dict(target=c['id'],suffix=s,category=state,owner=lane,queue_key=key,next=obj,exact_hypotheses=c.get('source'),line=c.get('line')))
assert len(rows)==46 and len(set(i['target'] for i in rows))==46
payload=dict(upstream=data['main'],epoch_utc=epoch.isoformat(),categories=categories,roles=roles,cycle=rot,release_rule=handoff,targets=rows)
(p/'allocation.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2)+'\n')
md=['# Active proof allocation', '', 'Allocation began November 28 at 10 p.m. Eastern. The seven available execution slots comprise six specialist researchers and the lead. Job names below identify resumable assignments. A process may stop between invocations. Each later run restores the fork record and assigns an available worker to the due obligation.', '', '[Exact hypotheses and ownership register](REGISTER.md) · [Source declarations for every formal child](formal-targets.md) · [Machine-readable assignments](allocation.json)', '', '## Current proof work', '', '| Researcher | Current work | Immediate reassignment after completion |','|---|---|---|']
for lane,v in roles.items():
    md.append(f'| {v} | {rot[lane][0]["work"]} | {handoff[lane]} |')
md+=['','The lead handles owner publication. A second researcher or upstream CI independently checks a new result before it receives verified status. Targeted literature and overlap checks belong to a reviewer outside the case being written. Match shared inputs before starting any compiler. The odd H2 checker and the high-even 383 checker use different evidence.','','## Workflow categories','','| Category | Meaning and current examples |','|---|---|']
for state,meaning in zip(categories,['A named worker is developing a lemma or performing a scheduled shared proof calculation. After the first eight low-even prime floors passed, its researcher used the free portion of this pass for the five odd-only-23 common suppliers.','A proposed finite check still needs numeric reproduction, e.g. the second-supplier test on the five known only-23 common roots. A bounded but unsuccessful exploratory run supplies no exclusion.','A mathematical or computational result has an outstanding kernel or official CI step. Includes the odd H2 one-file artifact, high-even 383 and submitted low-even #57045/#57047.','A complete eligible checker-compatible result is ready to send or has an accepted verdict awaiting upstream publication. No new unsent registered proof qualified at this allocation.','The direct main proof or an applicable proved ancestor discharges this case. The joint-47 least-prime 2591 is also covered by the fork’s local least_prime_after_rows theorem.','The target has a named next turn in the hourly service table. A queued turn does not assert a live worker.']):
    md.append('| '+state+' | '+meaning+' |')
md+=['','## Hourly service plan','','The existing hourly research invocation is the dispatcher. The first future invocation is **11 p.m. Eastern on November 28**. Before a pass, recover the previous receipts. A free worker takes the earliest due unowned task immediately. A blocked or late pass leaves its task outstanding at the front of the queue. After one bounded attempt, preserve the result and return the task to the end of its lane if still open. Reuse a single theorem or verified module for all matching rows. Completed, duplicated and externally active tasks are skipped in favor of the next eligible one. Run `python3 due.py` from this folder. Charge missed appointments to the oldest unserved slot and report its recovery in the next journal. Every structural slot keeps developing the path/prime-count method, applying it to the scheduled predicate. Each listed time is a due slot for a bounded attempt. All times use America/New_York.','','| Lane and due slot | Obligation |','|---|---|']
for lane,arr in rot.items():
    for i,v in enumerate(arr):
        md.append('| '+lane+' · '+(hours(i) if len(arr)>1 else 'each hourly pass')+' | **'+v['key']+'**. '+v['work']+' |')
md+=['','## All 45 registered children and their common root','','Each ID below appends to `'+root+'`. The linked definition is the exact mathematical statement. Parent or composite assignments cover the aggregate result while their listed workers develop narrower components. A row can be active through one component while a different component waits in the rotation.','','| Target | Current category | Researcher or shared obstacle | Next mathematical objective |','|---|---|---|---|']
for r in rows:
    target=r['suffix']; src=r['exact_hypotheses'];link=f'[{target}]({src})' if src else f'[{target}](https://lefttosolve.com/p/{root})'
    if src and '#L' not in src and r['line']:link=f'[{target}]({src}#L{r["line"]})'
    lane=r['owner'];name=roles.get(lane,lane)
    if r['queue_key']:name+=f', {hours(pos(lane,r["queue_key"]))}'
    md.append(f'| {link} | {r["category"]} | {name} | {r["next"]} |')
(p/'ALLOCATION.md').write_text('\n'.join(md)+'\n')
