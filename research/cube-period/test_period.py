from period import *
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'cube-catalog'))
from supplement import ALL
from inverse import endpoint_path,verify_endpoint
if not __debug__:raise ValueError('enable assertions')
assert sum(len(s['templates']) for s in ALL)==126
idx={}
for i,s in enumerate(ALL):
    assert s['slope']<=6 and s['hi']<=9
    if s['slope']==6:
        assert s['parity'] is None and s['q']<=22
        for b in range(s['lo'],s['hi']+1):idx[-b]=(i,b-s['lo'])
assert sorted(idx)==list(B)
assert moduli(42)==[5,17] and moduli(44)==[89]
assert density(42)==Fraction(21,85) and density(44)==Fraction(1,89)
assert sum(k%89==0 and (k%5==0 or k%17==0) for k in range(1,7566))==21
assert moduli(62)==[5] and root_divisor(125)==25
checks=hits=0
for d in range(501):
    p=2*d+1
    assert density(d)==Fraction(sum(bool(result(k*k,d)) for k in range(22*p,23*p)),p)
    for q in [22*p,22*p+1,22*p+3,37*p,103*p-1,10**22+d]:
        t=3*q-d
        got=result(q,d)
        assert bool(got)==bool(result(q+p,d))==bool(endpoint_path(ALL,q,t)),(q,d)
        if got:
            r,b,w=got
            i,j=idx[b]
            verify_endpoint(ALL,q,t,[(r,i,j,w)])
            hits+=1
        checks+=1
for k in range(45,500):
    for d in [42,44]:
        actual=bool(endpoint_path(ALL,k*k,3*k*k-d))
        assert actual==bool(result(k*k,d))==any(k%m==0 for m in moduli(d))
        checks+=1
for k in [445,1513,7565]:
    for d in range(46):
        assert endpoint_path(ALL,k*k,3*k*k-d)
        checks+=1
for pair in [(1957,44),(1,0),(1958,-1),(True,0)]:
    try:result(*pair)
    except ValueError:pass
    else:raise AssertionError(pair)
assert result(100**2,44) is None
assert result(445**2,44)==(2225,0,89)
print(checks,'endpoint comparisons,',hits,'direct seed verifies, 501 densities and four exclusions passed')
