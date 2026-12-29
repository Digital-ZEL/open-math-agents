"""Compose positive six-cycle covers using exact integer bit sets."""
import json
from pathlib import Path
from functools import lru_cache
ROOT=Path(__file__).resolve().parent
TABLE=json.loads((ROOT/'templates.json').read_text())

def choices(q):
    for i,d in enumerate(TABLE):
        if q<d['q'] or d['parity'] not in (None,q%2):
            continue
        base=(d['slope']*q+1)//2
        for b in range(d['lo'],d['hi']+1):
            if base+b>0:
                yield base+b,(q,i,b-d['lo'])

from math import isqrt

def starts(bits):
    while bits:
        low=bits&-bits
        yield low.bit_length()-1
        bits ^= low

def divisors(q):
    for d in range(1,isqrt(q)+1):
        if q%d:continue
        if d>1 and d%2:yield d
        w=q//d
        if w!=d and w>1 and w%2:yield w

@lru_cache(None)
def covered(q):
    mask=0
    for t,_ in choices(q):
        mask |= 1<<t
    for w in divisors(q):
        for t in starts(covered(q//w)):
            mask |= 1<<(t*w-w//2)
    for u in range(1,(q-1)//5+1):
        mask |= covered(u) & (covered(q-u) >> (12*u))
    return mask

@lru_cache(None)
def leaf(q):
    bits=0
    for w in (1,*divisors(q)):
        for t,_ in choices(q//w):
            bits |= 1<<(w*t-w//2)
    return bits

@lru_cache(None)
def flat(q):
    bits=leaf(q)
    for u in range(1,(q-1)//5+1):
        bits |= flat(u) & (leaf(q-u) >> (12*u))
    return bits

def path(q,t):
    if t<=0 or t>3*q or not (flat(q)>>t)&1:
        raise ValueError('uncovered start')
    if not (leaf(q)>>t)&1:
        u=next(i for i in range(1,(q-1)//5+1)
               if (flat(i)>>t)&1 and (leaf(q-i)>>(t+12*i))&1)
        yield from path(u,t)
        t+=12*u
        q-=u
    for w in (1,*divisors(q)):
        for a,info in choices(q//w):
            if w*a-w//2==t:
                yield (*info,w)
                return
    raise ValueError('missing leaf')
def build(n,a):
    if type(n)!=int or n<6 or n>256 or n%2 or type(a)!=int:
        raise ValueError('expected even side 6..256 and integer start')
    k=n//2
    T=max(a,1-12*k*k-a)
    q,t=k*k,T
    cycle=[(1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1)]
    out=[]
    shift=0
    if n>210:
        from inverse import endpoint_path
        parts=endpoint_path(TABLE,q,t)
        if parts is None:
            raise ValueError('uncovered start')
    else:
        parts=path(q,t)
    for length,i,j,w in parts:
        fixed,moving=TABLE[i]['templates'][j]
        m,rem=divmod(length-len(fixed),len(moving))
        if m<0 or rem:raise ValueError('bad progression')
        for r,v in enumerate(fixed+moving):
            for l in range(1 if r<len(fixed) else m):
                for s in range(w):
                    x,y=divmod(len(out)//6,k)
                    for (u,b),(dx,dy,dz),delta,step in zip(v,cycle,(s,(s+w//2)%w)*3,(1,1,-2)*2):
                        val=T+shift+w*(u*m+b+l*step)+delta
                        out.append([[2*x+dx,2*y+dy,2*((x+y)%k)+dz],val if a==T else -val])
        shift+=12*length*w
    from verify import check
    if check(n,a,out)!=6*k*k:raise ValueError('support mismatch')
    return out

if __name__=='__main__':
    import sys
    print(json.dumps(build(*map(int,sys.argv[1:])),separators=(',',':')))
