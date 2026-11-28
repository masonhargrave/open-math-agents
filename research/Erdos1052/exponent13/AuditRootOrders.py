"""Independent finite checks. No factorization, order, or primality library."""
from math import isqrt
def prime(n):
    return n>=2 and all(n%k for k in range(2,isqrt(n)+1))
def bad(q,d):
    # A primitive d-index root must have 2d | q-1. The strict seed sign is checked directly.
    return (q-1)%(2*d)==0 and pow(2,d,q)==q-1
def audit(limit, slots):
    nq=nt=0
    for q in range(19,limit+1,24):
        if not prime(q) or slots and all((q+1)%s for s in slots):continue
        nq+=1
        for t in range(403,(q-1)//6+1,6):
            if not prime(t):continue
            nt+=1
            assert not bad(q,t),(q,t)
            if slots: assert not bad(q,7*t),(q,7*t)
    print('Upper limit',limit,'slots',slots,'prime roots tested',nq,'root/index pairs',nt)
audit(7800,())
audit(100000,(71,191))
