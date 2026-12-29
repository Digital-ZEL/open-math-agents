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


def arithmetic():
    cases = 0
    for n in range(51,502,2):
        N = 3*n*n
        L = (N+29)//4
        f,h = divmod(n,6)
        J = (h+2)*f+h//2
        last = 6*int(h!=3)+18*(3*f*(f-1)+f-1)
        require((N-27)//2-18*J==last,"junction")
        for b in range(2):
            for j in range(J):
                p = plan(n,b,j)
                require(j==p["p"]+p["partial"]+2*p["three"]+3*p["empty"],"drop count")
                for i in (max(b*14,int(j>0)),13+14*b):
                    t = L+27*j+i
                    v = formula(n,t)
                    require((v["b"],v["j"],v["plan"])==(b,j,p),"band membership")
                    require(v["minimum"]==lower(n,t)==lower(n,1-N-t),"endpoint lower bound")
                cases += 1
        for j,b in [(0,0),(1,1)]:
            p = plan(n,b,j)
            r,g = p["r"],p["g"]
            blocks = [x for _,x in crossing(r,g)]
            for d in range(3):
                pairs = [row[:d]+row[d+1:] for row in blocks]
                expected = {(i,k) for i,k in product(range(2*r+g),repeat=2)
                            if min(i,k)<2*r and (max(i,k)>=2*r or (i-k)%r)}
                require(len(pairs)==len(expected) and set(pairs)==expected,"cross projections")
    return cases


def starts(n):
    N = 3*n*n
    L = (N+29)//4
    f,h = divmod(n,6)
    J = (h+2)*f+h//2
    tail = N-(8 if n%3 else 12)
    if n in (51,53):
        return [*range(-(N//2),tail+1),tail+1,10**35]
    ts = {0,-1,-(N//2),10**35,*range(tail-55,tail+2)}
    if n<=63:
        ts.update(range(L,L+27*J+28))
    else:
        for j in (0,1,2,3,4,J//2,J-1,J):
            ts.update(L+27*j+i for i in (1,2,3,13,14,15,16,27))
        ts.add(L)
    return sorted(ts)


def run(job):
    n,values = job
    N = 3*n*n
    for t in values:
        for a in (t,1-N-t):
            cells = construct(n,a)
            check(n,a,cells)
            dense(n,a,cells)
    return n,len(values)*2,len(values)*2*N


def reject():
    cells = construct(51,2013)
    p,v = cells[0]
    for t,row in [(2014,cells),(2013,cells[:-1]+[cells[0]]),(2013,[[p,v+1]]+cells[1:]),
                  (2013,[[p,0]]+cells[1:]),(2013,[[[0,0,51],v]]+cells[1:]),(2013,cells[:-1])]:
        try:
            check(51,t,row)
        except ValueError:
            continue
        raise ValueError("accepted invalid input")
    for n,a in ((55,1),(55,2275),(50,0),(52,4000),(51,True),(51.0,3000)):
        try:
            formula(n,a)
        except ValueError:
            continue
        raise ValueError("accepted outside domain")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--part",choices=["51","53","others","all"],default="all")
    args = parser.parse_args()
    print("Verified",verify_tiles(),"tiles.",flush=True)
    reject()
    print("Rejected twelve invalid cases.",flush=True)
    if args.part in ("others","all"):
        print("Checked",arithmetic(),"new band allocations through side 501.",flush=True)
    sides = [51,53,55,57,59,61,63,65,67,69,71,73,75,83,99,101,147]
    if args.part in ("51","53"):
        sides = [int(args.part)]
    if args.part=="others":
        sides = sides[2:]
    tasks = []
    for n in sides:
        values = starts(n)
        tasks.extend((n,values[k:k+256]) for k in range(0,len(values),256))
    with ProcessPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(run,tasks))
    for n in sides:
        print(n,*[sum(row[k] for row in rows if row[0]==n) for k in (1,2)])
    print("Signed arrays and sums per method:",*[sum(row[k] for row in rows) for k in (1,2)])
