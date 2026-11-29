from collections import Counter
from math import prod
def factors(n):
    factor=2;ret=Counter()
    while factor*factor<=n:
        while n%factor==0:
            n//=factor;ret[factor]+=1
        factor+=1
    if n>1:ret[n]+=1
    return ret
parent=3**8*11*31
child=3**6*11*31*23*47
assert parent==2237301 and factors(24*48)=={2:7,3:2}
assert parent*23*47==child*3**2 and sum(factors(child).values())==10
print('Incoming fixed coefficient:',parent,factors(parent))
print('Stripped coefficient:',child,dict(sorted(factors(child).items())),'Ω=10')
print('Exact coefficient identity verified: parent·23·47 = 3²·child, (23+1)(47+1)=2^7·3².')
