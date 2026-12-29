"""List disjoint certified blocks and recover exact six-cycle decompositions."""
import json
from pathlib import Path
from inverse import verify_endpoint

TABLE=json.loads(Path(__file__).with_name("templates.json").read_text())


def blocks(k):
    """Yield (low,high,i,j) for every 13**i * 5**j <= k/6."""
    if type(k)!=int or k<3:
        raise ValueError("expected integer half-side at least three")
    i,p=0,1
    while 6*p<=k:
        j,v=0,p
        while 6*v<=k:
            high=(12*k*k-11*v)//(5*v-1)
            yield high-26,high,i,j
            j,v=j+1,v*5
        i,p=i+1,p*13


def _seed(r,a,c):
    for i,row in enumerate(TABLE):
        if row['slope']!=2*c or row['q']>r or row['parity'] is not None:
            continue
        b=a-c*r
        if row['lo']<=b<=row['hi']:
            return r,i,b-row['lo'],1
    raise ValueError("missing affine cover")


def recover(k,t,i,j,reverse=False):
    if not all(type(x)==int and x>=0 for x in (k,t,i,j)):
        raise ValueError("expected nonnegative integers")
    p=13**i*5**j
    q=k*k
    if 6*p>k or (12*q-11*p)//(5*p-1)-t not in range(27):
        raise ValueError("outside the specified block")
    m=(t+2)//3
    factors=[13]*i+[5]*j
    if reverse:
        factors.reverse()
    pieces=[]
    for f in factors:
        r=(q-m)//5 if f==5 else (q+8-t)//13
        pieces.append(_seed(q-r,t+12*r,3 if f==5 else 1))
        q,p=r,p//f
        if not (5*t+11)*p<=12*q+t+14 or not 12*q+t<(5*t+148)*p+8:
            raise ValueError("rounding invariant failed")
    pieces.append(_seed(q,t,3))
    pieces.reverse()
    verify_endpoint(TABLE,k*k,t,pieces)
    return pieces


if __name__=='__main__':
    import sys
    n=int(sys.argv[1])
    if n%2 or n<6:
        raise ValueError("even side at least six required")
    k=n//2
    ranges=sorted(blocks(k))
    if len(sys.argv)==2:
        print(json.dumps(dict(side=n,positive_blocks=ranges,signed_lower_bound=54*len(ranges))))
    else:
        a=int(sys.argv[2])
        t=max(a,1-3*n*n-a)
        for lo,hi,i,j in ranges:
            if lo<=t<=hi:
                print(json.dumps(dict(side=n,start=a,minimum=6*k*k,negate=a!=t,
                                      pieces=recover(k,t,i,j))))
                break
        else:
            raise ValueError("outside this family")
