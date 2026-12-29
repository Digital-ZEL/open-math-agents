"""Count all offsets 2d+1<k² supplied by the 136-template family."""
from math import gcd
from functools import lru_cache

def small_factors(k,limit=None):
    """Return trial factors, leaving a possible composite remainder as one block."""
    factors={}
    p=2
    while p*p<=k and (limit is None or p<=limit):
        while k%p==0:
            factors[p]=factors.get(p,0)+1
            k//=p
        p=3 if p==2 else p+2
    exact=(p*p>k)
    if k>1:factors[k]=1
    return factors,exact

@lru_cache(maxsize=4096)
def count_top(k,limit=None):
    """Return (certified count, exact flag). A false flag indicates a lower bound."""
    if type(k)!=int or k<3 or (limit is not None and (type(limit)!=int or limit<107)):
        raise ValueError('half-side from 3 and trial limit from 107 required')
    factors,exact=small_factors(k,limit)
    factors.pop(2,None)
    tau=1
    for e in factors.values():tau*=2*e+1
    # Residual h <= 99. Count odd divisors g with gcd(h,k²/g)=1.
    total=0
    for h in range(1,100,2):
        term=tau
        for p,e in factors.items():
            if h%p==0:term//=2*e+1
        total+=term
    # Residual h > 99. Even remaining length r gives r-1.
    # Odd r gives r-2 and r-4. Remove unavailable short lengths below.
    total+=(1+k%2)*tau
    q=k*k
    for r in range(1,104):
        if q%r or q//r%2==0:continue
        total-=sum(gcd(h,r)==1 for h in range(r|1,100,2))
        if r%2:total-=int(r<=101)+int(r<=103)
        else:total-=int(r<=100)
    extra=tau//(2*factors.get(103,0)+1)
    for r in (*range(1,103),104,105,107):
        if q%r==0 and q//r%2:extra-=1
    total+=extra
    extra=tau//(2*factors.get(101,0)+1)
    for r in (*range(1,101),102,103,105):
        if q%r==0 and q//r%2:extra-=1
    total+=extra
    extra=tau//(2*factors.get(107,0)+1)
    for r in (*range(1,107),108,109,111):
        if q%r==0 and q//r%2:extra-=1
    total+=extra
    extra=tau//(2*factors.get(3,0)+1)//(2*factors.get(5,0)+1)//(2*factors.get(7,0)+1)
    for r in (*range(1,106),106,107,109):
        if gcd(r,105)==1 and q%r==0 and q//r%2:extra-=1
    total+=extra
    return total,exact

def offsets(k):
    """Generate the sorted offsets from the divisor partition."""
    if type(k)!=int or k<3:raise ValueError('expected a half-side from 3')
    factors,_=small_factors(k)
    widths=[1]
    for p,e in factors.items():
        if p!=2:
            widths=[g*p**i for g in widths for i in range(2*e+1)]
    result=[]
    for g in widths:
        r=k*k//g
        hs=[h for h in range(1,min(100,r),2) if gcd(r,h)==1]
        hs.extend(r-j for j in (1,2,4) if r-j>99 and (r-j)%2)
        if r>103 and r%103 and r not in (104,105,107):hs.append(103)
        if r>101 and r%101 and r not in (102,103,105):hs.append(101)
        if r>107 and r%107 and r not in (108,109,111):hs.append(107)
        if r>105 and gcd(r,105)==1 and r not in (106,107,109):hs.append(105)
        result.extend((h*g-1)//2 for h in hs)
    return sorted(result)

if __name__=='__main__':
    import sys,json
    k=int(sys.argv[1])
    count,exact=count_top(k)
    print(json.dumps(dict(side=2*k,positive_top_starts=count,including_reflections=2*count,
                          minimum=6*k*k,exact_for_family=exact)))
