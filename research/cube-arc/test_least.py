from least import *
from near import certificate
if not __debug__:raise ValueError('enable assertions')
assert all((2*b+1)//i//2 in B for b in B for i in range(1,2*b+2,2) if (2*b+1)%i==0)
count=extras=0
for d in range(1001):
    p=profile(d)
    m=2*d+1
    a=p['moduli']
    L=p['least_period']
    # Full word over a known period, computed independently from the gcd.
    word=bytes(m//gcd(m,k*k)//2 in B for k in range(m))
    assert (word+word).find(word,1)==L
    assert Fraction(sum(word),m)==Fraction(p['density'])
    assert all(bool(v)==any(k%i==0 for i in a) for k,v in enumerate(word))
    seen=[]
    for k in range(isqrt(m)+1,isqrt(5*m)+2):
        v=bool(certificate(k*k,d))
        assert v==(bool(word[k%m]) or k in p['extra_half_sides'])
        if v and not word[k%m]:seen.append(k)
        count+=1
    assert seen==p['extra_half_sides']
    extras+=len(seen)
    assert p['periodic_from']==max(seen,default=isqrt(m))+1
print('1001 least periods and densities,',count,'certificates,',extras,'extra half-sides')
