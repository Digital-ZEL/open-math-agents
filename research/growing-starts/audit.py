"""Check the layout, fixed coefficients, signed arrays, and failure cases."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from itertools import product
from two_rows import TILES,HEX,CYCLES,check,construct,formula,fixed,require


def lines(p):
    x,y,z = p
    return (0,y,z),(1,x,z),(2,x,y)


def tiles():
    for n,rings in [(2,[HEX]),(13,TILES["cluster"]),(17,TILES["center"])]:
        incidence = {}
        shape = [22,15]+[6]*66 if n==17 else [6]*(42 if n==13 else 1)
        require(list(map(len,rings))==shape,"shape")
        for k,ring in enumerate(rings):
            for i,p in enumerate(ring):
                for line in lines(p):
                    incidence.setdefault(line,set()).add((k,i))
        missing = {2:set(),13:{(i,12,12) for i in range(3)},17:{(0,12,12)}}[n]
        require(set(incidence)==set(product(range(3),range(n),range(n)))-missing,"projections")
        for k,ring in enumerate(rings):
            for i,p in enumerate(ring):
                actual = {frozenset(incidence[g]) for g in lines(p)}
                expected = {frozenset([(k,i),(k,(i+j)%len(ring))]) for j in (-1,0,1)}
                require(actual==expected,"adjacency")
    hole,y,z = lines((13,12,12))
    require(hole not in incidence and {frozenset(incidence[g]) for g in (y,z)}==
            {frozenset([(1,i),(1,i+1)]) for i in (7,12)},"insertion")


def fixed_check():
    def coeff(x):
        return x,fixed(x,1,0)-x,fixed(x,0,1)-x
    marks = []
    for k,row in enumerate(CYCLES):
        for i,(x,y) in enumerate(zip(row,row[1:]+row[:1])):
            extra = (7,0,1) if k==1 and i in (7,12) else (0,0,0)
            marks.append(coeff(x))
            marks.append(tuple(a+b+c for a,b,c in zip(coeff(x),coeff(y),extra)))
    require(sorted(marks)==[coeff(z) for z in range(8,82)],"fixed coefficients")


def dense(n,a,cells):
    grid = [0]*(n**3)
    for (x,y,z),w in cells:
        i = (x*n+y)*n+z
        require(not grid[i] and (w>0)==(a>0),"sign or repeated cell")
        grid[i] = w
    sums = []
    for x,y in product(range(n),repeat=2):
        k = n*x+y
        sums.extend((sum(grid[k::n*n]),sum(grid[x*n*n+y:(x+1)*n*n:n]),sum(grid[k*n:k*n+n])))
    require(2*len(cells)==3*n*n+1,"incidence minimum")
    require(sorted(sums)==list(range(a,a+3*n*n)),"dense sums")


def run(job):
    n,ts = job
    for t in ts:
        for a in (t,1-3*n*n-t):
            cells = construct(n,a)
            check(n,a,cells)
            dense(n,a,cells)
    return 2*len(ts),6*n*n*len(ts)


def reject():
    for n,t in ((29,7),(54,13),(63,13),(65,6),(65,1058),(65,-13732),(65,True),(65.0,7)):
        try:
            formula(n,t)
        except ValueError:
            continue
        raise ValueError("bad domain accepted")
    c = construct(65,1057)
    p,w = c[0]
    for t,row in [(1056,c),(1057,c[:-1]),(1057,c[:-1]+[c[0]]),(1057,[[p,0]]+c[1:]),
                  (1057,[[p,w+1]]+c[1:]),(1057,[[[65,0,0],w]]+c[1:])]:
        try:
            check(65,t,row)
        except ValueError:
            continue
        raise ValueError("bad witness accepted")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    args = parser.parse_args()
    tiles()
    fixed_check()
    reject()
    print("Verified three tiles, 74 affine coefficients and 14 negative tests.",flush=True)
    jobs = []
    sides = [17,53,65,77,89,101,*range(113,222,12)]
    for n in sides:
        end = (n*n+3)//4
        ts = list(range(7,end+1)) if n<=101 else [7,8,12,13,end//2,end-1,end]
        jobs.extend((n,ts[i:i+96]) for i in range(0,len(ts),96))
    with ProcessPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(run,jobs))
    print("Checked",len(sides),"sides,",sum(r[0] for r in rows),"signed arrays,",
          sum(r[1] for r in rows),"sums by each method.")
