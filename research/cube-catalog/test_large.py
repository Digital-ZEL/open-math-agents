from large import build_tail,parameters,TABLE,LIMITS
from certify import check_seed
from copy import deepcopy
import subprocess
from pathlib import Path
import sys
if not __debug__:raise ValueError('enable assertions')
tests=[7,8,49,99,100,240,474,889,2046,3880,4053,4096,4097,5514,6327,7650,7867,9645,9922,10000,10001,11014,13531,14784,15871,16936,18759,18817,19785,20000]
for t in tests:
    A,K=LIMITS[t]
    for k in (K,10000,10**18):
        assert sum(r*w for r,i,j,w in build_tail(k,t))==k*k
assert parameters(4706,19785) is None
assert parameters(4707,19785)
assert parameters(15003,3*10000-1)[2]==3
assert build_tail(15003,3*10000-1)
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
print('90 decompositions, dilation, cutoff exclusions and damaged template passed')
