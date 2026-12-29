from windows import *
from sharp import edges
from math import gcd,isqrt
if not __debug__:raise ValueError
assert gap_range(10**12)==(387096774166,387096774222)
assert gap_range(10**18)==(387096774165480669,387096774221615721)
for p in (5,114930989,574647053):
    assert all(p%i for i in range(2,isqrt(p)+1))
assert 5*114930989==574654945
for (a,b,r,y),w in zip(ENDS,edges()):
    assert gcd(a,b)==1 and (2*b,(a*b+1)//2)==(w['side'],w['start'])
    for m in [1,3,5,43,10**50+1]:
        k=b*m
        t=(a*b*m*m+1)//2
        info=gap_info(k,t)
        assert info['member']
        if m==1:assert info['pieces']==w['pieces']
        inward=1 if a==444888041 else -1
        assert not gap_info(k,t+inward)['member']
        assert gap_info(k,t-inward) is None
for k in [*range(3,1000),100000,1000000,10**9,10**18]:
    q=k*k
    l,h=gap_range(q)
    for t in (l-1,l,h,h+1):
        x=2*t-1
        z=24*q+x
        assert (l<=t<=h)==(444888041*z<14236417313*x and 14236612831*x<444894151*z)
for d in range(1,9):
    q=1095**(d*2**d)
    assert ceiling(q)[0]==d and ceiling(q-1)[0]==d-1
    w=q
    n=1
    for i in range(1,d+1):
        l=isqrt(w)
        assert l*l==w
        n+=135*(l-1)*n+7**i*((10*q+l-1)//l)
        w=l
        assert n*w<=219**i*q
    assert 19*n*5**d+3*q<=22*q
print('PASS endpoint families, strict neighbors, interval counts, recurrence thresholds')
