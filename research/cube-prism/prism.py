"""A primitive-coordinate test and exact counts for the upper range."""
from math import gcd
from functools import lru_cache
from collections import Counter
from trees import choices,TABLE
from inverse import verify_endpoint
from counts import small_factors

def shifts(p):
    return {(b['slope'],2*j-1+b['slope']*p%2)
            for b in TABLE if b['parity'] in (None,p)
            for j in range(b['lo'],b['hi']+1)}

def labels(r):
    return {2*t-1 for t,_ in choices(r)} | ({5} if r==1 else set())

def check():
    from seeds import certify
    certify()
    assert all(0<=b['slope']<=6 and 1<=b['q']<=24 for b in TABLE)
    assert any(b['slope']==5 and b['lo']<=0<=b['hi'] and b['parity']==1 and b['q']<=3 for b in TABLE)
    for p in (0,1):
        J=shifts(p)
        for c,j in J:
            assert abs(j)<=103 and (c<6 or j<0)
            for v in range(1,abs(j)+1,2):
                if j%v==0:assert (c,j//v) in J
        for r in range(2-p,120,2):
            assert all(0<h<6*r for h in labels(r))
            for c,j in J:
                for v in range(1,104,2):
                    if j%v or c*r+j//v<1:continue
                    if r*v>=24 or v*(c*r+j//v) in labels(r*v):
                        assert c*r+j//v in labels(r),(r,c,j,v)
        # j=0 persists for arbitrarily large odd widths.
        for r in range(2-p,24,2):
            for c,j in J:
                if j==0:assert c*r in labels(r)
        for c,j in J:
            for d,i in J:
                if c<d:assert j-i<(d-c)*120
    print('PASS seed cap, odd division, special label and separation')

def build(q,t):
    if type(q)!=int or type(t)!=int or q<2 or not q<2*t<=6*q:raise ValueError('require q>=2 and q<2t<=6q')
    g=gcd(q,2*t-1)
    r,h=q//g,(2*t-1)//g
    if (r,h)==(1,5):r,h,g=q,2*t-1,1
    for a,(_,i,j) in choices(r):
        if 2*a-1==h:
            parts=[(r,i,j,g)]
            verify_endpoint(TABLE,q,t,parts)
            return parts
    return None

@lru_cache(None)
def reduced(r):
    return tuple(sorted(h for h in labels(r) if h>=r and gcd(h,r)==1))

def starts(q):
    from trees import divisors
    if q<2:raise ValueError('require q>=2')
    return sorted((h*g+1)//2 for g in (1,*divisors(q)) for h in reduced(q//g))

def terms(p):
    return Counter(abs(j) for c,j in shifts(p) if j and (c>1 or c==1 and j>=0))

def generic(p,r):
    return sum(v for j,v in terms(p).items() if gcd(r,j)==1)

CORR={r:len(reduced(r))-generic(r%2,r) for r in range(1,120)}
@lru_cache(4096)
def count(k,limit=None):
    if type(k)!=int or k<3 or (limit is not None and (type(limit)!=int or limit<103)):
        raise ValueError('half-side >=3 and trial limit >=103')
    factors,exact=small_factors(k,limit)
    factors.pop(2,None)
    total=0
    for h,c in terms(k%2).items():
        n=c
        for p,e in factors.items():
            if h%p:n*=2*e+1
        total+=n
    q=k*k
    total+=sum(v for r,v in CORR.items() if q%r==0 and q//r%2)
    return total,exact

if __name__=='__main__':
    import sys,json
    k,t=map(int,sys.argv[1:])
    print(json.dumps(dict(side=2*k,start=t,positive_count=count(k)[0],pieces=build(k*k,t))))
