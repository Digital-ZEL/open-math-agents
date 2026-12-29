from runs import *
from inverse import endpoint_path
from trees import build
from verify import reject
from pathlib import Path
import json
if not __debug__:raise ValueError('enable assertions')
assert sum(len(s['templates']) for s in TABLE)==128
B=set()
for s in TABLE:
    assert s['slope']<=6 and s['hi']<=9
    if s['slope']==6:
        assert s['q']<=22 and s['parity'] is None
        B.update(-b for b in range(s['lo'],s['hi']+1))
assert B==set(range(46))
count=hits=0
for d in range(1001):
    m=2*d+1
    for k in (22*m,22*m+1,22*m+3,37*m,103*m-1,10**14+d):
        c=certificate(k,d)
        t=3*k*k-d
        assert bool(c)==bool(endpoint_path(TABLE,k*k,t))
        if c:
            assert c['minimum']==6*k*k and c['start']==t
            hits+=1
        count+=1
for D in [0,45,46,47,48,50,100,250,500]:
    k=odd_lcm(D)
    if D==0:assert k==1;continue
    for d in range(D+1):
        assert k%(2*d+1)==0 and certificate(k,d)
for k in range(5,161):
    for d in range(46):
        assert endpoint_path(TABLE,k*k,3*k*k-d)
for n in [10,12,14,22,52,100]:
    for d in [42,44]:
        t=3*(n//2)**2-d
        a=build(n,t)
        b=build(n,1-3*n*n-t)
        assert b==[[p,-v] for p,v in a]
        a[-1][1]+=1
        reject(n,t,a)
assert certificate(100,44)
assert certificate(100,46) is None
assert certificate(100,48) is None
assert certificate(97,48)
try:certificate(44,44)
except ValueError:pass
else:raise AssertionError('accepted a short length')
print(count,'gcd comparisons,',hits,'reconstructed covers, 7176 boundary checks and 12 damaged cubes rejected')
