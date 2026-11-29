"""Check the exact dyadic and exceptional-seed tail margins in four high-even cells."""
from fractions import Fraction as Q
from math import prod
from json import dumps
q0=260000000000000
cases=[([11,23],19),([11,31],15),([11,23,31],45),([11,23,31,47],929)]
results=[]
for primes,d in cases:
    base=Q(2**15,3**9)*prod(Q(p+1,p) for p in primes)
    dyadic=1+Q(1,2**20)
    seed=1+Q(1,q0)
    tail=Q(2)/(base*dyadic*seed)
    threshold=1+Q(1,d)
    assert tail>threshold
    results.append(dict(fixed=primes,denominator=d,mass=str(base),
                        dyadic_upper=str(dyadic),seed_upper=str(seed),
                        post_seed_tail_lower=str(tail),excess=str(tail-threshold)))
print(dumps(results,indent=2))
