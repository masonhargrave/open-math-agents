"""Exact local counterexample; no claim this support solves a global balance."""
from fractions import Fraction
from collections import Counter
from math import isqrt
def factors(n):
    counts=Counter()
    for j in range(2,isqrt(n)+1):
        while n%j==0:
            counts[j]+=1;n//=j
    if n>1:counts[n]+=1
    return counts
p=3
children=[5,11,17,23,29,41]
assert all(factors(q)=={q:1} and (q+1)%(2*p)==0 for q in children)
assert len({(q+1)//(2*p) for q in children})==len(children)
v=Counter()
for q in children:v.update(factors(q+1))
m=sum((Fraction(1,q-1) for q in children),Fraction(0))
assert m==Fraction(639,1232)>Fraction(1,p-1)
assert {q:e for q,e in v.items() if q!=2}=={3:7,5:1,7:1}
print('children',children,'odd allocation',{q:e for q,e in sorted(v.items()) if q!=2})
print('child reciprocal mass',m,'root reciprocal mass',Fraction(1,p-1))
