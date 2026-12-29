"""Independent bounded enumeration for the general integer-shift workflow."""
from itertools import combinations_with_replacement, product
from collections import Counter
from distinct_shifts import distinct_shifts


def brute(k,a,ds,b):
    labels = set(range(a,b+1))
    def search(i,free):
        if i==len(ds):
            rest = k-i
            return sum(sorted(free)[:rest]) if len(free)>=rest else None
        best = None
        for x in free:
            y = x+ds[i]
            if y==x or y not in free:
                continue
            v = search(i+1,free-{x,y})
            if v is not None and (best is None or best>x+v):
                best = x+v
        return best
    return search(0,labels)


def check(k,a,ds,b):
    v = brute(k,a,ds,b)
    r = distinct_shifts(k,a,list(ds),b)
    if r["status"]=="infeasible":
        assert v is None,(k,a,ds,b,r,v)
    elif v is None:
        assert r["status"]=="bounds" and r["upper_bound"] is None,(k,a,ds,b,r,v)
    else:
        assert r["lower_bound"]<=v and (r["upper_bound"] is None or r["upper_bound"]>=v),(k,a,ds,b,r,v)
        if r["status"]=="exact":
            assert r["minimum"]==v,(k,a,ds,b,r,v)
    if "witness" in r:
        w = r["witness"]
        actual = [x for lo,hi in w["unpaired"] for x in range(lo,hi+1)] + [u for u,z in w["pairs"]]
        extra = [z for u,z in w["pairs"]]
        assert len(actual)==k and len(set(actual+extra))==k+len(ds)
        assert tuple(z-u for u,z in w["pairs"])==tuple(ds)
        assert all(a<=x<=b for x in actual+extra) and sum(actual)==r["upper_bound"]
    return r["status"]


if __name__=="__main__":
    counts = Counter()
    for width in range(1,11):
        a = 2-width
        for k in range(width+1):
            for m in range(min(4,k,width-k)+1):
                for ds in combinations_with_replacement(range(1,width),m):
                    # Reversing any selected edge changes the sum by exactly its length.
                    for signs in [(1,)*m,tuple((-1)**(i+width) for i in range(m))] if m else [()]:
                        row = tuple(x*s for x,s in zip(ds,signs,strict=True))
                        counts[check(k,a,row,a+width-1)] += 1
    print("Independent bounded problems",sum(counts.values()),dict(counts))
    n = 0
    for m,d in product(range(1,65),range(1,65)):
        z,r = divmod(m,d)
        for k in (m,2*m+3,10**75):
            shifts = [(-1)**i*d for i in range(m)]
            result = distinct_shifts(k,-10**40,shifts)
            expected = k*(-2*10**40+k-1)//2 + d*(m//2)+d*d*z*(z-1)//2+d*z*r
            assert result["minimum"]==expected
            n += 1
    print("Uniform absolute shifts",n,"including cardinality 10^75.")
