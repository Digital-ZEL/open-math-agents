"""Reconstruct an undilated sequence for all starts in the five-factor windows."""
from functools import lru_cache
from math import prod
from trees import TABLE
from inverse import verify_endpoint
from mesh import BASES,select
C={5:6,7:4,9:3,13:2,25:1,29:5}
# The first displacement is relative to (F-1)*floor(t/12).
FIRST={
  5:[(s+2)//3 for s in range(12)],
  13:[s-8 for s in range(12)],
  35:[-10,-4,-4,-4,2,7,7,8,13,18,19,19],
  2925:[-1949,-1705,-270,-1218,-974,461,-487,-243,1192,244,488,1923],
  3625:[-586,435,731,320,1341,1637,1226,2247,2543,2132,3153,3449]}
SEEDS={}
for i,band in enumerate(TABLE):
    for j in range(len(band['templates'])):
        for par in range(2):
            if band['parity'] not in (None,par):continue
            key=band['slope'],band['lo']+j,par
            SEEDS[key]=min(SEEDS.get(key,(10**9,)),(band['q'],i,j))

@lru_cache(None)
def digits(s,c):
    if c==5:
        return tuple(b for b in range(-8,6) if (5,b//2,b%2) in SEEDS)
    return tuple(j for j in range(-10,50) if (c,s-(c*j+1)//2,j%2) in SEEDS)

@lru_cache(None)
def choices(s,p):
    if p==1:return {0:None}
    out={}
    for f,c in C.items():
        if p%f:continue
        parent=p//f*(5 if f==29 else 1)
        for a in choices(s,parent):
            for b in digits(s,c):
                if f==29:
                    z,rem=divmod(29*a+2*s-b,5)
                    if rem:continue
                else:z=f*a+b
                out.setdefault(z,(parent,a,c))
    return out

def chain(s,p,d):
    while p>1:
        yield p,d
        p,d,_=choices(s,p)[d]
    if d!=0:raise ValueError('bad base')

def extend(q,t,f,d):
    v,s=divmod(t,12)
    if q<18 or t<54 or f not in BASES or not 0<=d<f:raise ValueError('invalid packet')
    offset=FIRST[f][s]+d
    for p,z in reversed(list(chain(s,f,offset))):
        yield p*q+(p-1)*v+z,choices(s,p)[z][2]

def seed(r,a,c):
    b=a-(c*r+1)//2
    threshold,i,j=SEEDS[c,b,r%2]
    if r<threshold:raise ValueError('seed too short')
    return (r,i,j,1)

def build(q,t,exps):
    if type(q)!=int or type(t)!=int or q<=0 or t<54 or len(exps)!=len(BASES) or any(type(e)!=int or e<0 for e in exps):
        raise ValueError('invalid input')
    p=prod(f**e for f,e in zip(BASES,exps))
    def valid(n,b):return (5*t+11)*b<=12*n+t+14 and 12*n+t<(5*t+148)*b+8
    if not valid(q,p):raise ValueError('outside certified window')
    n=q;path=[]
    v,s=divmod(t,12)
    for f,e in zip(BASES,exps):
        for _ in range(e):
            n,d=divmod(n-(f-1)*v-FIRST[f][s],f)
            p//=f
            if n<18 or not valid(n,p):raise ValueError('failed descent')
            path.append((n,f,d))
    parts=[seed(n,t,6)]
    for r,f,d in reversed(path):
        if n!=r:raise ValueError('bad prefix')
        for nxt,c in extend(r,t,f,d):
            parts.append(seed(nxt-n,t+12*n,c))
            n=nxt
    if n!=q:raise ValueError('wrong length')
    verify_endpoint(TABLE,q,t,parts)
    return parts

if __name__=='__main__':
    import sys,json
    j,k,t=map(int,sys.argv[1:])
    if k<3:raise ValueError('expected half-side from 3')
    p,e=select(j,k,t)
    print(json.dumps(dict(side=2*k,start=t,minimum=6*k*k,product=p,exponents=e,pieces=build(k*k,t,e))))
