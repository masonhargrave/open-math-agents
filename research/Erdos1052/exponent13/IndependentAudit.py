"""Second implementation of the finite abundance bounds, using an integer
upper envelope with directed rounding, a prime-factor sieve, direct traversal
of graph roots, and an exhaustive search independent of the published split
over the bounded optional prime. Imports no previous certificate code."""
from fractions import Fraction as F
from functools import cache
from itertools import combinations
from math import isqrt
from sys import argv

UNIT=10**13
CORE={5,7,13,17,19,103,617,398581}
KNOWN={11,43,47,53,71}
MISSING={23,31}
def up(x,y):
    return (x+y-1)//y
def mul(x,y):
    return up(x*y,UNIT)
def chain(p):
    return up(UNIT*(p+1),p-1)
def table(limit):
    factor=list(range(limit+1))
    for k in range(2,isqrt(limit)+1):
        if factor[k]!=k: continue
        for i in range(k*k,limit+1,k):
            if factor[i]==i: factor[i]=k
    return factor
class Audit:
    def __init__(self,t):
        self.t=t
        self.sp=sp=table(t+1)
        self.byprime={}
        self.support={}
        self.bad=set()
        for p in range(5,t+1):
            if sp[p]!=p:continue
            z=p+1
            c=0; edges=[]
            while z>1:
                s=sp[z]
                z//=s
                if s==3:c+=1
                elif s>3:edges.append(s)
            self.byprime[p]=c,tuple(edges)
            if p in CORE or set(edges)&(self.bad|CORE) or len(set(edges))!=len(edges):
                self.bad.add(p); continue
            desc={p}; incoming=set(edges)
            for s in edges:
                sub, occupied=self.support[s]
                if incoming&occupied:
                    self.bad.add(p); break
                desc.update(sub); incoming.update(occupied)
            else: self.support[p]=(frozenset(desc),frozenset(incoming))
    def profile(self,I,E):
        included=set()
        for p in I:
            if p not in self.support:return None
            included.update(self.support[p][0])
        if included&E:return None
        hit=set()
        c=0
        for p in included:
            cost,edges=self.byprime[p]
            if hit.intersection(edges):return None
            hit.update(edges);c+=cost
        return frozenset(included),frozenset(hit),c
    def bound(self,I,E,pinned,capacity):
        data=self.profile(I,E)
        if not data:return F(0),0
        supp,hit,c0=data
        if hit&pinned or c0>capacity:return F(0),0
        assert pinned<=supp
        budget=capacity-c0
        fixed=F(32768,19683)
        for p in supp:fixed*=F(p+1,p)
        if fixed >=2:return fixed,0
        good=set()
        for p,(sub,used) in self.support.items():
            if p in supp or sub&E or pinned&used:continue
            # The union of two consistent forests is consistent if and only if
            # every shared child has the same supplying parent in both forests.
            if not all(k in supp or not (hit.intersection(self.byprime[k][1])) for k in sub):continue
            if sum(self.byprime[k][0] for k in sub-supp)>budget:continue
            good.add(p)
        leaves=[]
        parents={}
        for p in good:
            _,cs=self.byprime[p]
            if not cs: leaves.append(p)
            for s in cs: parents.setdefault(s,[]).append(p)
        def continuation(p,slots):
            # First possible integer strictly beyond cutoff that is -1 mod 2p.
            m=(self.t+1)//(2*p)+1
            tail=chain(2*p*m-1)
            return max([tail]+[upper(v,slots) for v in parents.get(p,[])])
        @cache
        def upper(p,slots):
            charge=self.byprime[p][0]
            if charge>slots:return 0
            return up((p+1)*continuation(p,slots-charge),p)
        ledger=[UNIT]*(budget+1)
        terminals=[lambda i,p=p:upper(p,i) for p in leaves]
        rest=[lambda i,p=p:continuation(p,i) for p in supp-hit-pinned]
        for row in terminals+rest:
            vals=[row(i) for i in range(budget+1)]
            ledger=[max([ledger[i]]+[mul(ledger[i-j],v) for j,v in enumerate(vals[:i+1])]) for i in range(budget+1)]
        # Beyond-cutoff charged chain endpoints use at least one slot. For the
        # others the endpoint is 2^k-1. Bound their product using 1-sum x.
        ctail=chain(self.t+1)
        for i in range(1,budget+1):
            ledger[i]=max(ledger[i],mul(ledger[i-1],ctail))
        k=(self.t+1).bit_length()
        halo=F(1,1-F(1,2**(k-2)))
        bound=fixed*F(2**128+1,2**128)*halo*F(ledger[-1],UNIT)
        return fixed,bound
def exhaustive(kind):
    mixed=kind=='seven'
    t=120000 if mixed else 30000
    cut=15000 if mixed else 1000
    g=Audit(t)
    candidates=sorted(p for p in g.support if p<=cut)
    totals=[]
    pairs=combinations([47,53,71,0],2) if mixed else combinations([47,53,71],2)
    for pair in pairs:
        trials=0;worst=F(0);unclear=0
        pinned=(frozenset(pair)-{0})|({43} if mixed else set())
        more=(0 in pair) if mixed else (pair==(47,71))
        def scan(I,E,pins,must_find,upto):
            nonlocal trials,worst,unclear
            trials+=1
            data=g.profile(I,E)
            if not data:return
            supp=data[0]
            extras=[s for s in supp-KNOWN if s%3==2]
            if must_find and extras:
                assert len(extras)==1 or data[2]>8
                if len(extras)>1:return
                scan(I,E,pins|set(extras),False,upto);return
            if mixed:
                restore=F(100001,100000)**2 if {71,191}<=pins else F(7801,7800)*F(16801,16800)
            else: restore=F(7801,7800)**2*(F(960001,960000) if len(pins)==3 else 1)
            lo,hi=g.bound(I,E,pins,8)
            if lo>=2:return
            if hi*restore<2:
                worst=max(worst,hi*restore);return
            while upto<len(candidates):
                q=candidates[upto]
                if q in supp or not g.profile(I|{q},E):upto+=1
                else:break
            if upto==len(candidates):
                if must_find:
                    # The remaining extra is >cut. Remove it with its pinned
                    # supplier, refund its abundance, reserve its 3-adic cost.
                    lo,hi=g.bound(I,E,pins,7)
                    more_factor=F(cut+1,cut)
                    if lo>=2:return
                    if hi*restore*more_factor<2:
                        worst=max(worst,hi*restore*more_factor);return
                unclear+=1;return
            q=candidates[upto]
            scan(I|{q},E,pins,must_find,upto+1)
            scan(I,E|{q},pins,must_find,upto+1)
        scan(KNOWN,MISSING,pinned,more,0)
        print(kind,pair,'nodes',trials,'unresolved',unclear,'largest accepted upper',f'{float(worst):.12f}',flush=True)
        assert not unclear
if __name__=='__main__':
    for case in ('two', 'seven'):exhaustive(case)
