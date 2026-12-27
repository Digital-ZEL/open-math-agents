"""Examples for odd savings at sides divisible by three. Use --test or n k e [--reflect]."""
import sys,json,argparse
from pathlib import Path
from itertools import product
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'uniform-starts'))
from frontier import low,lines,visible,read,tile,merge,shift
from examples import check

def blocks(n,k):
    m=n//6
    odd=n%6==3
    if n%3 or m<2 or not 1<=k<=m*m-(2*m if odd else 0) or k%2==0:
        raise ValueError('Need n=6m or 6m+3, m>=2, odd k within the stated capacity')
    size=n//3
    L={}
    intact=[]
    for i,j in product(range(m),repeat=2):
        twist=int((j-i)%m==1) if m%2 else int(2*i>=m)
        for x,y in product(range(2),repeat=2):
            L[2*i+x,2*j+y]=2*((i+j)%m)+(x^y^twist)
        if not odd or (j-i)%m not in (0,1):intact.append((i,j))
    if odd:
        z=2*m
        for i,x in product(range(m),range(2)):
            u,v=2*i+x,2*((i+x)%m)+x
            L[u,z]=L[z,v]=L[u,v]
            L[u,v]=z
        L[z,z]=z
    S=set(range(size))
    for i in S:assert {L[i,j] for j in S}=={L[j,i] for j in S}==S
    marked=set(intact[:k])
    frame=[[],[],[]]
    starts=[]
    for i,j in intact[:k]:
        starts.append((6*i,6*j,6*((i+j)%m)))
        merge(frame,shift(read('sharp/sharp6.json'),*(range(x,x+6) for x in starts[-1])))
    for i,j in product(range(size),repeat=2):
        if (i//2,j//2) not in marked:
            merge(frame,shift(tile(3,0),*(range(3*t,3*t+3) for t in (i,j,L[i,j]))))
    return starts,frame

def partition(N,c,e):
    """Return (base, offset) for triples base, base+1, base+offset."""
    r=e%3
    L=(0,18,27)[r]
    if r==1:
        special=[(0,c+13),(2,c+13),(c+4,c+13),(c+6,6),(c+8,6),(c+10,6)]
    elif r==2:
        special=[(4,c+5),(6,c+5),(c+20,c+5),(0,c+8),(2,c+8),(c+18,c+8)]
    else:special=[]
    b=N-2*c-L-(e-r)
    out=[(b+x,w) for x,w in special]
    unused=(set(range(c,N-c-e))|set(range(N-e,N)))-{x+t for x,w in out for t in (0,1,w)}
    for x in sorted(unused):
        if x in unused:
            unused.remove(x)
            unused.remove(x+1)
            unused.remove(x+2)
            out.append((x,2))
    assert all(count%3==0 for count in Counter(w for x,w in out).values())
    assert sorted(x+t for x,w in out for t in (0,1,w))==list(range(c,N-c-e))+list(range(N-e,N))
    return sorted(out,key=lambda p:p[1])

def example(n,k,e,reflect=False):
    if not 0<=e<=13:raise ValueError('Need 0 <= e <= 13')
    starts,frame=blocks(n,k)
    N,c,h=3*n*n,9*k,k//2
    a=N-(3*c-1)//2-e
    cells={}
    for i,origin in enumerate(starts):
        j=(i+h)%k
        digits=(i,j,3*h-i-j)
        for t,(p,v) in enumerate(low().items()):
            cells[tuple(x+y for x,y in zip(p,origin))]=a+k*v+digits[t%3]
    who=visible(frame,n,{l for p in cells for l in lines(p)})
    P,A,B=frame
    rows=partition(N,c,e)
    assert len(rows)==len(P)==3*len(B)
    for p in A:cells[tuple(p)]=1
    for i,p in enumerate(B):
        w=rows[3*i][1]
        cells[tuple(p)]=w
        for l,(b,w2) in zip(lines(tuple(p)),rows[3*i:3*i+3]):
            assert w==w2
            cells[who[l]]=a+b
    result=sorted((p,-v if reflect else v) for p,v in cells.items())
    assert 0<a and 9*(k+1)<=N and 2*a+27*(k+1)>2*N+1
    assert len(result)==5*n*n//3-k
    if reflect:a=1-N-a
    check(n,a,result)
    return a,result

def test():
    count=sums=0
    for n in (12,18,21,24,27,30,33,36,39,42,45,48,51,54,57,60,63):
        m=n//6
        high=m*m-(2*m if n%6 else 0)
        for k in sorted({1,3,high-(high+1)%2}):
            for e in range(14):
                a,C=example(n,k,e,e%2)
                count+=1
                sums+=3*n*n
                try:check(n,a+1,C)
                except ValueError:pass
                else:raise AssertionError('wrong start accepted')
    for args in [(12,2,0),(21,5,0),(12,3,14),(17,1,0)]:
        try:example(*args)
        except ValueError:pass
        else:raise AssertionError(args)
    print(count,'cubes,',sums,'sums,',count,'wrong starts rejected and 4 invalid inputs rejected')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    if sys.argv[1:]==['--test']:test()
    else:
        p=argparse.ArgumentParser(description=__doc__)
        for name in ['n','k','e']:p.add_argument(name,type=int)
        p.add_argument('--reflect',action='store_true')
        p.add_argument('--summary',action='store_true')
        args=p.parse_args()
        a,C=example(args.n,args.k,args.e,args.reflect)
        print(json.dumps(dict(n=args.n,start=a,support=len(C),lines=3*args.n**2) if args.summary else C))
