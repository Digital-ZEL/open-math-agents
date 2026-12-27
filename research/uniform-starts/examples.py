"""Generate a sparse cube, or verify any supplied sparse cube against the required sums.

    python3 -B examples.py 5 53 > example.json
    python3 -B examples.py 5 53 --check example.json
    python3 -B examples.py 14 580 --summary

The generator attains the exact answer for n <= 5, at zero and on both
infinite tails. Other returned support sizes may be upper bounds only.
"""
import argparse, json, sys
from pathlib import Path
from functools import lru_cache
from itertools import product
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'fixed-start'))
import generate_fixed as earlier
from frontier import before
from shifted import check

@lru_cache(maxsize=None)
def data(name):
    return json.loads((HERE/(name+'.json')).read_text())

def maximum(n):
    return (5*n*n+2)//3

def bounds(n,a):
    """Proved lower and upper bounds, using reflection for the left end."""
    if type(n)!=int or type(a)!=int or n<2:raise ValueError('Use an integer side >= 2 and an integer start')
    N=3*n*n
    t=max(a,1-N-a)
    if n<=5:
        s={2:6,3:14,4:24,5:37}[n]+sum(t>cut for cut in {2:(2,),3:(0,),4:(12,25,38),5:(0,25,39,52,66)}[n])
        return s,s
    if a in (0,1-N):return N//2,N//2
    lo=N//2 if t<=0 else max((N+1)//2, (5*N-max(0,(2*N+1-2*t)//3)+8)//9)
    if n>=5 and ((9<=N-t<=22) if n%3 else (13<=N-t<=26)):
        return lo,maximum(n)-1
    return lo,maximum(n)

def latin(m,i,j):
    """Idempotent square, with prolongation by an off-diagonal transversal."""
    if m==2:raise ValueError('There is no idempotent square of side two')
    d=m if m%2 else m-1
    if i==j:return i
    if i==d:i=(j-1)%d
    elif j==d:j=(i+1)%d
    elif d<m and j==(i+1)%d:return d
    return ((i+j)*((d+1)//2))%d

def thirds(n,a):
    cells={}
    for i,j in product(range(n),repeat=2):
        cells[i,j,(i+j)%n]=a+3*(n*i+j)
        cells[i,j,(i+j-1)%n]=(j-i)%3
    return cells

def affine(n,a):
    return {tuple(p):a*m+c for p,(m,c) in data('slopes')[str(n)]}

def incomplete(n,h,a):
    square,ones,twos=data('frame/'+('7b' if n==7 else str(n)))
    cells={}
    for x,y in product(range(n),repeat=2):
        if min(x,y)<n-h:
            cells[x,y,square[x][y]]=a+3*len(cells)
    for c,group in enumerate((ones,twos),1):
        for p in group:
            if tuple(p) in cells:raise ValueError('Overlapping positions')
            cells[tuple(p)]=c
    return cells

def frame(n,a):
    """The block construction, without optimizations for particular starts."""
    m,h=divmod(n,3)
    if not h:return thirds(n,a)
    if n==2:return dict(earlier.build(2,a)[0])
    if n in (4,5):return affine(n,a)
    if n in (7,8):
        cells=incomplete(n,2,a)
        for p,v in earlier.build(2,a+3*(n*n-4))[0]:
            cells[tuple(x+n-2 for x in p)]=v
        return cells
    pos=a
    cells={}
    for i,j in product(range(m),repeat=2):
        k=latin(m,i,j)
        if i!=j:
            tile,width=thirds(3,pos),9
        elif i:
            tile,width=incomplete(3+h,h,pos),9+6*h
        else:
            tile,width=affine(3+h,pos),(3+h)**2
        pos+=3*width
        for p,v in tile.items():
            q=tuple(3*(b if x<3 else m-1)+x for b,x in zip((i,j,k),p))
            if q in cells:raise ValueError('Blocks overlap')
            cells[q]=v
    if pos!=a+3*n*n:raise ValueError('Block widths do not sum correctly')
    return cells

def build(n,a):
    lo,hi=bounds(n,a)
    N=3*n*n
    t=max(a,1-N-a)
    sign=1 if t==a else -1
    if n==2:
        return earlier.build(2,a)[0]
    if n==3:
        r=(-t)%3 if -26<=t<=0 else 0
        cells={}
        for i,j in product(range(3),repeat=2):
            cells[i,j,(i+j)%3]=sign*(3*(3*i+j)+t+r)
            cells[i,j,(i+j+2)%3]=sign*((j+2-i)%3-r)
    elif n==4 and t<=39:
        cells={tuple(p):sign*v for p,v in data('four')[str(t)]}
    elif n==5 and t<=66:
        cells={tuple(p):sign*v for p,v in data('positive3/five' if t<=25 else 'five')[str(t)]}
    elif n>=6 and ((9<=N-t<=22) if n%3 else (13<=N-t<=26)):
        cells={p:sign*v for p,v in before(n,latin,N-t).items()}
    elif n>=6 and t==0:
        cells={p:sign*v for p,v in earlier.build(n,0)[0]}
    else:
        cells={p:sign*v for p,v in frame(n,t).items()}
    result=sorted((p,v) for p,v in cells.items() if v)
    if not lo<=len(result)<=hi:raise ValueError('Size outside the proved bounds')
    return result

def validate(n,a,entries):
    check(n,a,entries)
    lo,hi=bounds(n,a)
    if not lo<=len(entries)<=hi:raise ValueError('Outside the claimed bounds')

def test():
    count=queries=raw=0
    for m in [1,*range(3,45)]:
        target=set(range(m))
        for i in target:
            assert latin(m,i,i)==i
            assert {latin(m,i,j) for j in target}=={latin(m,j,i) for j in target}==target
    try:latin(2,0,1)
    except ValueError:pass
    else:raise AssertionError('size two accepted')
    for n in [*range(2,33),40,41,47,48,49,53,64,73,100,101,102]:
        N=3*n*n
        starts={-10**48,10**48,-2*N,-N,1-N,-N//2,-1,0,1,7,N-13,N-12,N-9,N-8,N}
        if 5<=n<=32:starts.update(range(N-27,N-7))
        starts|={1-N-a for a in starts}
        if n<=5:starts.update(range(-2*N-2,N+3))
        for a in sorted(starts):
            entries=build(n,a)
            validate(n,a,entries)
            count+=1
            queries+=N
            p,v=entries[0]
            try:validate(n,a,[(p,v+(1 if v>0 else -1)),*entries[1:]])
            except ValueError:pass
            else:raise AssertionError(('accepted corruption',n,a))
        for a in [-N,-2,0,1,N]:
            trial=sorted((p,v) for p,v in frame(n,a).items() if v)
            check(n,a,trial)
            assert len(trial)<=maximum(n)
            raw+=1
    for n in range(5,40):
        N=3*n*n
        for d in range(9,23) if n%3 else range(13,27):
            trial=sorted(before(n,latin,d).items())
            check(n,N-d,trial)
            assert len(trial)==maximum(n)-1
            if d!=22 or n%3==0:assert bounds(n,N-d)==(len(trial),len(trial))
    print('490 cycle constructions checked, including all label partitions.')
    print(f'{count} starts, {queries} line sums, {count} corruptions rejected, {raw} independent block cases.')
    assert len(build(5,53))==41 and len(build(5,52))==40
    assert len(build(4,39))==27 and len(build(4,38))==26
    assert len(build(14,580))==327
    for n,a in [(1,0),(0,4),(True,4),(2,1.5)]:
        try:build(n,a)
        except ValueError:pass
        else:raise AssertionError('invalid domain accepted')

if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('n',type=int)
    cli.add_argument('a',type=int)
    cli.add_argument('--check',type=Path)
    cli.add_argument('--summary',action='store_true')
    arg=cli.parse_args()
    n,a=arg.n,arg.a
    entries=build(n,a) if arg.check is None else json.loads(arg.check.read_text())
    check(n,a,entries)
    lo,hi=bounds(n,a)
    if arg.check is not None or arg.summary:
        print(json.dumps(dict(order=n,interval=[a,a+3*n*n-1],support=len(entries),lower=lo,
          upper=min(hi,len(entries)),attains_lower=(lo==len(entries)),sums_checked=3*n*n)))
    else:
        validate(n,a,entries)
        print(json.dumps(entries))
