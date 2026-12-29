"""Cross-check both directions against full enumeration and one another."""
from collections import defaultdict
from random import Random
from access import cell_at,line_at
from locate import locate
from theta import construct,require,SMALL


def run():
    rng = Random(9471)
    lines = cells = wide = 0
    for n in range(5,116,2):
        N = 3*n*n
        t = rng.randint(1,(N+25)//4)
        a = rng.choice([t,1-N-t])
        entries = construct(n,a)
        index = defaultdict(list)
        for p,w in entries:
            for d in range(3):
                index[d,*p[:d],*p[d+1:]].append([p,w])
        require(len(index)==N,"missing line")
        for (d,x,y),row in index.items():
            hit = line_at(n,a,"xyz"[d],[x,y])
            require(hit["cells"]==row and hit["line_sum"]==sum(w for p,w in row),"forward line")
            lines += 1
        actual = {tuple(p):w for p,w in entries}
        for p in [*[p for p,w in rng.sample(entries,min(len(entries),100))],
                  *[[rng.randrange(n) for _ in range(3)] for _ in range(200)]]:
            require(cell_at(n,a,p)==actual.get(tuple(p),0),"cell value")
            cells += 1
    print("Enumerated lines",lines,"cell checks",cells,flush=True)
    for exponent in [3,7,30,99,400]:
        for n in range(10**exponent+1,10**exponent+13,2):
            N = 3*n*n
            q = (n*n-25)//4
            for t in [1,q+1,q+12,q+24,q+25,3*q+24,3*q+25]:
                for a in [t,1-N-t]:
                    for j in range(20):
                        if j%2:
                            z = rng.randrange(a,a+N)
                            back = locate(n,a,z)
                            hit = line_at(n,a,back["axis"],back["fixed"])
                        else:
                            x,y = [rng.choice([rng.randrange(n),n-rng.randint(1,32)]) for _ in range(2)]
                            hit = line_at(n,a,rng.choice("xyz"),[x,y])
                            back = locate(n,a,hit["line_sum"])
                        require(all(v==back[k] for k,v in hit.items()),"round trip")
                        wide += 1
    print("Round trips up to 401 digits",wide)


if __name__=="__main__":
    run()
