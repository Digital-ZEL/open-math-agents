"""Exact support on the proved intervals. Export JSON or run with --summary."""
import argparse,json,sys
from collections import Counter
from functools import lru_cache
from itertools import product
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'uniform-starts'))
import examples
from frontier import low,lines,visible,read,tile,shift,merge,subsquare
from labels import labels,check_labels

CAP=(2,2,3,3,5,6)
C6=[(0,0,1),(0,1,1),(0,1,0),(1,1,0),(1,0,0),(1,0,1)]
TABLE=json.loads((HERE/'tiles.json').read_text())

def capacity(n):
    if type(n)!=int or n<6:raise ValueError('Use a side of at least six')
    m,h=divmod(n,6)
    if m==2:return (8,8,7,2,2,3)[h]
    return 2*(m*m-1)+CAP[h]

def interval(n,k):
    if type(k)!=int or not 1<=k<=capacity(n):raise ValueError('Outside the certified range')
    N=3*n*n
    c=9*k-(3 if n%3 else 0)
    return N-3*(c+9)//2+1,N-3*c//2

@lru_cache(None)
def piece(n,h,k):
    name=f'{n},{h},{k}'
    if name in TABLE:return TABLE[name]
    if k==0:return [],tile(n,h)
    if k!=1 or h:raise ValueError('Missing template')
    if n%3:return [C6],tile(n,2)
    return [list(low())],read(f'sharp/sharp{n}.json')

def join(dest,piece,maps):
    C,R=piece
    dest[0].extend(shift(C,*maps))
    merge(dest[1],shift(R,*maps))

def geometry(n,k):
    m,h=divmod(n,6)
    if n<12 or 13<=n<=15:
        return piece(n,0,k)
    dest=([],[[],[],[]])
    if n in (16,17):
        extra=list(range(15,n))
        groups=[list(range(3*i,3*i+3)) for i in range(5)]
        g=groups[0]+groups[1]+extra
        join(dest,piece(len(g),0,k),[g]*3)
        for i,j in product(range(5),repeat=2):
            if max(i,j)<2:continue
            z=subsquare(5,i,j)
            if i==j:
                assert i==z
                g=extra+groups[i]
                join(dest,piece(len(g),len(extra),0),[g]*3)
            else:join(dest,piece(3,0,0),[groups[i],groups[j],groups[z]])
        return dest
    shared=list(range(6*m,n))
    groups=[list(range(6*i,6*i+6)) for i in range(m)]
    first=min(CAP[h],k)
    join(dest,piece(6+h,0,first),[shared+groups[0]]*3)
    left=k-first
    for i,j in product(range(m),repeat=2):
        if i==j==0:continue
        count=min(2,left)
        left-=count
        if i==j and h:
            join(dest,piece(6+h,h,count),[shared+groups[i]]*3)
        else:
            z=examples.latin(m,i,j) if h else (i+j)%m
            join(dest,piece(6,0,count),[groups[i],groups[j],groups[z]])
    assert not left
    return dest

def special(H,h,r):
    if r==0:return [(H-2*h-8,h+2),(H-h-5,h+2),(H-2,h+2)]
    if r==1:return [(H-3*h+2,2*h+3),(H-h-5,4),(H-h-3,2*h+3),(H-h,4),(H-h+2,4),(H-2,2*h+3)]
    return [(H-2*h-12,2*h+6),(H-2*h-10,2*h+3),(H-2*h-8,2*h+3),(H-h-6,2*h+6),(H-4,2*h+6),(H-2,2*h+3)]

def partition(N,c,e):
    r=e%3
    if c%2==0:
        H=N-c-e-1
        out=special(H,c//2,r)
        available=set(range(c,H))|{H+c//2}|set(range(N-e,N))
    else:
        available=set(range(c,N-c-e))|set(range(N-e,N))
        B=N-2*c-(0,18,27)[r]-e+r
        if r==1:
            pairs=[(0,c+13),(2,c+13),(c+4,c+13),(c+6,6),(c+8,6),(c+10,6)]
        elif r==2:
            pairs=[(4,c+5),(6,c+5),(c+20,c+5),(0,c+8),(2,c+8),(c+18,c+8)]
        else:pairs=[]
        out=[(B+x,w) for x,w in pairs]
    untouched=set(available)
    for b,w in out:
        for t in (b,b+1,b+w):untouched.remove(t)
    for t in sorted(untouched):
        if t in untouched:
            untouched.remove(t)
            untouched.remove(t+1)
            untouched.remove(t+2)
            out.append((t,2))
    assert sorted(b+x for b,w in out for x in [0,1,w])==sorted(available)
    assert all(w>=2 and not count%3 for w,count in Counter(w for b,w in out).items())
    return sorted(out,key=lambda p:p[1])

def staircase(n,a):
    if type(a)!=int:raise ValueError('Integer first sum required')
    K=capacity(n)
    N=3*n*n
    t=max(a,1-N-a)
    k=max(0,(2*(N-t)+(10 if n%3 else 1))//27)
    if t<=0 or k>K:raise ValueError('Outside this theorem. No impossibility is implied.')
    return t,k,examples.maximum(n)-k

def build(n,a):
    t,k,value=staircase(n,a)
    if k<2:
        result=examples.build(n,a)
    else:
        N=3*n*n
        c=9*k-(3 if n%3 else 0)
        e=N-t-3*c//2
        lo,hi=interval(n,k)
        assert lo<=t<=hi and t>0 and N>=6*c
        cycles,frame=geometry(n,k)
        rows=labels(k,bool(n%3))
        check_labels(k,bool(n%3),rows)
        cells={}
        for cycle,row in zip(sorted(cycles,key=len,reverse=True),rows,strict=True):
            for p,v in zip(cycle,row,strict=True):cells[tuple(p)]=t+v
        assert len(cells)==c
        who=visible(frame,n,{l for p in cells for l in lines(p)})
        P,A,B=frame
        payload=partition(N,c,e)
        assert len(payload)==len(P)==3*len(B)
        for p in A:cells[tuple(p)]=1
        for i,p in enumerate(B):
            w=payload[3*i][1]
            cells[tuple(p)]=w
            for l,(b,w2) in zip(lines(tuple(p)),payload[3*i:3*i+3],strict=True):
                assert w==w2
                cells[who[l]]=t+b
        result=sorted((p,v if t==a else -v) for p,v in cells.items())
    assert len(result)==value
    examples.check(n,a,result)
    return result

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int)
    p.add_argument('a',type=int)
    p.add_argument('--summary',action='store_true')
    arg=p.parse_args()
    try:
        n,a=arg.n,arg.a
        t,k,value=staircase(n,a)
        C=build(n,a)
    except ValueError as err:p.error(str(err))
    print(json.dumps(dict(side=n,interval=[a,a+3*n*n-1],minimum=value,saved=k,lines_checked=3*n*n)
        if arg.summary else C))
