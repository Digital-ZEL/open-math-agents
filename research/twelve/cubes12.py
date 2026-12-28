"""Build an optimal cube at sides 2 to 12. Optionally lift the given seed by an odd factor."""
from pathlib import Path
from functools import lru_cache
import argparse,json,sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'sides-10-11'))
import solve

@lru_cache(None)
def rows(n):
    if n<12:return solve.rows(n)
    return dict(json.loads((HERE/'side12.json').read_text()))

def build(n,a):
    if type(n)!=int or type(a)!=int or not 2<=n<=12:raise ValueError('Invalid side or start')
    if n<12:return solve.build(n,a)
    t=max(a,-431-a)
    if t>=420:cells=solve.prior.earlier.build(n,a)
    else:cells=[((i//144,i//12%12,i%12),v if a==t else -v) for i,v in rows(n)[t]]
    solve.prior.earlier.C.examples.check(n,a,cells)
    assert len(cells)==max(216,240-max(0,(865-2*t)//27))
    return sorted(cells)

def colors(n,cells):
    lines={}
    for p,_ in cells:
        for j in range(3):lines.setdefault((j,p[:j]+p[j+1:]),[]).append(p)
    visible={r[0] for r in lines.values() if len(r)==1}
    adj={p:set() for p in visible}
    if len(lines)!=3*n*n:raise ValueError('Missing line')
    for r in lines.values():
        if len(r)>2 or visible.isdisjoint(r):raise ValueError('Unsupported line geometry')
        if len(r)==2 and all(p in visible for p in r):
            x,y=r
            adj[x].add(y)
            adj[y].add(x)
    out={}
    for p in sorted(adj):
        assert len(adj[p])<=2
        out[p]=min({0,1,2}-{out.get(q) for q in adj[p]})
    return out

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
