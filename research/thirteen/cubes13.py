"""Build an optimal cube at sides 2 to 13. Optionally lift the given seed by an odd factor."""
from pathlib import Path
from functools import lru_cache
import argparse,json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'twelve'))
import cubes12 as prior

@lru_cache(None)
def rows(n):
    if n<13:return prior.rows(n)
    return dict(json.loads((HERE/'side13.json').read_text()))

def build(n,a):
    if type(n)==int and n==14 and type(a)==int and 472<=max(a,-587-a)<=485:
        t=max(a,-587-a)
        row=dict(json.loads((HERE/"band14.json").read_text()))[t]
        cells=[((i//196,i//14%14,i%14),v if t==a else -v) for i,v in row]
        prior.solve.prior.earlier.C.examples.check(n,a,cells)
        assert len(cells)==319
        return sorted(cells)
    if type(n)!=int or type(a)!=int or not 2<=n<=13:raise ValueError('Invalid side or start')
    if n<13:return prior.build(n,a)
    t=max(a,-506-a)
    if t>=499:cells=prior.solve.prior.earlier.build(n,a)
    else:cells=[((i//169,i//13%13,i%13),v if a==t else -v) for i,v in rows(n)[t]]
    prior.solve.prior.earlier.C.examples.check(n,a,cells)
    assert len(cells)==(253 if t<=0 else 255 if t==134 else max(254,282-max(0,(1024-2*t)//27)))
    return sorted(cells)

colors=prior.colors

def lift(n,a,m):
    if type(m)!=int or m<1 or m%2==0:raise ValueError('Use a positive odd factor')
    cells=build(n,a)
    if m==1:return n,a,cells
    N=3*n*n
    t=max(a,1-N-a)
    W=m*m
    h=W//2
    q=5*N-9*len(cells)
    if 2*len(cells)!=N and not (t>0 and 0<=q<=N-9 and W*(2*N+1-2*t-3*q)<27):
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
    args=p.parse_args()
    try:n,a,cells=lift(args.n,args.a,args.factor)
    except ValueError as exc:p.error(str(exc))
    print(json.dumps(dict(side=n,interval=[a,a+3*n*n-1],minimum=len(cells)) if args.summary else cells))
