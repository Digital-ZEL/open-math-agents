"""Independent enumeration using forward paths, without inverting f or testing gap valuations."""
from math import isqrt
import json,sys

def step(x):
    return x//2 if x%2==0 else x+(1+isqrt(x))**2

def residual(x,images):
    if x<25 or x in images or x%2==0:return False
    r=x
    k=0
    while isqrt(r)%2:
        r=step(r)
        k+=1
    if k<2:return False
    root=isqrt(r)
    while True:
        r=step(step(r))
        if r%2==0:break
        assert isqrt(r)==root
    return r%2**k!=0

def run(last,d,table):
    assert __debug__ and d>0
    prev={}
    images={step(m) for m in range(1,last+1,2)}
    data=iter(sorted(open(table),key=lambda line: ((isqrt(json.loads(line)[0])-1)//2,-json.loads(line)[0])))
    count=0
    for q in range(1,isqrt(last)+1,2):
        for x in range((q+2)**2-1,q*q-1,-1):
            target=x<=last and residual(x,images)
            y=x
            cost=d+1
            for i in range(d+1):
                if target:cost=min(cost,max(i,prev.get(y,d+1)))
                y=step(y)
            if target:
                n,c,w=json.loads(next(data))
                assert x==n and c==cost,(x,n,c,cost)
                count+=1
            y=x
            for i in range(d+1):
                if i<prev.get(y,d+1):prev[y]=i
                y=step(y)
    assert next(data,None) is None
    print('Matched',count,'interrupted starts and all minimum prefix budgets up to',d)

if __name__=='__main__':
    run(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
