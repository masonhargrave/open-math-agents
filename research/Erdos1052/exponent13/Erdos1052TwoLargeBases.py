"""Exploratory exact-rational check for the two-prime odd branch of Erdős 1052.

Given two distinct prime factors of a both exceeding 400, the checked
single-index and mixed-pair lemmas produce three distinct primes q = 19 mod 24.
The singleton roots exceed 7800 (finite prime-order check below); the mixed
root has order 2tu at the base 2 and is 1 mod3, hence exceeds 960000.
The three roots cannot lie in the closure of the mandatory charges: all roots
have no source in a successor, and none equals one of the starting primes. Each supplies a
different s = 2 mod 3 through q+1. Each such s is 47, 53, 71, or the unique
optional charged residual prime. The other slots are already supplied, and the
supplier of 11 is 43. A selected s stays in the graph with no incoming edge
after deleting q. This program evaluates exact relaxed abundance intervals for
all those possibilities. It does not solve the full exponent bound.

The second search tests 7 together with a prime exceeding 400. It removes two
large seeds, pins 43 as a seed, and checks the special slots 71 and 191 by
the multiplicative order of 4. With the existing project sieve through 400,
the two searches give a computational route to a single prime base.

The finite-search layers in this file are Python experiments, not Lean proofs.
The source-erasure interpretation, the upper-envelope implementation and the
connection to the final numerical exclusion require an independent formal audit.
Requires Python 3 and SymPy. Run directly with python3.
"""
from functools import lru_cache
from math import prod
from fractions import Fraction as F
from itertools import combinations
from sympy import primerange
from sympy import sieve, factorint
import sys

CORE=frozenset({5,7,13,17,19,103,617,398581})
ONE=F(1)
def B(p):return F(p+1,p-1)
@lru_cache(None)
def fa(p):return factorint(p+1)
def close(primes, excluded):
    nodes=set(primes); todo=list(nodes); supplied=set(); cost=0
    while todo:
        x=todo.pop(); ff=fa(x)
        if x in CORE|{2,3}|excluded: return None
        cost+=ff.get(3,0)
        for q,e in ff.items():
            if q<=3: continue
            if e>1 or q in supplied: return None
            supplied.add(q)
            if q not in nodes:
                nodes.add(q);todo.append(q)
    return nodes,supplied,cost
class Bounds:
    def __init__(self,T=30000):
        self.T=T
        self.cl={}
        for p in sieve.primerange(5,T+1):
            v=close([p],set())
            if v and v[2]<=9:self.cl[p]=v

    def get(self, included,excluded, min_a=14, seed_cost=0, seed_supplied=()):
        T=self.T;excluded=set(excluded)
        data=close(included,excluded)
        if not data or data[2]>9: return 0,0
        nodes,used,cost=data
        cap=9-cost-seed_cost
        if cap<0 or set(seed_supplied)&used: return 0,0
        if not set(seed_supplied)<=nodes: raise ValueError("Seed primes must be included")
        used=used|set(seed_supplied)
        prefix=F(2**15,3**9)*prod((F(p+1,p) for p in nodes),start=ONE)
        if prefix>=2:return prefix,prefix*(1+F(1,2**min_a))
        possible={}
        for p,(required,suppliers,spent) in self.cl.items():
            if p in nodes or excluded&required:continue
            joint=close(nodes|{p},excluded)
            if joint is None or joint[1]&set(seed_supplied): continue
            # The precomputed closure costs include overlapping descendants; subtract
            # the ones already charged in nodes before comparing with remaining cap.
            if spent-sum(fa(q).get(3,0) for q in required&nodes)>cap:continue
            possible[p]=fa(p).get(3,0)
        W={}
        def parent_options(c):
            first=2*c*(1+(T+1)//(2*c))-1
            vals=[B(first)]*(cap+1)
            for p in range(2*c-1,T+1,2*c):
                if p in W:
                    vals=[max(u,v) for u,v in zip(vals,W[p])]
            return vals
        for p in sorted(possible,reverse=True):
            j=possible[p]
            # Within the residual set assign ONE child to each nonterminal;
            # at least one edge to a missing member of nodes truncates a chain.
            opts=parent_options(p)
            W[p]=[F(0)]*j+[F(p+1,p)*x for x in opts[:cap-j+1]]
        rows=[]
        for p,j in possible.items():
            if set(fa(p))<={2,3}:rows.append(W[p])
        for c in nodes-used:
            rows.append(parent_options(c))
        tab=[ONE]*(cap+1)
        for row in rows:
            old=tab
            tab=[max(old[b],max(old[b-j]*row[j] for j in range(b+1))) for b in range(cap+1)]
        for j in range(1,cap+1):
            tab[j]=max(tab[j],tab[j-1]*B(T+1))
        # Prime Mersenne leaves with p>T have p=2^i-1, i≥bit_length(T+1).
        K=(T+1).bit_length()
        tail=1/(1-F(1,2**(K-2)))
        return prefix,prefix*(1+F(1,2**min_a))*tab[-1]*tail

def audit():
    base = {11, 43, 47, 53, 71}
    missing = {23, 31}
    tail = Bounds(30000)
    optional = []
    for p in primerange(5, 220200):
        if p % 3 != 2 or p in base:
            continue
        closed = close(base | {p}, missing)
        if closed and closed[2] == 8:
            optional.append(p)
    for q in primerange(5, 7801):
        if q % 24 != 19:
            continue
        for t in factorint((q-1)//2):
            if t > 400 and t % 3 == 1 and pow(2, int(t), q) == q-1:
                raise ValueError(f"Small singleton witness found: {t}, {q}")
    restore = F(7801, 7800)**2 * F(960001, 960000)
    unresolved = []
    nodes_tested = 0
    for r in [0] + optional:
        start = base | ({r} if r else set())
        blocked = missing | {q for q in tail.cl if q % 3 == 2 and q not in start}
        slots = {47, 53, 71} | ({r} if r else set())
        for suppliers in combinations(sorted(slots), 3):
            pending = [(start, set(), 0)]
            while pending:
                inc, ex, index = pending.pop()
                nodes_tested += 1
                lower, upper = tail.get(inc, blocked | ex, min_a=128,
                    seed_cost=1 if r else 2, seed_supplied=suppliers)
                if lower >= 2 or upper*restore < 2:
                    continue
                forced = close(inc, blocked | ex)[0]
                candidates = [q for q in sorted(tail.cl) if q % 3 == 1 and q not in base and q <= 1000]
                while index < len(candidates) and candidates[index] in forced:
                    index += 1
                if index == len(candidates):
                    unresolved.append((r, suppliers, sorted(inc), sorted(ex)))
                    break
                p = candidates[index]
                pending.extend([(forced | {p}, ex, index+1), (inc, ex | {p}, index+1)])
    print(f"Optional non-core primes: {len(optional)}. Nodes tested: {nodes_tested}.")
    print("Unresolved:", unresolved)
    return unresolved


def audit_seven():
    from sympy import n_order, isprime
    base = {11, 43, 47, 53, 71}
    missing = {23, 31}
    bounds = Bounds(120000)
    options = []
    for r in primerange(5,220200):
        if r % 3 != 2 or r in base:
            continue
        support = close(base | {r},missing)
        if support and support[2] == 8:
            options.append(r)
    for q in primerange(5,100001):
        if q%24 != 19 or all((q+1)%s for s in (71,191)):
            continue
        order = int(n_order(4,q))
        if (order>400 and order%3==1 and isprime(order)) or (
            order%7==0 and order//7>400 and order//7%3==1 and isprime(order//7)):
            raise ValueError(f"Small witness in 71/191 slots: {q}, {order}")
    unresolved = []
    steps = 0
    branch = [p for p in sorted(bounds.cl) if p%3==1 and p not in base and p<=15000]
    for r in [0]+options:
        start = base | ({r} if r else set())
        blocked = missing | {q for q in bounds.cl if q%3==2 and q not in start}
        for ss in combinations(sorted({47,53,71}|({r} if r else set())),2):
            # 7|a makes 43 divide the original seed, independently of deletion.
            roots = set(ss)|{43}
            restore = F(100001,100000)**2 if set(ss)=={71,191} else F(7801,7800)*F(16801,16800)
            pending = [(start,set(),0)]
            while pending:
                inc,ex,i = pending.pop()
                steps += 1
                lo,hi = bounds.get(inc,blocked|ex,min_a=128,seed_cost=1 if r else 2,seed_supplied=roots)
                if lo>=2 or hi*restore<2:
                    continue
                forced = close(inc,blocked|ex)[0]
                while i<len(branch) and (branch[i] in forced or close(forced|{branch[i]},blocked|ex) is None):
                    i+=1
                if i==len(branch):
                    unresolved.append((r,ss,sorted(inc),sorted(ex)))
                    break
                q=branch[i]
                pending.extend([(forced|{q},ex,i+1),(inc,ex|{q},i+1)])
    print(f'Seven with large base: {steps} nodes; unresolved classes: {len(unresolved)}',flush=True)
    return unresolved

if __name__ == '__main__':
    raise SystemExit(bool(audit() or audit_seven()))
