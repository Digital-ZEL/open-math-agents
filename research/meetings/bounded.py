"""Minimum prefix length witnessing a meeting with an earlier start in A326823."""
import sys,json
from math import isqrt
from pathlib import Path
from collections import Counter

def f(y):
    return y + (isqrt(y)+1)**2 if y&1 else y//2

def odd_parent(z):
    y=z-(isqrt(z//2)+1)**2
    if y>0 and y&1 and f(y)==z:return y

def interrupted(x):
    if x<25 or x%2==0 or isqrt(x)%2==0 or isqrt(f(x))%2==0 or odd_parent(x):return False
    k=0
    while isqrt(x)%2:
        x=f(x)
        k+=1
    R=(isqrt(x)+1)**2
    g=R-x
    u=g//(g&-g)
    return (R-u)%(1<<k)!=0

def earlier(x,y):
    q=isqrt(x)
    return 0<y<q*q or x<y<(q+2)**2

def prefix(x,d):
    for _ in range(d+1):
        yield x
        x=f(x)

def meeting(x,d):
    for horizon in [*range(8,d,4),d]:
        result=search(x,horizon)
        if result[1]:return result
    return result

def search(x,d):
    bound=(isqrt(x)+2+d)**2
    previous=set()
    best=d+1
    witness=None
    for i,z in enumerate(prefix(x,d)):
        if i>=best:break
        layer={z}-previous
        previous.add(z)
        seen=set()
        for j in range(best):
            if not layer:break
            found=[y for y in layer if earlier(x,y)]
            if found:
                best=max(i,j)
                witness=(min(found),i,j,z)
                break
            seen.update(layer)
            new=set()
            for v in layer:
                new.add(2*v)
                y=odd_parent(v)
                if y:new.add(y)
            limit=bound<<(best-1-j)
            layer={v for v in new if v not in seen and v not in previous and v<limit}
    return best,witness

def audit(x,r,d):
    cost,witness=r
    if not witness:
        assert cost==d+1
        return
    y,i,j,z=witness
    assert cost==max(i,j)<=d and earlier(x,y)
    assert list(prefix(x,i))[-1]==list(prefix(y,j))[-1]==z

def scan(last,d,out):
    assert __debug__ and last>0 and d>0
    counts=Counter()
    with Path(out).open('w') as fobj:
        for x in range(25,last+1,2):
            if not interrupted(x):continue
            result=meeting(x,d)
            audit(x,result,d)
            counts[result[0]]+=1
            print(json.dumps([x,*result],separators=(',',':')),file=fobj)
    print(last,d,sum(counts.values()),sorted(counts.items()))
if __name__=='__main__':
    scan(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
