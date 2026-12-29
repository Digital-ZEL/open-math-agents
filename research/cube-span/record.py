from prism import *
from itertools import product
if not __debug__:raise ValueError
check()
k=8580495
q=k*k
widths=[1]
for p,e in small_factors(k)[0].items():
    widths=[w*p**i for w in widths for i in range(2*e+1)]
vs=sorted((g*h+1)//2 for g in widths for h in reduced(q//g))
assert len(vs)==len(set(vs))==count(k)[0]==115410
for i,t in enumerate(vs,1):
    assert build(q,t)
    if i%10000==0:print(i,flush=True)
print('PASS',k,len(vs),vs[0],vs[-1])
