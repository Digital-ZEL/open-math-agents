"""Build an optimal cube at sides 2 to 22. Optionally lift the given seed by an odd factor."""
from pathlib import Path
from functools import lru_cache
import argparse,json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'eighteen'))
import cubes18 as prior

@lru_cache(None)
def rows(n):
    if n<19:return prior.rows(n)
    return dict(json.loads((HERE/f'side{n}.json').read_text()))

def build(n,a):
    if type(n)!=int or type(a)!=int or not 2<=n<=22:raise ValueError('Invalid side or start')
    if n<19:return prior.build(n,a)
    t=max(a,1-3*n*n-a)
    if t>={19:1075,20:1192,21:1311,22:1444}[n]:cells=prior.prior.prior.prior.prior.prior.prior.solve.prior.earlier.build(n,a)
    else:cells=[((i//(n*n),i//n%n,i%n),v if a==t else -v) for i,v in rows(n)[t]]
    prior.prior.prior.prior.prior.prior.prior.solve.prior.earlier.C.examples.check(n,a,cells)
    if n==22:assert len(cells)==max(726,807-max(0,(2914-2*t)//27))
    elif n==21:assert len(cells)==(661 if t<=0 else 663 if t==338 else max(662,735-max(0,(2647-2*t)//27)))
    elif n==20:assert len(cells)==max(600,667-max(0,(2410-2*t)//27))
    else:assert len(cells)==(541 if t<=0 else 543 if t==278 else max(542,602-max(0,(2176-2*t)//27)))
    return sorted(cells)

colors=prior.colors

def lift(n,a,m,*,allow_upper=False):
    if type(m)!=int or m<1 or m%2==0:raise ValueError('Use a positive odd factor')
    cells=build(n,a)
    if m==1:return n,a,cells
    N=3*n*n
    t=max(a,1-N-a)
    W=m*m
    h=W//2
    q=5*N-9*len(cells)
    if not allow_upper and 2*len(cells)!=N and not (t>0 and 0<=q<=N-9 and W*(2*N+1-2*t-3*q)<27):
        raise ValueError('Minimum not certified by this lift')
    col=colors(n,cells)
    out=[]
    for i in range(W):
        u,v=divmod(i,m)
        A=i-h
        B=i if i<=h else i-W
        d=(A,B,-A-B,0)
        for p,b in cells:
            x,y,z=p
            out.append(((m*x+u,m*y+v,m*z+(u+v)%m),W*b+d[col.get(p,3)]))
    return n*m,W*a-h,sorted(out)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int)
    p.add_argument('a',type=int)
    p.add_argument('--factor',type=int,default=1)
    p.add_argument('--summary',action='store_true')
    p.add_argument('--upper',action='store_true',help='Allow a nonoptimal lift and report only an upper bound')
    args=p.parse_args()
    try:n,a,cells=lift(args.n,args.a,args.factor,allow_upper=args.upper)
    except ValueError as exc:p.error(str(exc))
    info=dict(side=n,interval=[a,a+3*n*n-1])
    info['upper_bound' if args.upper else 'minimum']=len(cells)
    print(json.dumps(info if args.summary else cells))
