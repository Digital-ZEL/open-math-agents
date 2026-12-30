from adaptive import *
from regular import M,mask,perm
from verify import combinations,induced,P
short=[mask(t) for t in combinations(V,3) if not induced(t)]
fix=[p for p in P if p[0]==0]
actions=[{x:perm(p,x) for x in M+short} for p in fix]
def canonical(rows):
    return min(tuple(a[rows[i]] for i in p) for a in actions for p in fix)
def generate51():
    # Place both deficient indices at zero by independent translations.
    options=[short]+[M]*12
    legal=[]
    for i,choices in enumerate(options):
        level=[]
        for j,cols in enumerate(options):
            d={}
            for c in cols:
                prev=c%2**i
                bit=(c>>i)&1
                if (prev,bit) not in d:
                    d[prev,bit]=sum(1<<k for k,x in enumerate(choices) if (x>>j)&1==bit)
            level.append({p:d.get((p,0),0)|d.get((p,1),0) for p,b in d})
        legal.append(level)
    def rec(rows,cols):
        i=len(rows)
        if i==13:
            if tuple(rows)==canonical(rows):yield tuple(rows)
            return
        ok=(1<<len(options[i]))-1
        for j,d in enumerate(legal[i]):
            ok&=d.get(cols[j],0)
            if not ok:return
        while ok:
            b=ok&-ok
            ok-=b
            x=options[i][b.bit_length()-1]
            if i==0 and any(a[x]<x for a in actions):continue
            yield from rec(rows+[x],[z|(((x>>j)&1)<<i) for j,z in enumerate(cols)])
    yield from rec([], [0]*13)
def measure(r):
    pairs=tuple((i,j) for i in V for j in V if r[i]>>j&1)
    pi,d=responses(pairs)
    return 52*len(pairs)-d
if __name__=='__main__':
    rows=list(generate51())
    print('types',len(rows),flush=True)
    from multiprocessing import Pool
    with Pool(6) as pool:costs=pool.map(measure,rows)
    print(min(costs),max(costs),sum(c>1556 for c in costs),flush=True)

