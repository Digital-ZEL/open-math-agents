"""All admissible odd dilations of a reduced start-to-length ratio."""
from fractions import Fraction as F
from math import gcd, isqrt
from functools import lru_cache
from paired import _pair_boxes
from trees import TABLE,choices
from inverse import verify_endpoint

@lru_cache(None)
def lookup():
    ix={}
    for i,b in enumerate(TABLE):
        for p in (0,1):
            if b['parity'] not in (p,None):continue
            for j in range(len(b['templates'])):
                c=b['slope']
                shift=2*(b['lo']+j)-1+c*p%2
                key=p,c,shift
                if key not in ix or b['q']<ix[key][0]:ix[key]=b['q'],i,j
    return ix

def atom(q,x):
    if not 0<x<6*q:return
    g=gcd(q,x)
    r,h=q//g,x//g
    if (r,h)==(1,5) and g>1:r,h,g=q,x,1
    ix=lookup()
    for c in range(7):
        hit=ix.get((r%2,c,h-c*r))
        if hit and hit[0]<=r:return r,hit[1],hit[2],g

def separated(a,b,L):
    z=a+24*b
    return not any(u*z<=v*a and y*a<=w*z for u,v,w,y in _pair_boxes(L))

def cutoff(a,b):
    L=2
    while not separated(a,b,L):L*=2
    return L

def classify(a,b):
    if not (0<a<b and 31*a>6*b and a%2 and gcd(a,b)==1):
        raise ValueError('expected reduced odd numerator and 6/31 < a/b < 1')
    single=atom(b,a)
    if single:return {1:(single,)}
    # The only exceptional reduced seed (1,5) on the left has start 3
    # at width one, already covered by a single seed.
    hits={}
    z=a+24*b
    # Any exact product of slope limits with odd numerator in x/q
    # has a direct witness at the least length.
    if any(a*(24+c)*(24+d)==z*c*d for c in range(7) for d in range(7)):
        from inverse import endpoint_path
        p=endpoint_path(TABLE,b,(a+1)//2)
        assert p
        return {1:p}
    L=cutoff(a,b)
    for r in range(1,L):
        for t,(_,i,j) in choices(r):
            h=2*t-1
            if h<=r:continue
            for end,key,coord in [(False,h,a),(True,h+24*r,z)]:
                g=gcd(key,coord)
                s,w=key//g,coord//g
                if s in hits:continue
                u=b*s-r*w
                if u<=0:continue
                x=a*s if end else a*s+24*r*w
                if not u<x<6*u:continue
                other=atom(u,x)
                if other:
                    row=(r,i,j,w)
                    hits[s]=(other,row) if end else (row,other)
                    if s==1:return {1:hits[1]}
    out={}
    for s in sorted(hits):
        if not any(s%d==0 for d in out):out[s]=hits[s]
    return out

def half_sides(b,hits):
    """Minimal moduli of k with q=k²=b*s, where s is odd."""
    v=(b&-b).bit_length()-1
    if v%2:return []
    def root(n):
        p=2
        result=1
        while p*p<=n:
            if n%p==0:
                result*=p;n//=p
                if n%p==0:n//=p
            else:p+=1
        return result*n
    mods=[]
    for u in sorted(set(root(b*s) for s in hits)):
        if not any(u%m==0 for m in mods):mods.append(u)
    return mods

if __name__=='__main__':
    import sys,json
    a,b=map(int,sys.argv[1:])
    hits=classify(a,b)
    for s,p in hits.items():verify_endpoint(TABLE,b*s,(a*s+1)//2,p)
    print(json.dumps(dict(required_half_side_v2=((b&-b).bit_length()-1)//2 if half_sides(b,hits) else None,odd_multipliers=list(hits),half_side_moduli=half_sides(b,hits),pieces=hits)))
