"""Return a minimum-support cube for any integer first sum on sides 2 through 9."""
from functools import lru_cache
from pathlib import Path
import argparse,json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'dense'))
import expand as earlier

@lru_cache(None)
def rows(n):
    return dict(json.loads((HERE/f'side{n}.json').read_text()))

def minimum(n,a):
    if type(n)!=int or type(a)!=int or not 2<=n<=9:
        raise ValueError('Use an integer side 2 through 9 and an integer start.')
    if n<=5:
        return earlier.C.examples.bounds(n,a)[0]
    N=3*n*n
    t=max(a,1-N-a)
    if t<=0:return N//2
    k=max(0,(2*(N-t)+(10 if n%3 else 1))//27)
    base=max((N+1)//2,(5*n*n+2)//3-k)
    return base+int(n%2==1 and 4*t==N+29)

def build(n,a):
    s=minimum(n,a)
    t=max(a,1-3*n*n-a)
    if n<=5:cells=earlier.C.examples.build(n,a)
    elif t in rows(n):
        cells=[((i//(n*n),i//n%n,i%n),v if t==a else -v) for i,v in rows(n)[t]]
    else:cells=earlier.build(n,a)
    earlier.C.examples.check(n,a,cells)
    if len(cells)!=s:raise ValueError('Wrong support')
    return sorted(cells)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int)
    p.add_argument('a',type=int)
    p.add_argument('--summary',action='store_true')
    args=p.parse_args()
    n,a=args.n,args.a
    try:cells=build(n,a)
    except ValueError as exc:p.error(str(exc))
    print(json.dumps(dict(side=n,interval=[a,a+3*n*n-1],minimum=len(cells),lines_checked=3*n*n) if args.summary else cells))
