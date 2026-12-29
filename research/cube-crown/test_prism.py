from prism import *
from trees import flat,leaf
from copy import deepcopy
import sys
if not __debug__:raise ValueError('enable assertions')
check()
assert build(9,23) and build(9,23)[0][-1]==1
assert build(676,1977) and build(676,1978) and build(676,1976) and build(676,1974) is None
for q,t in [(1,3),(6,3),(9,28),(0,1)]:
    try:build(q,t)
    except ValueError:pass
    else:raise AssertionError
for r in range(120,6000):
    assert len(reduced(r))==generic(r%2,r)
for k in range(3,50001):
    assert count(k)[0]==count(k,107)[0] or not count(k,107)[1]
    assert 0<count(k,107)[0]<=count(k)[0]
for k in [107*107,107*109,109**3,2*109**2,10007*10009,10007**2]:
    assert count(k,107)[0]<=count(k)[0]
cases=hits=0
for q in range(2,int(sys.argv[1])+1):
    vs=starts(q)
    mask=sum(1<<t for t in vs)
    assert len(vs)==mask.bit_count()
    for known in (leaf(q),flat(q)):
        assert mask==(known>>(q//2+1))<<(q//2+1),q
    if q<=160:
        for t in range(q//2+1,3*q+1):
            assert bool(build(q,t))==bool((mask>>t)&1)
    hits+=len(vs)
    cases+=3*q-q//2
    k=__import__('math').isqrt(q)
    if k*k==q and k>=3:assert count(k)==(len(vs),True)
    if q%1000==0:print(q,cases,hits,flush=True)
print('PASS',q,cases,hits)
