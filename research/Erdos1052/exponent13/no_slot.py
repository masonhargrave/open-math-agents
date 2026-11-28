"""Search cap-zero branches with cached support closure; exact rational abundancy endpoints.
Each candidate must supply all non-dyadic, non-3 children. Reject repeated sources
in its entire closure. At fixed r, all additional primes have charge zero.
"""
from fractions import Fraction as F
from math import prod,isqrt
from sys import argv
from sympy import primerange,isprime as sympy_isprime,nextprime
from functools import lru_cache
from time import monotonic
import json
from pathlib import Path
isprime=lru_cache(None)(sympy_isprime)
N=int(argv[1]); V=int(argv[2]); stepsmax=int(argv[3]); grouped=argv[4:] or ['191:71','191:191','281:71','281:281','383:47','383:71','1031:47','1031:1031','1523:47']
out=Path(__file__).parent
# Smallest prime factor for even successors reduced by their two-part.
from array import array
from sympy import factorint
@lru_cache(None)
def fr(p):return factorint(p+1)
for group in grouped:
 r,s=map(int,group.split(':'))
 A={11,43,47,53,71}|({r} if r else set());fixed=set(A);todo=list(A);used=({s} if s else set())
 while todo:
  p=todo.pop()
  for q in fr(p):
   if q>3:
    assert q not in used;used.add(q)
    if q not in fixed:fixed.add(q);todo.append(q)
 forbidden={2,3,5,7,13,17,19,23,31,103,617,398581}
 ok={};pa={};sup={};succ={}
 def incorporate(p,cs):
  if p in forbidden or p in ok: return False
  if (p not in fixed and (p+1)%3==0) or (p not in fixed and used&cs) or any(q not in ok for q in cs):return False
  cl={p};su={}
  for q in cs:
   for c,src in [(q,p),*sup[q].items()]:
    if c in su and su[c]!=src:return False
    su[c]=src
   cl.update(ok[q])
  ok[p]=cl;sup[p]=su;succ[p]=cs
  for q in cs:pa.setdefault(q,[]).append(p)
  return True
 for p in sorted(fixed):incorporate(p,{q for q in fr(p) if q>3})
 assert fixed<=ok.keys()
 def sweep():
  eligible=sorted(set(ok)-used)
  def rec(i,m,cs):
   nonlocal_new=0
   z=2*m
   while z<=N+1:
    p=z-1
    if p not in ok and p%3==1 and isprime(p):
     nonlocal_new+=int(incorporate(p,cs))
    z*=2
   for j in range(i,len(eligible)):
    t=eligible[j]
    if m*t*2>N+1:break
    nonlocal_new+=rec(j+1,m*t,cs|{t})
   return nonlocal_new
  return rec(0,1,set())
 while sweep():pass
 ids=sorted(ok);T=ids[-1]
 tailK=nextprime((N+1).bit_length()-1)
 while tailK<53 and not isprime(2**tailK-1):tailK=nextprime(tailK)
 # Future leaves have odd prime exponents >= tailK. Bounds geometric sum.
 tail=1/(1-F(4,3)*F(2,2**tailK));dyad=1+F(1,2**128)
 restore=(1+F(1,10**18)) if s else F(1)
 opt=[p for p in ids if p<=V and p not in fixed]
 def bound(v):
  i,nodes,ex,supp=v
  prefix=F(2**15,3**9)*prod((F(p+1,p) for p in nodes))
  if prefix>=2:return prefix,prefix
  mask=ex
  rem=[]
  for p in ids:
   if p in nodes or not ok[p].isdisjoint(mask):continue
   if any(q in supp and src!=supp[q] for q,src in sup[p].items()):continue
   rem.append(p)
  W={}
  def parent(c):
   stride=2*c
   k=(N+1)//stride+1
   # All parents >N are uncharged, hence 2*k*c-1 == 1 mod 3.
   while k*c%3!=1:k+=1
   first=stride*k-1
   return max([F(first+1,first-1)]+[W[p] for p in pa.get(c,[]) if p in W])
  for p in reversed(rem):W[p]=F(p+1,p)*parent(p)
  ub=prefix*prod(W[p] for p in rem if not succ[p])*prod(parent(c) for c in nodes-set(supp))*tail*dyad*restore
  return prefix,ub
 start=(0,fixed,set(),{q:src for p in fixed for q,src in sup[p].items()}|({s:0} if s else {}))
 pending=[start];steps=0;leaves=0;worst=None;ts=monotonic()
 while pending and steps<stepsmax:
  v=pending.pop();i,nodes,ex,supp=v
  lo,hi=bound(v);steps+=1
  if lo>=2 or hi<2:continue
  while i<len(opt) and (opt[i] in nodes or not ok[opt[i]].isdisjoint(ex) or any(q in supp and supp[q]!=j for q,j in sup[opt[i]].items())):i+=1
  if i==len(opt):leaves+=1;worst=(sorted(nodes),float(lo),float(hi));break
  p=opt[i]
  pending.append((i+1,nodes,ex|{p},supp))
  pending.append((i+1,nodes|ok[p],ex,supp|sup[p]))
 res={'slot':group,'size':len(ids),'cut':N,'branch':V,'steps':steps,'stack':len(pending),'survive':leaves,'worst':worst,'seconds':round(monotonic()-ts,1)}
 print(json.dumps(res),flush=True)
