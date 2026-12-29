from counts import *
from near import certificate
from trees import flat
from inverse import endpoint_path
from fractions import Fraction
if not __debug__:raise ValueError('assertions required')
tests=hits=0
for k in range(3,121):
    q=k*k
    a=offsets(k)
    row=flat(q)
    b=[d for d in range(q//2) if (row>>(3*q-d))&1]
    assert a==b and count_top(k)==(len(a),True),(k,len(a),len(b))
    assert a==sorted(set(a))
    tests+=q//2
    hits+=len(a)
print('bitset comparisons',tests,'hits',hits,flush=True)
for k in [3,4,6,11,12,26,100,10403,107*109,127**2,2**10,2**30*3**5,3*5*7*11*13*17*19]:
    a=offsets(k)
    assert count_top(k)==(len(a),True)
    assert count_top(k,103)[0]<=len(a)
    for d in a[:20]+a[-20:]:
        assert certificate(k*k,d)
    if k<=200:
        for d in a:assert endpoint_path(__import__('trees').TABLE,k*k,3*k*k-d)
assert count_top(107*109,103)==(104,False)
assert count_top(107*109)==(416,True)
for k in range(3,20001):
    v,flag=count_top(k,103)
    u,_=count_top(k)
    assert v<=u and (not flag or v==u)
for k in [0,1,2,3.0,True]:
    try:count_top(k)
    except ValueError:continue
    raise AssertionError
print('PASS counts and bounded trials through 20000')
from math import prod
for k in range(3,20001):
    f,_=small_factors(k)
    v=f.pop(2,0)
    tau=prod(2*e+1 for e in f.values())
    slots=tau-k%2
    n=count_top(k)[0]
    assert slots<=n<=(51+k%2)*slots
    sharp=(all(p>103 for p in f) if k%2 else v>=4 and all(p>99 for p in f))
    assert (n==(51+k%2)*slots)==sharp
print('PASS both sharpness criteria through 20000')
