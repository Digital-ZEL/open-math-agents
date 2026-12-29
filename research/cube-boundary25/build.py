"""Construct signed cubes for the new boundary cases. Python 3.9+."""
import json, sys
from pathlib import Path
from itertools import product
from verify import check, require, reject

TABLE = json.loads(Path(__file__).with_name('rows.json').read_text())

def build(n, offset=22, w=1, reflect=False):
    require(type(n) is int and n>=6 and n%2==0, 'even side >= 6')
    require(type(w) is int and w>0 and w%2==1, 'odd positive multiplier')
    k=n//2
    q,rem=divmod(k*k,w)
    require(not rem and q>=9 and str(offset) in TABLE, 'unsupported parameters')
    fixed,moving=TABLE[str(offset)][str(min(12,q))]
    m=q-len(fixed)
    require(m>=0,'short seed')
    t=w*(3*q-offset)-w//2
    a=1-12*k*k-t if reflect else t
    cycle=[(1,0,0),(1,1,0),(0,1,0),(0,1,1),(0,0,1),(1,0,1)]
    cells=[]
    for idx,(i,j) in enumerate(product(range(k),repeat=2)):
        r,s=divmod(idx,w)
        v=fixed[r] if r<len(fixed) else moving
        d=max(0,r-len(fixed))
        shifts=(s,(s+w//2)%w)*3
        for (x,y,z),(u,b),step,c in zip(cycle,v,(1,1,-2)*2,shifts):
            value=t+w*(u*m+b+d*step)+c
            cells.append([[2*i+x,2*j+y,2*((i+j)%k)+z],-value if reflect else value])
    require(check(n,a,cells)==6*k*k,'wrong support')
    return a,cells

if __name__=='__main__':
    n,r,w,neg=map(int,sys.argv[1:])
    a,cells=build(n,r,w,bool(neg))
    print(n,a,len(cells),file=sys.stderr)
    print(json.dumps(cells,separators=(',',':')))
