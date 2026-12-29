"""Evaluate Duo's selected-column bound on a candidate depth-11 or depth-12 prefix."""
import argparse,json
from functools import lru_cache

def evaluate(n,k,m,columns):
    if type(n)!=int or n not in (13,14) or type(k)!=int or k not in (11,12):
        raise ValueError('order or depth')
    if type(m)!=int or not 0<=m<1<<(k*(k-1)//2):
        raise ValueError('prefix mask')
    columns=tuple(columns)
    if any(type(i)!=int or not 0<=i<k for i in columns) or len(set(columns))!=len(columns):
        raise ValueError('columns must be distinct and visible')
    adj=[0]*k
    for i in range(k):
        for j in range(i):
            if m>>(i*(i-1)//2+j)&1:
                adj[i]|=1<<j
                adj[j]|=1<<i
    deg=[x.bit_count() for x in adj]
    z=deg[0]
    d=z if z+1<k and not adj[z+1]&1 else 20-n
    if max(deg)>d or d>20-n or any(adj[i]&adj[j] for i in range(k) for j in range(i) if adj[i]>>j&1):
        raise ValueError('degree or triangle')
    pool=sum(1<<i for i in range(k) if deg[i]<d and
             all(adj[r]&((2<<i)-1) for r in range(i+1,k)))
    @lru_cache(None)
    def alpha(p):
        if not p:return 0
        b=p&-p
        return max(alpha(p-b),1+alpha((p-b)&~adj[b.bit_length()-1]))
    t=n-k
    v=2*m.bit_count()
    width=alpha(pool&~sum(1<<i for i in columns))
    spare=sum(d-deg[i] for i in columns)
    u=t*width+spare
    return dict(cap=d,width=width,spare=spare,budget=u,
                volume_upper=min(v+u+t*d,(2*v+4*u+t*t)//2),
                reject=v+u+t*d<36 or 2*v+4*u+t*t<72)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for field in ('order','depth','mask'):p.add_argument(field,type=int)
    p.add_argument('columns',type=int,nargs='*')
    a=p.parse_args()
    print(json.dumps(evaluate(a.order,a.depth,a.mask,a.columns)))
