from large import build_tail,parameters,TABLE,LIMITS
from certify import check_seed
from copy import deepcopy
import subprocess
from pathlib import Path
import sys
if not __debug__:raise ValueError('enable assertions')
tests=[7,8,49,99,100,240,474,889,2046,3880,4053,4096,4097,5514,6327,7650,7867,9645,9922,10000,10001,11014,13531,14784,15871,16936,18759,18817,19785,20000,20001,21714,22000,23647,25000,26752,27500,30000]
tests=sorted(set(tests+[max((k,t) for t,(a,k) in LIMITS.items() if t<=b)[1]
                        for b in (100,256,512,1024,2048,4096,8192,10000,12000,15000,18000,20000,22000,25000,27500,30000)]))
for t in tests:
    A,K=LIMITS[t]
    for k in (K,10000,10**18):
        assert sum(r*w for r,i,j,w in build_tail(k,t))==k*k
    if K>3:
        from inverse import endpoint_path
        assert endpoint_path(TABLE,(K-1)**2,t) is None
assert parameters(3223,16966) is None
assert parameters(3224,16966)
assert parameters(15003,3*15000-1)[2]==3
assert build_tail(15003,3*15000-1)
bad=deepcopy(TABLE[-1])
bad['templates'][0][0][0][0][1]+=1
try: check_seed(bad,0)
except AssertionError: pass
else: raise AssertionError('accepted a damaged template')
root=Path(__file__).resolve().parent
bands=subprocess.check_output([sys.executable,str(root/'certify.py'),'--bands'],text=True)
def probe(t,a,k):
    return subprocess.run([str(root/'sparse')],text=True,capture_output=True,
                          input=bands+f'1\n{t} {a} {k}\n').returncode
a,k=LIMITS[100]
assert probe(100,a,k)==0
assert probe(100,a,k-1)!=0
assert probe(100,4,k)!=0
assert probe(8,*LIMITS[8])==0
print(3*len(tests),'decompositions, dilation, cutoff exclusions and damaged template passed')
