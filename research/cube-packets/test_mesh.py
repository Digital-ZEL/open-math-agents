"""Verify the finite gap bounds by sorting, then reproduce boundary examples."""
from mesh import *
from packets import build
import json
from pathlib import Path
if not __debug__:raise ValueError('enable assertions')
table=json.loads(Path(__file__).with_name('nets.json').read_text())
for row in table:
    j,T=row['exponent'],row['through']
    check=bound(j,T)
    assert check==row,(j,check)
    k=row['side']//2
    B=5**j
    assert (5*T+11)*B<=12*k*k+T and (5*T+11)*B>12*(k-1)**2+T
    b,c=row['widest']
    assert (5*T+11)*c<=(5*T+148)*b
    assert (5*T+16)*c>(5*T+153)*b
    p,e=select(j,k,T)
    parts=build(k*k,T,e)
    print(j,T,k,len(parts),flush=True)
for k in (10**40,10**80):
    for t in [54,55,56,57,321,1424]:
        p,e=select(20,k,t)
        assert build(k*k,t,e)
try:build(20,100000,[1,0,0,0,0])
except ValueError:pass
else:raise AssertionError
print('PASS mesh cutoffs and reconstructed examples')
