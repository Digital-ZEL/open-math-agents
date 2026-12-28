"""Integer cubes with prescribed consecutive line sums. Uses the preceding package as a dependency."""
import sys,json,argparse
from itertools import product
from pathlib import Path
from functools import lru_cache
from collections import Counter
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'staircase'))
import cubes as C
EXTRA=json.loads((HERE/'three.json').read_text())

TILES={tuple(map(int,key.split(','))):v for key,v in json.loads((HERE/'extra.json').read_text()).items()}
D=(0,6,9,9,9,9,12,9,6)

def nine():
    cycles=[]
    P,A,B=[],[],[]
    for i,j in product(range(3),repeat=2):
        p=2*i*j
        for d in range(3):
            k=(i+j+d)%3
            q=2*i*k-i*i
            r=(k-j)**2-1
            assert (p+r-q)%3==(d*d-1)%3
            def point(u,v,w):
                return (3*i+u,3*j+(v+p)%3,3*k+(w+q)%3)
            if d==0:cycles.append([point(*v) for v in C.low()])
            if d==1:P.extend(point(u,u,u) for u in range(3))
            if d==2 and (i-j)%3!=2:
                (A if (i-j)%3==0 else B).extend(point(u,u,u) for u in range(3))
    return cycles,[P,A,B]

@lru_cache(None)
def block(k):
    if 0<=k<=3:return C.piece(9,0,k)
    if 4<=k<=6:return EXTRA[k-4]
    if k==9:return nine()
    raise ValueError('Unavailable side-nine layout')

def empty():return ([],[[],[],[]])

@lru_cache(None)
def hole(h):
    """Side 9+h. Omit exactly the pairs inside the first h positions."""
    assert 0<=h<=9
    out=empty()
    for i,j in product(range(3),repeat=2):
        parts=[list(range(h+3*t,h+3*t+3)) for t in (i,j,(i+j)%3)]
        s=3*((j-i)%3)
        shared=list(range(s,min(h,s+3)))
        if len(shared)==3:
            for axis in range(3):
                C.join(out,C.piece(3,0,0),[shared if u==axis else g for u,g in enumerate(parts)])
        else:
            C.join(out,C.piece(3+len(shared),len(shared),0),[shared+g for g in parts])
    return out

def split(count,total):
    """Distribute total over count entries from {0,...,6,9}."""
    if total<0 or total>9*count or 9*count-total in (1,2):raise ValueError('Unattainable block total')
    d,r=divmod(total,9)
    if r in (7,8):
        result=[9]*d+[6,r-6]
    else:result=[9]*d+([r] if r else [])
    assert len(result)<=count
    return result+[0]*(count-len(result))

def core(n,k):
    if k<=C.capacity(n):return C.geometry(n,k)
    return TILES[n,0,k]

def limit(n):
    old=C.capacity(n)
    m,h=divmod(n,9)
    if not h:return 9*m*m-3
    if m<3:
        while (n,0,old+1) in TILES:old+=1
        return old
    return max(old,9*m*(m-1)+(m-1)*D[h]+limit(9+h))

def proven(n,k):
    return 0<=k<=limit(n) or (n,0,k) in TILES

def bounds(n,k):
    if type(k)!=int or k<=0 or not proven(n,k):raise ValueError('Outside proved bands')
    N=3*n*n
    c=9*k-(3 if n%3 else 0)
    return N-3*(c+9)//2+1,N-3*c//2

def geometry(n,k):
    m,h=divmod(n,9)
    out=empty()
    if h and (k<=C.capacity(n) or n<18):return core(n,k)
    groups=[list(range(9*i,9*i+9)) for i in range(m)]
    if not h:
        for (i,j),v in zip(product(range(m),repeat=2),split(m*m,k),strict=True):
            C.join(out,block(v),[groups[i],groups[j],groups[(i+j)%m]])
        return out
    assert m>=3
    other=m*(m-1)
    active=min(m-1,(k-1)//D[h])
    k-=active*D[h]
    for chosen in range(min(k,limit(9+h)),0,-1):
        try:parts=iter(split(other,k-chosen))
        except ValueError:continue
        break
    else:raise ValueError('No diagonal allocation')
    shared=list(range(9*m,n))
    for i,j in product(range(m),repeat=2):
        if i==j:
            if i==0:piece=core(9+h,chosen)
            elif i<=active:piece=TILES[9+h,h,D[h]]
            else:piece=hole(h)
            C.join(out,piece,[shared+groups[i]]*3)
        else:
            C.join(out,block(next(parts)),[groups[i],groups[j],groups[C.examples.latin(m,i,j)]])
    return out

def partition(N,c,e):
    if c%2:return C.partition(N,c,e)
    H=N-c-e-1
    h=c//2
    if N==3*c:
        assert e%3==0 and h>=27
        pairs=[(H-h-14,4),(H-h-12,h+2),(H-h-6,h+2),(H-9,4),(H-7,4),(H-2,h+2)]
    elif e%3==1:
        pairs=[(H-h-3,2*h+3),(H-2,2*h+3),(H-2*h-7,2*h+3),(H-9,4),(H-7,4),(H-h-5,4)]
    else:return C.partition(N,c,e)
    free=set(range(c,H))|{H+h}|set(range(N-e,N))
    for p,w in pairs:
        for v in (p,p+1,p+w):free.remove(v)
    for v in sorted(free):
        if v in free:
            for a in range(v,v+3):free.remove(a)
            pairs.append((v,2))
    assert not free and all(s%3==0 for s in Counter(w for p,w in pairs).values())
    return sorted(pairs,key=lambda u:u[1])

def minimum(n,a):
    C.capacity(n)
    if type(a)!=int:raise ValueError('Start must be integral')
    N=3*n*n
    t=max(a,1-N-a)
    k=max(0,(2*(N-t)+(10 if n%3 else 1))//27)
    edge=n%9==0 and (N+1)//2-t in (0,3,6,9,12)
    if t<=0 or (not proven(n,k) and not edge):raise ValueError('Outside the proved ranges. No impossibility is implied.')
    return t,k,(5*n*n+2)//3-k

def build(n,a):
    t,k,s=minimum(n,a)
    if k<=C.capacity(n):return C.build(n,a)
    N=3*n*n
    c=9*k-(3 if n%3 else 0)
    e=N-t-3*c//2
    assert N>=3*c+36 or N==3*c and e%3==0
    cycles,(P,A,B)=geometry(n,k)
    rows=C.labels(k,bool(n%3))
    C.check_labels(k,bool(n%3),rows)
    cells={}
    for cycle,row in zip(sorted(cycles,key=len,reverse=True),rows,strict=True):
        for p,label in zip(cycle,row,strict=True):cells[tuple(p)]=t+label
    assert len(cells)==c
    owners=C.visible((P,A,B),n,{l for p in cells for l in C.lines(p)})
    pairs=partition(N,c,e)
    assert len(pairs)==len(P)==3*len(B)
    for p in A:cells[tuple(p)]=1
    for j,p in enumerate(B):
        cells[tuple(p)]=w=pairs[3*j][1]
        for l,(u,v) in zip(C.lines(tuple(p)),pairs[3*j:3*j+3],strict=True):
            assert v==w
            cells[owners[l]]=t+u
    result=sorted((p,v if t==a else -v) for p,v in cells.items())
    assert len(result)==s
    C.examples.check(n,a,result)
    return result

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int)
    p.add_argument('a',type=int)
    p.add_argument('--summary',action='store_true')
    args=p.parse_args()
    try:
        n,a=args.n,args.a
        t,k,s=minimum(n,a)
        result=build(n,a)
    except ValueError as exc:p.error(str(exc))
    print(json.dumps(dict(side=n,interval=[a,a+3*n*n-1],minimum=s,savings=k,lines_checked=3*n*n) if args.summary else result))
