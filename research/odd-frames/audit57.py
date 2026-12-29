"""Sparse counters, independent dense slicing and incidence lower bounds."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from itertools import product
from staircase import check, construct, formula, plan, require, verify_tiles, crossing


def lower(n,a):
    N = 3*n*n
    t = max(a,1-N-a)
    if t<=0:
        return N//2
    B = max(0,(2*N+1-2*t)//3)
    return max((N+1)//2+int(4*t==N+29),(5*N-B+8)//9)


def dense(n,a,cells):
    grid = [0]*(n*n*n)
    for xyz,v in cells:
        x,y,z = xyz
        k = (x*n+y)*n+z
        require(not grid[k],"duplicate cell")
        grid[k] = v
    sums = []
    for i,j in product(range(n),repeat=2):
        k = i*n+j
        sums.extend((sum(grid[k::n*n]),sum(grid[i*n*n+j:(i+1)*n*n:n]),sum(grid[k*n:k*n+n])))
    require(len(cells)==lower(n,a),"incidence bound")
    require(sorted(sums)==list(range(a,a+3*n*n)),"dense sums")


def run(job):
    n,values = job
    N = 3*n*n
    for t in values:
        for a in (t,1-N-t):
            cells = construct(n,a)
            if 1<=t<=2443:
                require(all((w>0)==(a>0) for p,w in cells),"path weight sign")
            check(n,a,cells)
            dense(n,a,cells)
    return n,len(values)*2,len(values)*2*N


def reject():
    cells = construct(57,2443)
    p,v = cells[0]
    for t,row in [(2442,cells),(2443,cells[:-1]+[cells[0]]),(2443,[[p,v+1]]+cells[1:]),
                  (2443,[[p,0]]+cells[1:]),(2443,[[[0,0,57],v]]+cells[1:]),(2443,cells[:-1])]:
        try:
            check(57,t,row)
        except ValueError:
            continue
        raise ValueError("accepted invalid input")
    for n,a in ((59,2439),(59,2400),(50,0),(52,4000),(51,True),(51.0,3000)):
        try:
            formula(n,a)
        except ValueError:
            continue
        raise ValueError("accepted outside domain")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    args = parser.parse_args()
    print("Verified",verify_tiles(),"tiles.",flush=True)
    reject()
    print("Rejected twelve invalid cases.",flush=True)
    ts = [*range(-4873,9737),10**40]
    tasks = [(57,ts[k:k+256]) for k in range(0,len(ts),256)]
    with ProcessPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(run,tasks))
    print("Checked",sum(r[1] for r in rows),"signed arrays and",sum(r[2] for r in rows),"sums by each method.")
