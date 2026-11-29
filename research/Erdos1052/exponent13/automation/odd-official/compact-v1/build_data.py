"""Encode the mathematical records of the certified trees; no generated tactic text is stored."""
from collections import Counter
from pathlib import Path
from sympy import factorint
from hashlib import sha256
import json

here=Path(__file__).resolve().parent
ck=here/'inputs'
rows=[]; trees=[]; offsets={}; seed_sizes={}
for seed,folder,data in [(281,'r281/state','r281-tree.json'),(383,'outer-cases','r383-sharp-tree.json')]:
    rr=json.loads((ck/'r281'/f'transitions-{seed}.json').read_text()); tt=json.loads((ck/folder/data).read_text()); assert len(rr)==len(tt)
    offsets[seed]=len(rows);seed_sizes[seed]=len(rr);rows.extend(rr);trees.extend(tt)
primes=sorted({p for row in rows for p in row['inventory']}); pi={p:i for i,p in enumerate(primes)}
links={p:[q for q in factorint(p+1) if q>3] for p in primes};assert all(q in pi for xx in links.values() for q in xx)
closure={}; sources={}
for p in primes:
    closure[p]={p}.union(*(closure[q] for q in links[p]));ss={q:p for q in links[p]}
    for q in links[p]:
        for y,x in sources[q].items():assert y not in ss or ss[y]==x,(p,y);ss[y]=x
    sources[p]=ss

def clashes(p,x):return any(sources[p][q]!=sources[x][q] for q in sources[p].keys() & sources[x].keys())
# A compact Lean-friendly varint; only ASCII alphanumerics, '-' and '_' occur.
alphabet='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
def encode(xs):
    ans=[]
    for x in xs:
        assert x>=0
        while x>=32:ans.append(alphabet[32+x%32]);x//=32
        ans.append(alphabet[x]);
    return ''.join(ans)

def decode(s):
    ans=[];v=0;k=1
    for a in s:
        i=alphabet.index(a);v+=k*(i%32)
        if i>=32:k*=32
        else:ans.append(v);k=1;v=0
    assert k==1;return ans

def delta(xs):return [v-(xs[j-1] if j else 0) for j,v in enumerate(xs)]

def block(xss):return [v for xs in xss for v in [len(xs),*xs]]

field={};field['primes']=delta(primes);field['children']=block([sorted(pi[q] for q in links[p]) for p in primes]);field['stateCutoffs']=block([[row['floor'],row['cutoff']] for row in rows]);
for name,key in [('initialSupport','fixed'),('inventories','inventory')]:field[name]=block([delta(sorted(pi[p] for p in row[key])) for row in rows]);
hints=[];nodes=[];counts=Counter();maxb=0;front_lookup={}
for seed,offset in offsets.items():
    for rid in range(offset,offset+seed_sizes[seed]):
        row=rows[rid];front_lookup[seed,row['floor'],tuple(sorted(row['fixed']))]=rid
for rid, (r,tree) in enumerate(zip(rows,trees)):
    seed=281 if rid<offsets[383] else 383
    tokens=[]
    def walk(node,A,C):
        global maxb
        k=next(iter(node)); counts[k]+=1
        if k=='split':
            p=node[k];assert p in C-A
            walk(node['yes'],A|closure[p],{x for x in C if not clashes(p,x)})
            walk(node['no'],A,{x for x in C if p not in closure[x]})
            tokens.append(2*pi[p]+1)
        else:
            if k=='low':assert set(node[k])==A; tag=0
            elif k=='high':assert set(node[k])==C;tag=1
            elif k=='open':
                assert set(node[k])==A==C;child=front_lookup[seed,r['cutoff'],tuple(sorted(A))];assert child>rid;tag=2+2*child
            elif k=='local':
                assert A==C;assert all(q in A for q,z in node[k]);b=14+sum(((p+1)&-(p+1)).bit_length()-1 for p in A);maxb=max(maxb,b)
                tag=3+2*len(hints);hints.append([z for q,z in sorted(node[k])]);
            else:assert False
            tokens.append(2*tag)
    walk(tree,set(r['fixed']),set(r['inventory']));nodes.append(tokens)
field['trees']=block(nodes);field['leafFloors']=block(hints)
strings={n:encode(xs) for n,xs in field.items()};assert all(decode(s)==field[n] for n,s in strings.items());(here/'artifacts/compact.json').write_text(json.dumps(strings,separators=(',',':')));print('states',len(rows),'primes',len(primes),'edge labels',len({q for xx in links.values() for q in xx}),'max edge',max(q for xx in links.values() for q in xx));print('trees',counts,'max local b',maxb);print('field bytes',{n:len(s) for n,s in strings.items()},'total',sum(map(len,strings.values())))
