"""Exact summatory check via a convolution with the three-divisor function."""
from functools import lru_cache
from math import isqrt,pi
from fractions import Fraction
from counts import small_factors,count_top

def constant():
    # The leading coefficient equals this rational times 1/pi².
    a=Fraction(3,2)
    for h in range(1,100,2):
        v=Fraction(1)
        for p in small_factors(h)[0]:
            v*=Fraction(p-1,p+1)
        a+=v
    return a+Fraction(51,52)+Fraction(50,51)+Fraction(53,54)+Fraction(1,4)

@lru_cache(None)
def pairs(n):
    r=isqrt(n)
    return 2*sum(n//i for i in range(1,r+1))-r*r

@lru_cache(None)
def triples(n):
    a=0
    while (a+1)**3<=n:a+=1
    return 3*(sum(pairs(n//i) for i in range(1,a+1))-
            sum(n//(i*j) for i in range(1,a+1) for j in range(1,a+1)))+a**3

@lru_cache(None)
def squarefree(n):
    # Nonzero Möbius values up to sqrt(n).
    vals=[1]*(isqrt(n)+1)
    for p in range(2,len(vals)):
        if vals[p]!=1 or any(p%d==0 for d in range(2,isqrt(p)+1)):continue
        for i in range(p,len(vals),p):vals[i]*=-1
        for i in range(p*p,len(vals),p*p):vals[i]=0
    return [(i*i,vals[i]) for i in range(1,len(vals)) if vals[i]]

def restricted(n,h):
    """Sum of the number of divisors of k² coprime to 2h over 1 <= k <= n."""
    from math import gcd
    terms={1:1}
    for p in small_factors(2*h)[0]:
        terms={d*p**i:a*b for d,a in terms.items() for i,b in enumerate([1,-2,1]) if d*p**i<=n}
    total=0
    for t,mu in squarefree(n):
        if gcd(t,2*h)!=1:continue
        total+=mu*sum(c*triples(n//(d*t)) for d,c in terms.items() if d*t<=n)
    return total

def short(n,r):
    """Count k through n with r dividing k² and k²/r odd."""
    f=small_factors(r)[0]
    if f.get(2,0)%2:return 0
    b=1
    for p,e in f.items():b*=p**((e+1)//2)
    return (n//b+1)//2

def summatory(n):
    from math import gcd
    if type(n)!=int or n<3:raise ValueError('upper half-side at least 3 required')
    total=sum(restricted(n,h) for h in range(1,100,2))
    total+=2*restricted(n,1)-restricted(n//2,1)
    for r in range(1,104):
        c=sum(1 for h in range(1,100,2) if h>=r and gcd(r,h)==1)
        c+=sum(1 for j in (1,2,4) if (r-j)%2 and r-j<=99)
        total-=c*short(n,r)
    # k=1 gives zero. k=2 gives the two odd residues 1,3 below 4.
    total+=restricted(n,103)-sum(short(n,r) for r in (*range(1,103),104,105,107))
    total+=restricted(n,101)-sum(short(n,r) for r in (*range(1,101),102,103,105))
    total+=restricted(n,107)-sum(short(n,r) for r in (*range(1,107),108,109,111))
    total+=restricted(n,105)-sum(short(n,r) for r in (*range(1,106),106,107,109) if gcd(r,105)==1)
    return total-2

if __name__=='__main__':
    import sys
    n=int(sys.argv[1])
    print('coefficient',constant(),'/ pi^2 =',float(constant())/pi**2)
    print('total',summatory(n))
