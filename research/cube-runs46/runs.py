"""Construct a near-boundary cover for the expanded family."""
from math import gcd
from trees import TABLE
from inverse import verify_endpoint

def certificate(k,d):
    if type(k)!=int or type(d)!=int or k<3 or d<0:
        raise ValueError('expected positive half-side from three and nonnegative offset')
    q=k*k
    m=2*d+1
    if q<22*m:raise ValueError('below the uniform equivalence threshold')
    w=gcd(m,q)
    if m>91*w:return None
    b=m//w//2
    r=q//w
    t=3*q-d
    for i,s in enumerate(TABLE):
        if s['slope']==6 and s['lo']<=-b<=s['hi']:
            parts=[(r,i,-b-s['lo'],w)]
            verify_endpoint(TABLE,q,t,parts)
            return dict(side=2*k,start=t,minimum=6*q,pieces=parts)
    raise ValueError('missing template')

def odd_lcm(D):
    if type(D)!=int or D<0:raise ValueError('expected nonnegative integer')
    x=1
    for m in range(3,2*D+2,2):x=x//gcd(x,m)*m
    return x

if __name__=='__main__':
    import sys,json
    k,d=map(int,sys.argv[1:])
    print(json.dumps(certificate(k,d)))
