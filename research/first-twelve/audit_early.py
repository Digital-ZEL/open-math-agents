"""Check symbolic labels, center incidences, all small tables and full signed inputs."""
from concurrent.futures import ProcessPoolExecutor
from argparse import ArgumentParser
from early import build, seeds, inspect, geometry_check, table
from staircase import check, require, construct, formula
from audit55 import dense


def verify_outer_tiles():
    from itertools import product
    import zero
    # Each cycle vertex needs a singleton line and its two neighbor lines.
    for n,rings in [(2,[zero.HEX]),(13,zero.load("tiles.json")["clusters"])]:
        lines = {}
        def projections(p):
            x,y,z = p
            return (0,y,z),(1,x,z),(2,x,y)
        require(len(rings)==(1 if n==2 else 42),"wrong number of cycles")
        for k,ring in enumerate(rings):
            require(len(ring)==6,"hexagon length")
            for i,p in enumerate(ring):
                for line in projections(p):
                    lines.setdefault(line,set()).add((k,i))
        require(set(lines)=={(d,x,y) for d,x,y in product(range(3),range(n),range(n))
                             if n==2 or x!=12 or y!=12},"tile projections")
        for k,ring in enumerate(rings):
            for i,p in enumerate(ring):
                actual = {frozenset(lines[line]) for line in projections(p)}
                expect = {frozenset([(k,i),(k,(i+t)%6)]) for t in (-1,0,1)}
                require(actual==expect,"tile adjacency")


def run(n):
    for t in range(1,13):
        positive = list(build(n,t))
        require(all(v>0 for _,v in positive),"nonpositive weight")
        for a in [t,1-3*n*n-t]:
            cells = [[list(p),v if t==a else -v] for p,v in positive]
            check(n,a,cells)
            dense(n,a,cells)
            if n!=55:
                require(cells==construct(n,a),"CLI mismatch")
    return 24,72*n*n


if __name__=="__main__":
    p = ArgumentParser(description=__doc__)
    p.add_argument("--jobs",type=int,default=1)
    args = p.parse_args()
    require(set(seeds())=={(j,t) for j in range(6) for t in range(1,13)}, "seed domain")
    require(set(table())=={str(n) for n in [5,7,9,*range(25,46,2)]},"small domain")
    require(all(len(rows)==12 for rows in table().values()),"small row count")
    count = sum(inspect(j,t,*data) for (j,t),data in seeds().items())
    verify_outer_tiles()
    print(geometry_check(),"centers,",len(seeds()),"seeds,",count,"symbolic marks.",flush=True)
    for n,a in [(3,1),(5,13),(47,13),(99,13),(5,0),(6,1),(7,False),(7.0,1),(57,-9759)]:
        try:
            formula(n,a)
        except ValueError:
            continue
        raise ValueError((n,a))
    sides = [*range(5,152,2),163,175,185,197,201,223]
    with ProcessPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(run,sides))
    print("Checked",len(sides),"sides,",sum(x for x,_ in rows),"signed arrays,",sum(y for _,y in rows),"sums by each method.")
