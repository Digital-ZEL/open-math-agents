"""Sufficient obstruction to a block of q-k consecutive affine cycles at T=3(q-k)."""
from math import gcd,prod
from collections import Counter

def obstruction(q,k):
    m=q-k
    if k<1 or m<=24*k-3:return None
    cap=(12*q-1)//(m-1)
    periods={gcd(m,s) for s in range(1,cap+1)}
    factors=sorted(g for g in periods if not any(h>g and h%g==0 for h in periods))
    width=1+sum(g-1 for g in factors)
    if width>m-12*k:return None
    return m,cap,factors,width

def replay(q,k):
    m,cap,factors,width=obstruction(q,k)
    # Build integer weights by counting all choices of one shift per factor.
    weights=Counter({0:1})
    for h in factors:
        new=Counter()
        for x,n in weights.items():
            for j in range(h):new[x+j]+=n
        weights=new
    assert set(weights)==set(range(width)) and min(weights.values())>0
    total=prod(factors)
    for s in range(1,cap+1):
        g=gcd(m,s)
        counts=Counter()
        for x,n in weights.items():counts[x%g]+=n
        assert all(counts[j]*g==total for j in range(g))
        counts=Counter(i*s%m for i in range(m))
        assert counts==Counter({j:g for j in range(0,m,g)})
    assert sum(weights.values())==total
    return width

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    assert obstruction(676,18)==(658,12,[2,7],8)
    assert replay(676,18)==8
    assert [x%658 for x in range(12*658,8112)]==list(range(216))
    assert 3*658==1974
    # Check the first 64 lengths from the proven threshold.
    gaps=[]
    for m in range(430,494):
        if not obstruction(m+18,18):gaps.append(m)
        else:replay(m+18,18)
    assert gaps==[]
    assert replay(484,18)==2
    assert obstruction(256,18) is None
    assert 23+215==256-18 and 214+215==429
    assert obstruction(447,18) is None
    assert obstruction(258,18) is None and obstruction(225,18) is None
    # Missing the tail condition can invalidate uniformity.
    # With m=6, a step-2 row and two step-1 rows have counts 4,2,4,2,4,2.
    # They fit capacity 4 on the prefix of length five and 3 on the tail.
    sample=Counter(s*i%6 for s in (2,1,1) for i in range(6))
    assert [sample[i] for i in range(6)]==[4,2,4,2,4,2]
    print('PASS: side 52 and all tested lengths, exceptions',gaps)
