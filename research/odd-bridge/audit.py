"""Exhaustive finite checks and a second, dense line sum calculation."""
from concurrent.futures import ProcessPoolExecutor
from itertools import product
import argparse
from odd_bridge import choose, centers, construct, check, formula, parameters, require, verify_tiles


def dense(n,a,cells):
    grid = [0]*(n*n*n)
    for xyz,v in cells:
        x,y,z = xyz
        k = (x*n+y)*n+z
        require(not grid[k], "duplicate cell")
        grid[k] = v
    sums = []
    for i,j in product(range(n),repeat=2):
        k = i*n+j
        sums.extend((sum(grid[k::n*n]),sum(grid[i*n*n+j:(i+1)*n*n:n]),sum(grid[k*n:k*n+n])))
    N = 3*n*n
    t = max(a,1-N-a)
    R = max(0,(2*N+1-2*t)//3)
    require(max((N+1)//2+int(4*t==N+29),(5*N-R+8)//9)==len(cells), "ordinary lower bound")
    require(sorted(sums)==list(range(a,a+N)), "dense sums")


def attainable(n):
    r,k = parameters(n)
    return {p+6*u+14*v for p in centers(k) for v in range(r+1) for u in range(r-v+1)}


def check_plan(n):
    js = attainable(n)
    require({j for j in range(-2,max(js)+30) if choose(n,j) is not None}==js, "coverage")
    for j in js:
        p,u,v = choose(n,j)
        r,k = parameters(n)
        require(p in centers(k) and min(u,v)>=0 and u+v<=r and j==p+6*u+14*v, "bad plan")
    return js


def run(n):
    N = 3*n*n
    js = check_plan(n)
    if n>69:
        js = {0,6,14,max(js)}
    count = 0
    for j in sorted(js):
        first = (N+29)//4+27*j+int(j>0)
        stop = (N+81)//4+27*j+1
        for t in (first-1,stop):
            try:
                formula(n,t)
            except ValueError:
                continue
            raise ValueError("wrong interval endpoint")
        for t in range(first,stop):
            for a in (t,1-N-t):
                cells = construct(n,a)
                check(n,a,cells)
                dense(n,a,cells)
                count += 1
    return n,len(js),count,count*N


def negative_inputs():
    a = 1958
    cells = construct(51,a)
    p,v = cells[0]
    for t,row in [(a+1,cells),(a,cells[:-1]+[cells[0]]),(a,[[p,v+1]]+cells[1:]),
                  (a,[[p,0]]+cells[1:]),(a,[[[0,0,51],v]]+cells[1:]),(a,cells[:-1])]:
        try:
            check(51,t,row)
        except ValueError:
            continue
        raise ValueError("accepted invalid input")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    jobs = parser.parse_args().jobs
    print("Tile count",verify_tiles(),flush=True)
    negative_inputs()
    print("Six invalid inputs rejected.",flush=True)
    print("Band counts on odd sides 47 to 501:",sum(len(check_plan(n)) for n in range(47,502,2)),flush=True)
    sides = list(range(47,70,2))+[71,75,83,99,101,147]
    with ProcessPoolExecutor(jobs) as pool:
        rows = list(pool.map(run,sides))
    for n,b,c,k in rows:
        print(n,b,c,k)
    print("Totals for bands, signed arrays and sums per method:",*[sum(r[i] for r in rows) for i in (1,2,3)])
