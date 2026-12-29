from paired import pair_test
from rays import classify,half_sides
from area import share
from trees import flat,TABLE
from inverse import verify_endpoint,endpoint_path
from fractions import Fraction as F
from math import gcd
from pathlib import Path
import json
if not __debug__:raise ValueError
assert share(1024)>F(861,1000)
for p in [F(3,8),F(3,10),F(15,32),F(1,2),F(25,34)]:
    a,b=p.numerator,p.denominator
    assert list(classify(a,b))==[1]
    assert half_sides(b,{1})==[]
data=json.loads(Path(__file__).with_name('37.json').read_text())
hits=classify(37,41)
assert list(hits)==data['odd_multipliers']
for s,parts in hits.items():
    assert json.loads(json.dumps(parts))==data['pieces'][str(s)]
    verify_endpoint(TABLE,41*s,(37*s+1)//2,parts)
    for factor in (1,3,41*s,41*s*(10**40+1)**2):
        assert pair_test(41*s*factor,(37*s*factor+1)//2)['member']
for s in range(1,501,2):
    t=(37*s+1)//2
    ok=any(s%m==0 for m in hits)
    assert bool(endpoint_path(TABLE,41*s,t))==ok==pair_test(41*s,t)['member']
print('PASS all 54 witnesses and first 250 odd multipliers',flush=True)
n=found=unknown=0
for q in range(2,201):
    for t in range(1,q//2+1):
        if 125*(2*t-1)<=24*q+2*t-1:continue
        yes=bool(flat(q)>>t&1)
        for L in [4,101]:
            result=pair_test(q,t,L)
            if result is None:
                assert L==4
                unknown+=1
            else:assert result['member']==yes,(q,t,L)
        n+=1
        found+=yes
print('PASS',n,'exhaustive comparisons',found,'hits',unknown,'small-cutoff unknowns',flush=True)
for a,b in [(19,23),(37,41),(43,47),(49,53),(103,107),(97,101),(11,13)]:
    h=classify(a,b)
    for s in range(1,60,2):
        assert bool(endpoint_path(TABLE,b*s,(a*s+1)//2))==any(s%d==0 for d in h)
print('PASS seven rational classes')
