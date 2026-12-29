"""Independent geometry, symbolic coefficients, dense and sparse numerical checks."""
import argparse
from collections import Counter,defaultdict
from concurrent.futures import ProcessPoolExecutor
from itertools import product
from theta import data,tiles,construct,check,plan,formula,require,SMALL,select,HEX
from affine_identity import affine_identity,verify
from affine_fit import affine_fit, observe
from endpoint_check import endpoint_check
import staircase
try:
    import numpy as np
except ImportError:
    np = None


def lines(p):
    x,y,z = p
    return (0,y,z),(1,x,z),(2,x,y)


def incidence(n,ps,h=0):
    D = defaultdict(list)
    for i,p in enumerate(ps):
        require(len(p)==3 and all(type(x) is int and 0<=x<n for x in p),"bad point")
        for t in lines(p):
            D[t].append(i)
    require(len(set(map(tuple,ps)))==len(ps),"duplicate point")
    wanted = {(d,i,j) for d,i,j in product(range(3),range(n),range(n)) if min(i,j)<n-h}
    require(set(D)==wanted,"projection mismatch")
    return Counter(tuple(v) for v in D.values())


def check_tiles():
    for key,rings in [("2-0",[HEX]),*tiles().items()]:
        m,h = map(int,key.split("-"))
        require(len(rings)*4==m*(m+2*h) and all(len(x)==6 for x in rings),"frame size")
        inv = incidence(m+h,[p for r in rings for p in r],h)
        want = Counter()
        for i in range(6*len(rings)):
            want[i,] += 1
            want[tuple(sorted([i,i-5 if i%6==5 else i+1]))] += 1
        require(inv==want,"incorrect hexagon neighbors in "+key)
    pts = data()["points"]
    require(len(pts)==38,"core size")
    actual = incidence(5,pts)
    want = Counter((i,) for i in range(2,38))
    for a,b in [(2,6),(6,14),(14,38)]:
        path = [0,*range(a,b),1]
        for i,j in zip(path,path[1:]):
            want[tuple(sorted((i,j)))] += 1
    require(actual==want,"theta graph")
    return list(actual.elements())


def add(vecs):
    return [sum(v) for v in zip(*vecs,strict=True)]


def job(seed,core):
    rows = []
    for pair in core:
        base = add([seed["core"][i] for i in pair])
        rows.append(dict(first=base,count=[1,0,0],step=1))
    for side,ring in enumerate(seed["rows"]):
        require(len(ring)==6,"ring length")
        count = [0,1-side,side]
        for i,entry in enumerate(ring):
            pair = add([entry,ring[(i+1)%6]])
            for mark in [entry,pair]:
                rows.append(dict(first=mark[:3],count=count,step=mark[3]))
    return dict(parameters=2,left=rows,right=[dict(first=seed["start"],step=1,count=[75,12,12])])


def symbolic():
    core = check_tiles()
    require(len(data()["seeds"])==25,"seed count")
    for t,seed in enumerate(data()["seeds"],1):
        start = [t,0 if t==1 else 1 if t<24 else 3,1]
        require(seed["start"]==start and len(seed["core"])==38,"first sum")
        require(all(k>0 and a>=0 and b>=0 for k,a,b in seed["core"]),"positive core")
        for j,row in enumerate(seed["rows"]):
            for k,a,b,s in row:
                # Put the corresponding count equal to i+1+slack.
                require(a>=0 and b>=0 and k+(a,b)[j]>0 and (a,b)[j]+s>=0,"positivity")
        args = job(seed,core)
        result = affine_identity(**args)
        require(result["equal"] and verify(**args,claim=result),"affine identity")
        alt = endpoint_check(**args)
        samples = [observe(args,p) for p in ([2,1],[0,0],[2,4],[13,7])]
        fit = affine_fit(samples)
        require(alt["equal"] and fit["model"]==args and fit["decision"]==result,"independent check")
        print(t,result["probe"]["parameters"],len(args["left"]),result["squared_error"],flush=True)
    for q in [*range(60),100,999,10**50]:
        for t in (range(1,3*q+26) if q<1000 else [1,q+1,q+2,q+23,q+24,q+25,3*q+24,3*q+25]):
            k,u,v = select(q,t)
            a,b,c = data()["seeds"][k-1]["start"]
            require(u>=0 and v>=0 and u+v==q and a+b*u+c*v==t,"selection")
    print("Checked all 25 families, the common core, 13 frames and the box.",flush=True)


def dense(n,a,cells):
    N = 3*n*n
    if np is not None and abs(a)<10**12 and all(abs(w)<10**14 for p,w in cells) and n<=300:
        grid = np.zeros((n,n,n),dtype=np.int64)
        for p,w in cells:
            grid[tuple(p)] = w
        sums = np.concatenate([grid.sum(axis=d).ravel() for d in range(3)])
        require(np.array_equal(np.sort(sums),np.arange(a,a+N)),"dense line sums")
    else:
        grid = [0]*(n**3)
        for (x,y,z),w in cells:
            grid[(x*n+y)*n+z] = w
        sums = []
        for i,j in product(range(n),repeat=2):
            k = i*n+j
            sums.extend((sum(grid[k::n*n]),sum(grid[i*n*n+j:(i+1)*n*n:n]),sum(grid[k*n:k*n+n])))
        require(sorted(sums)==list(range(a,a+N)),"exact dense sums")


def lower(n,a):
    N = 3*n*n
    t = max(a,1-N-a)
    if t<=0:
        return N//2
    B = max(0,(2*N+1-2*t)//3)
    return max((N+1)//2+int(4*t==N+29),(5*N-B+8)//9)


def run(task):
    n,values,mode = task
    N = 3*n*n
    L = (N+29)//4
    fixed = [p for p,w in construct(n,1)]
    for t in values:
        for a in (t,1-N-t):
            if mode=="outside":
                cells = staircase.construct(n,a)
                staircase.check(n,a,cells)
            else:
                cells = construct(n,a)
                check(n,a,cells)
                require(fixed==[p for p,w in cells] and 1<=t<L,"common positions")
            require(len(cells)==lower(n,a),"minimum")
            dense(n,a,cells)
    return 2*len(values),2*len(values)*N


def examples(n,mode):
    N = 3*n*n
    L = (N+29)//4
    q = (n*n-25)//4
    if mode=="plateau":
        return list(range(1,L))
    if mode=="sample":
        return sorted({t for t in (1,2,q//2,q,q+1,*range(q+2,q+28),2*q+24,2*q+25,L-2,L-1) if 1<=t<L})
    require(n>=51,"outside requires n >= 51")
    cap = N-(8 if n%3 else 12)
    f,h = divmod(n,6)
    J = (h+2)*f+h//2
    starts = {-(N//2),-(N//4),-1,0,1,L-1,10**40}
    for x in (L,L+14,L+28,L+41,L+27*J,L+27*J+14,cap-27,cap):
        starts.update(range(x-2,x+3))
    return sorted(starts)


if __name__=="__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("mode",choices=["plateau","sample","outside","symbolic"])
    p.add_argument("--jobs",type=int,default=1)
    p.add_argument("--sides",type=int,nargs="+")
    opt = p.parse_args()
    if opt.mode=="symbolic":
        symbolic()
    else:
        defaults = dict(plateau=range(5,82,2),sample=range(83,128,2),outside=range(51,114,2))
        ns = opt.sides or defaults[opt.mode]
        rows = []
        with ProcessPoolExecutor(opt.jobs) as pool:
            for n in ns:
                ts = examples(n,opt.mode)
                futures = [pool.submit(run,(n,ts[i:i+256],opt.mode)) for i in range(0,len(ts),256)]
                rows.append((n,futures))
            count = total = 0
            for n,futures in rows:
                results = [f.result() for f in futures]
                a,b = map(sum,zip(*results))
                print(n,plan(n)["method"],a,b,flush=True)
                count += a
                total += b
            print(opt.mode,"arrays",count,"sums per method",total,flush=True)
