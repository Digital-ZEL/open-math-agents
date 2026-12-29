"""Compare direct indexing with enumeration, including every line in selected cubes."""
from collections import defaultdict
from itertools import chain
import random
from theta import formula,geometry,select,SMALL,construct,require
from locate import ring_at,locate,difference_data


def check(n,a,sample,rng):
    lines = defaultdict(list)
    for p,w in construct(n,a):
        for axis in range(3):
            lines[axis,*p[:axis],*p[axis+1:]].append([p,w])
    require(len(lines)==3*n*n,"wrong line count")
    keys = list(lines)
    if sample:
        keys = rng.sample(keys,min(len(keys),sample))
    for key in keys:
        cells = lines[key]
        target = sum(w for p,w in cells)
        hit = locate(n,a,target)
        require(hit["axis"]=="xyz"[key[0]] and hit["fixed"]==list(key[1:])
                and hit["cells"]==cells,"wrong line")
    return len(keys)


def run():
    rng = random.Random(712362)
    rings = lines = huge = 0
    for n in range(5,156,2):
        if n in SMALL:
            continue
        info = formula(n,1)
        p = geometry(n)
        for j in range(info["q"]):
            block = ring_at(info,j)
            require(tuple(map(tuple,block))==p[38+6*j:44+6*j],"ring lookup")
            rings += 1
    print("Rings",rings,flush=True)
    for n in (5,17,29,41,49,57,59,63,67,83,99):
        q = (n*n-25)//4
        starts = [1,q+8,q+24,3*q+25]
        for i,t in enumerate(starts):
            a = t if i%2==0 else 1-3*n*n-t
            lines += check(n,a,0 if n<=29 or i==2 else 200,rng)
    for n in SMALL:
        lines += check(n,1,3,rng)
        lines += check(n,1-3*n*n-(3*n*n+25)//4,3,rng)
    print("Line comparisons",lines,flush=True)
    for n in [10**99+j for j in range(1,13,2)]:
        N = 3*n*n
        q = (n*n-25)//4
        for t in (1,q+1,q+2,q+23,q+24,q+25,3*q+24,3*q+25):
            for a in (t,1-N-t):
                for target in [a,a+N//3,a+N-1,*[a+rng.randrange(N) for _ in range(7)]]:
                    r = locate(n,a,target)
                    d = "xyz".index(r["axis"])
                    require(1<=len(r["cells"])<=2 and sum(w for p,w in r["cells"])==target,"wrong local sum")
                    for p,w in r["cells"]:
                        require(all(0<=x<n for x in p) and p[:d]+p[d+1:]==r["fixed"],"wrong projection")
                    huge += 1
    print("100-digit side queries",huge,flush=True)


if __name__=="__main__":
    run()
