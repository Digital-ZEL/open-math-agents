"""Recompute the finite induction bases, splits, signed cubes and scaled examples."""
from middle import seeds, middle, tier, depth, build, parameters, THREE
from verify import check, require, reject
from audit import sums
from pathlib import Path
import json


def rows(q,t,A):
    got = []
    for row in A:
        require(len(row)==6 and all(type(x) is int and x != 0 for x in row), "row")
        got.extend(row)
        got.extend(x+y for x,y in zip(row,row[1:]+row[:1]))
    require(sorted(got)==list(range(t,t+12*q)), f"row coverage at {q} {t}")


def base():
    table = seeds()
    keys = {(q,t) for q in range(2,13) for t in range(1-6*q,7) if t}
    require(set(table)==keys and len(table)==517, "base keys")
    for (q,t),A in table.items():
        rows(q,t,A)
    for t,R in THREE.items():
        rows(3,t,R)
    print(f"Checked {len(keys)} middle cases, {sum(12*q for q,t in keys)} marks and three extra initial cases.",flush=True)


def splits():
    count = 0
    for q in range(2,101):
        for t in range(2-12*q,7):
            if t:
                rows(q,t,middle(q,t))
                count += 1
    total = 0
    for q in range(3,301):
        expected = set()
        for d in range(5):
            w = 5**(d+1)
            S = (w-1)//4
            for m in range(3,q//S+1):
                if S*m <= q < S*m+w:
                    for t in range(3*m-2,3*m+1):
                        expected.add(t)
                        rows(q,t,tier(q,t,d))
                        total += 1
        require({t for t in range(7,3*q+1) if depth(q,t) is not None}==expected,"depth")
    print(f"Checked {count} recursive labelings and {total} tier labelings.",flush=True)


def cubes():
    cases = set()
    for n in range(4,102,2):
        q = (n//2)**2
        tests = {1-6*q,2-6*q,-3*q,-2,-1,0,1,2,3,4,5,6}
        if n<=16:
            tests.update(range(1-6*q,7))
        for t in tests:
            cases.add((n,t,1))
        for d in range(6):
            S = (5**(d+1)-1)//4
            for m in {q//S,max(3,q//S-3)}:
                if m>=3 and S*m<=q<S*m+4*S+1:
                    for t in (3*m-2,3*m):
                        cases.add((n,t,1))
    for n,t,w in [(50,-3711,1),(50,303,1),(50,688,125),(50,298,5),
                  (60,6,1),(60,450,1),(60,87,1),(100,48,1)]:
        cases.add((n,t,w))
    count = lines = 0
    for n,t,w in sorted(cases):
        N = 3*n*n
        for a in (t,1-N-t):
            info,cells = build(n,a,w)
            require(check(n,a,cells)==info["minimum"]==N//2,"dense")
            sparse = [[(x*n+y)*n+z,v] for (x,y,z),v in cells]
            require(sums(n,sparse)==list(range(a,a+N)),"sparse")
            if n==50:
                reject(n,a+1,cells)
                p,v = cells[0]
                reject(n,a,[[p,v+(1 if v>0 else -1)]]+cells[1:])
                path = Path(__file__).with_name(f"Cube-{n}-{a}.json")
                if path.exists():
                    require(json.loads(path.read_bytes())==cells,"saved cells")
            count += 1
            lines += N
    for args in [(3,0,1),(50,13,1),(50,303,2),(50,303,3),(50,-1,5),(50,6,125)]:
        try:
            parameters(*args)
        except ValueError:
            continue
        raise ValueError(f"accepted unsupported parameters {args}")
    print(f"Checked {count} signed arrays on 49 even sides, {lines} line sums per method.",flush=True)


if __name__=="__main__":
    base()
    splits()
    cubes()
