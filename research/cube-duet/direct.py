"""Independent verification for 37/41 by solving for the second seed length."""
from fractions import Fraction as F
from math import gcd,isqrt
from trees import TABLE
from seeds import certify
from pathlib import Path
import json
if not __debug__:raise ValueError
certify()
p=F(37,1021)
assert F(1,125)<p<F(1,25)
assert F(5*512+107,29*512+107)/5<p<F(6*512-107,30*512-107)**2
bands=set()
for b in TABLE:
    for e in (0,1):
        if b['parity'] not in (None,e):continue
        c=b['slope']
        for u in range(b['lo'],b['hi']+1):
            j=2*u-1+c*e%2
            assert abs(j)<=107 and 0<=c<=6 and (c<6 or j<0)
            bands.add((c,j,e,b['q']))
# A single undilated seed at length 41s would require 37s=c*41s+j.
# Dilation preserves the ratio. Check all positive integer multiples.
for c,j,e,m in bands:
    s,rem=divmod(j,37-41*c)
    assert rem or s<1 or 41*s<m or s%2!=e
short=set()
for c,j,e,m in bands:
    for r in range(m+(m-e)%2,512,2):
        h=c*r+j
        if h*1021>5*37*(h+24*r):short.add((r,h))
def record(r,h,n,y):
    w=gcd(y,h+24*r)
    length=r*(y//w)+n*((h+24*r)//w)
    s,rem=divmod(length,41)
    assert not rem and s%2 and h*(y//w)==37*s
    found.add(s)
found=set()
for r,h in short:
    u=37*(h+24*r)
    v=1021*h-u
    for c,j,e,m in bands:
        coef=24*u-c*v
        if not coef:
            assert j
            continue
        n,rem=divmod(j*v,coef)
        if rem or n<m or n%2!=e:continue
        y=c*n+j
        assert y>0 and 1021*h*y==37*(h+24*r)*(y+24*n)
        record(r,h,n,y)
        record(n,y,r,h)
minimal=sorted(s for s in found if not any(t<s and s%t==0 for t in found))
data=json.loads(Path(__file__).with_name('37.json').read_text())
assert minimal==data['odd_multipliers']
assert [41*s for s in minimal]==data['half_side_moduli']
for s in minimal:
    assert gcd(s,41)==1 and all(s%(d*d) for d in range(2,isqrt(s)+1))
print('PASS',len(short),'short seeds,',len(found),'multipliers,',len(minimal),'minimal, largest',max(minimal))
