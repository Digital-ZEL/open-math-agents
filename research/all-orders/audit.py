"""Check finite tiles, symbolic label certificates and assembled constructions."""
from collections import Counter,defaultdict
from itertools import product
import odd
from validate import verify,read

def geometry(rows,n,hole,lengths):
    rows=list(rows)
    assert len(set(rows))==len(rows) and all(len(p)==3 and all(type(x)==int and 0<=x<n for x in p) for p in rows)
    graph={p:set() for p in rows}
    empty=0
    for axis in range(3):
        for i,j in product(range(n),repeat=2):
            line=[p for p in rows if p[(axis+1)%3]==i and p[(axis+2)%3]==j]
            empty+=not line
            if hole:
                assert (not line)==(min(i,j)>=n-hole)
            assert len(line)<=2
            if len(line)==2:
                u,v=line
                graph[u].add(v)
                graph[v].add(u)
    assert empty==(3*hole*hole if hole else 1)
    assert all(len(x)==2 for x in graph.values())
    vertices=set(rows)
    counts=Counter()
    while vertices:
        queue=[vertices.pop()]
        size=0
        while queue:
            v=queue.pop()
            size+=1
            for w in graph[v]:
                if w in vertices:
                    vertices.remove(w)
                    queue.append(w)
        counts[size]+=1
    assert counts==Counter(lengths),(lengths,counts)
    assert sum(size*count for size,count in counts.items())==len(rows)
    print('tile',n,'empty lines',empty,'cycles',dict(counts))

def labels(index,D):
    assert list(map(len,D['cycles']))==[22,15]+[4]*(3*index)
    occurrences=[]
    for cycle in D['cycles']:
        for i,(u,v) in enumerate(cycle):
            assert type(u)==type(v)==int and u>=0 and v>=1
            w,x=cycle[i-1]
            occurrences.extend([(u,v),(u+w,v+x)])
    assert len(set(occurrences))==len(occurrences)
    # Work in the integer polynomial ring on Q,t. Every interval is half-open.
    # Normalize each decreasing progression by reversing its Q terms.
    a,b,c,e,f=D['params']
    points=[(2,a,-2),(2,b,1),(8,c,1),(2,a+1,-2),(4,e,1),(6,f,1)]
    vals=points+[tuple(i+j for i,j in zip(v,points[k-1])) for k,v in enumerate(points)]
    progressions=Counter((u,v,w) if w>0 else (u+w,v-w,-w) for u,v,w in vals)
    intervals=[((u,v),(u,v+1)) for u,v in occurrences]
    while progressions:
        u,v,w=min(progressions)
        assert w in (1,2) and u>=0 and v>=1
        for t in range(w):
            assert progressions.pop((u,v+t,w))==1
        intervals.append(((u,v),(u+w,v)))
    end=(0,1)
    for lo,hi in sorted(intervals):
        assert lo==end,(lo,end)
        end=hi
    assert end==(12,75+24*index)
    for Q in (0,1,4,53,2026):
        actual=[u*Q+v for u,v in occurrences]
        for t in range(Q):
            row=odd.hexagon(D['params'],Q,t)
            actual.extend(row)
            actual.extend(x+row[i-1] for i,x in enumerate(row))
        assert sorted(actual)==list(range(1,75+24*index+12*Q))
    print('label family',index,'verified for arbitrary Q, final endpoint',end)

def scatter(n,rows):
    assert len(rows)==(3*n*n-1)//2
    assert len({p for p,v in rows})==len(rows)
    sums=[0]*(3*n*n)
    for (x,y,z),v in rows:
        assert min(x,y,z)>=0 and max(x,y,z)<n and v>0
        sums[y*n+z]+=v
        sums[n*n+x*n+z]+=v
        sums[2*n*n+x*n+y]+=v
    assert sorted(sums)==list(range(len(sums)))
    return len(sums)

def reject(f,*args):
    try:f(*args)
    except AssertionError:return
    raise AssertionError('invalid input was accepted')

def main():
    if not __debug__:raise RuntimeError('Assertions required')
    geometry(odd.cluster(),13,1,{6:42})
    for b in range(3,10):
        n=2*b+5
        j=b
        geometry(odd.center(b),n,0,{22:1,15:1,4:3*j,6:(n*n-25)//4-2*j})
        if b>=6:geometry(odd.center(b,True),n,0,{22:1,15:1,4:3*(b-6),6:(n*n-25)//4-2*(b-6)})
    import copy
    for j,D in enumerate(odd.T['labels']):
        labels(j,D)
        broken=copy.deepcopy(D)
        broken['cycles'][0][0][1]+=1
        reject(labels,j,broken)
    for r in range(3,151):
        for k in range(6,12):
            assert len(odd.differences(r,k))==6*r-6-k
    for n in [*range(47,124,2),151,201,253,301]:
        rows=odd.build(n)
        count=scatter(n,rows)
        if odd.split(n)[1]>=6:scatter(n,odd.build(n,True))
        if n<=81:verify(n,rows,False)
        p,v=rows[0]
        reject(scatter,n,[(p,v+1)]+rows[1:])
        if n<=61 or n>=151:print('assembled order',n,len(rows),'marks,',count,'sums',flush=True)
    verify(49,read(49))
    assert dict(odd.build(49))!={tuple(p):v for p,v in read(49)}
    print('Independent alternative order-49 witness also passed.')
    print('All finite tile, polynomial, assembled and corruption checks passed.')
if __name__=='__main__':main()
