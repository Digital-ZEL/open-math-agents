"""Replay both signs with sparse projections and independent dense slices."""
from argparse import ArgumentParser
from concurrent.futures import ProcessPoolExecutor
from itertools import product
from staircase import construct, check, require, formula, verify_tiles, paths
try:
    import numpy as np
except ImportError:
    np = None


def lower(n, a):
    N = 3*n*n
    t = max(a, 1-N-a)
    if t <= 0:
        return N//2
    B = max(0, (2*N+1-2*t)//3)
    return max((N+1)//2+int(4*t == N+29), (5*N-B+8)//9)


def dense(n, a, cells):
    N = 3*n*n
    if np is not None and abs(a) < 10**12 and all(abs(w) < 10**14 for p,w in cells):
        grid = np.zeros((n,n,n), dtype=np.int64)
        for p,w in cells:
            grid[tuple(p)] = w
        sums = np.concatenate([grid.sum(axis=d).ravel() for d in range(3)])
        require(np.array_equal(np.sort(sums), np.arange(a,a+N)), "dense sums")
    else:
        grid = [0]*(n*n*n)
        for (x,y,z),w in cells:
            grid[(x*n+y)*n+z] = w
        sums = []
        for i,j in product(range(n),repeat=2):
            k = i*n+j
            sums.extend((sum(grid[k::n*n]),sum(grid[i*n*n+j:(i+1)*n*n:n]),sum(grid[k*n:k*n+n])))
        require(sorted(sums) == list(range(a,a+N)), "dense sums")
    require(len(cells) == lower(n,a), "lower bound")


def run(task):
    n, values = task
    N = 3*n*n
    for t in values:
        for a in (t,1-N-t):
            cells = construct(n,a)
            check(n,a,cells)
            dense(n,a,cells)
            if 1 <= t <= (N+25)//4:
                points,_ = paths(n)
                require(all(tuple(p)==r and (w>0)==(t==a)
                            for (p,w),r in zip(cells,points,strict=True)), "path support or sign")
    return 2*len(values), 2*len(values)*N


def reject(n):
    t = (3*n*n+25)//4
    cells = construct(n,t)
    p,v = cells[0]
    for a,row in [(t-1,cells),(t,cells[:-1]+[cells[0]]),(t,[[p,v+1]]+cells[1:]),
                  (t,[[p,0]]+cells[1:]),(t,[[[0,0,n],v]]+cells[1:]),(t,cells[:-1])]:
        try:
            check(n,a,row)
        except ValueError:
            continue
        raise ValueError("accepted invalid array")
    for m,a in ((57,2000),(67,3000),(60,0),(n,True),(float(n),0)):
        try:
            formula(m,a)
        except ValueError:
            continue
        raise ValueError("accepted invalid request")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--sides",type=int,nargs="+",default=[59,61,63,65])
    parser.add_argument("--part",choices=["path","rest","all"],default="all")
    args = parser.parse_args()
    print("Verified",verify_tiles(),"tiles.",flush=True)
    for n in args.sides:
        N = 3*n*n
        L = (N+29)//4
        tail = N-(12 if n%3==0 else 8)
        values = []
        if args.part != "rest":
            reject(n)
            values.extend(range(1,L))
        if args.part != "path":
            values.extend(range(-(N//2),1))
            values.extend(range(L,tail+2))
            values.append(10**40)
        tasks = [(n,values[i:i+256]) for i in range(0,len(values),256)]
        with ProcessPoolExecutor(args.jobs) as pool:
            rows = list(pool.map(run,tasks))
        print(n,args.part,sum(k for k,_ in rows),"arrays",sum(v for _,v in rows),"sums per method",flush=True)
