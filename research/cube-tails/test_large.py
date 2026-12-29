from large import build_tail,parameters,TABLE,LIMITS
from certify import check_seed
from copy import deepcopy
for t in [7,49,99,100,240,474,889,2046,3880,4053,4096]:
    A,K=LIMITS[t]
    for k in (K,10000,10**18):
        assert sum(r*w for r,i,j,w in build_tail(k,t))==k*k
assert parameters(2092,4053) is None
assert parameters(2093,4053)
assert parameters(5001,3*4096-1)[2]==3
assert build_tail(5001,3*4096-1)
bad=deepcopy(TABLE[-1])
bad['templates'][0][0][0][0][1]+=1
try: check_seed(bad,0)
except AssertionError: pass
else: raise AssertionError('accepted a damaged template')
print('33 lengths, dilation, cutoff exclusion and damaged template passed')
