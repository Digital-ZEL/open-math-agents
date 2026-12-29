"""Test the expanded seed family above 2d+1, with no enumeration of widths."""
from math import gcd
from trees import TABLE,choices
from inverse import verify_endpoint

B={-v for s in TABLE if s['slope']==6 for v in range(s['lo'],s['hi']+1)}

def certificate(q,d):
    if type(q)!=int or type(d)!=int or d<0 or 2*d+1>=q:
        raise ValueError("need nonnegative integer offset d and cycle count above 2d+1")
    m=2*d+1
    w=gcd(q,m)
    r=q//w
    b=m//w//2
    if b not in B and q-m not in (w,2*w,4*w):return None
    t=3*q-d
    for a,(_,i,j) in choices(r):
        if a==3*r-b:
            parts=[(r,i,j,w)]
            verify_endpoint(TABLE,q,t,parts)
            return dict(cycles=q,start=t,offset=d,pieces=parts)
    raise ValueError('predicted seed missing')

if __name__=='__main__':
    import sys,json
    k,d=map(int,sys.argv[1:])
    if k<3:raise ValueError("expected half-side from three")
    ans=certificate(k*k,d)
    if ans:ans.update(side=2*k,minimum=6*k*k)
    print(json.dumps(ans))
