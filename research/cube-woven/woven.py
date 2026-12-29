"""Sparse signed cube witnesses, using the 55 boundary templates."""
from pathlib import Path
from functools import lru_cache
import json,sys
from itertools import product

@lru_cache(None)
def table():
    seeds={}
    for rec in json.loads(Path(__file__).with_name('templates.json').read_text()):
        if rec['slope']!=6:continue
        for j,(fixed,[row]) in enumerate(rec['templates']):
            d=-rec['lo']-j
            assert d not in seeds and len(fixed)<=rec['q']<=25
            seeds[d]=(fixed,row)
    assert sorted(seeds)==list(range(55))
    return seeds

def plan(side,start):
    if type(side)!=int or type(start)!=int or side%2 or side<10:
        raise ValueError("even side at least 10 required")
    q=(side//2)**2
    t=max(start,1-12*q-start)
    if not 1<=t<=3*q:raise ValueError("reflected start outside 1..3q")
    d=3*q-t
    w,rem=divmod(2*d+1,109)
    if not rem and q%w==0 and q//w>=25:
        return q,t,0,54
    j=max(0,(d-40)//15)
    if q-j<25:raise ValueError("side ten requires offset at most 54")
    return q,t,j,d-15*j

def blocks(q,t,j,d):
    for a in range(t,t+12*j,12):
        yield [x+a*((i.bit_count())%2) for i,x in enumerate([0,4,0,6,1,4,2,5])]
    fixed,row=table()[d]
    w=(6*(q-j)-2*(t+12*j)+1)//(2*d+1)
    assert w>0 and w%2 and (q-j)%w==0
    m=(q-j)//w-len(fixed)
    u=(t+12*j+w//2)//w
    assert m>=0 and u==3*((q-j)//w)-d
    def block(vals):
        a,b,c,e,g,h=vals
        return [0,g,c,e,a,h,b,0]
    def copies(vals):
        for i in range(w):
            a=i-w//2
            b=(i+w//2)%w-w//2
            yield block([w*x+y for x,y in zip(vals,[a,b]*3)])
    for cycle in fixed:
        yield from copies([u+x*m+y for x,y in cycle])
    for i in range(m):
        yield from copies([u+x*m+y+z*i for (x,y),z in zip(row,[1,1,-2]*2)])

def witness(side,start):
    q,t,j,d=plan(side,start)
    k=side//2
    out=[]
    for n,B in enumerate(blocks(q,t,j,d)):
        a,b=divmod(n,k)
        for (x,y,z),v in zip(product(range(2),repeat=3),B,strict=True):
            if v:out.append([[2*a+x,2*b+y,2*((a+b)%k)+z],v if start==t else -v])
    return dict(side=side,start=start,cells=out)

def verify(case):
    side,start=case['side'],case['start']
    q,t,j,d=plan(side,start)
    sums=[0]*(3*side*side)
    seen=set()
    for p,v in case['cells']:
        x,y,z=p
        assert all(0<=i<side for i in p) and tuple(p) not in seen and type(v)==int and v
        seen.add(tuple(p))
        for i,(a,b) in enumerate(((y,z),(x,z),(x,y))):
            sums[(i*side+a)*side+b]+=v
    assert len(seen)==6*q+j
    assert sorted(sums)==list(range(start,start+len(sums)))
    return len(seen)

if __name__=='__main__':
    if not __debug__:raise RuntimeError("enable assertions")
    obj=witness(*map(int,sys.argv[1:]))
    verify(obj)
    print(json.dumps(obj,separators=(',',':')))
