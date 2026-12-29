"""Independent exact check by finite differences on coefficient vectors.

A nonzero coefficient proves a discrepancy of the universal families. No
mixed-radix evaluation, finite progression intersection or enumeration of
progression values is needed. Use for small sets of distinct strides.
"""
from collections import Counter


def endpoint_check(parameters,left,right,max_terms=200000):
    if type(parameters) is not int or parameters<0 or type(max_terms) is not int or max_terms<1:
        raise ValueError("invalid dimension or resource limit")
    groups = {}
    for rows,sign in [(left,1),(right,-1)]:
        if type(rows) is not list:
            raise ValueError("use lists of progressions")
        for r in rows:
            if type(r) is not dict or set(r) not in ({"first","count","step"},
                {"first","count","step","multiplicity"}):
                raise ValueError("invalid progression fields")
            a,n,d,m = r["first"],r["count"],r["step"],r.get("multiplicity",1)
            for v in [a,n]:
                if type(v) is not list or len(v)!=1+parameters or any(type(x) is not int for x in v):
                    raise ValueError("invalid coefficient vector")
            if min(n)<0 or type(d) is not int or d==0 or type(m) is not int or m<1:
                raise ValueError("invalid count, step or multiplicity")
            if not any(n):
                continue
            # For d<0 use (1-X^(-d)) times the original sum. The two
            # endpoints are a+(n-1)d and a-d, in that order.
            b = [x+y*d for x,y in zip(a,n,strict=True)]
            if d<0:
                a,b = b,list(a)
                a[0] -= d
                b[0] -= d
            bucket = groups.setdefault(abs(d),Counter())
            bucket[tuple(a)] += m*sign
            bucket[tuple(b)] -= m*sign
    def diff(src,d):
        out = Counter(src)
        for (x,*other),v in src.items():
            out[x+d,*other] -= v
        return Counter({x:v for x,v in out.items() if v})
    # Add one stride at a time. The denominator of the accumulated sum is
    # the product of all factors processed so far.
    den = Counter({(0,):1})
    total = Counter()
    for d,group in sorted(groups.items()):
        total = diff(total,d)
        active = [(x,v) for x,v in group.items() if v]
        if len(den)*len(active)+len(total)>max_terms:
            raise ValueError("endpoint expansion limit reached, use the mixed-radix test")
        for (x,*rest),value in active:
            for (i,),m in den.items():
                total[x+i,*rest] += value*m
        total = Counter({x:v for x,v in total.items() if v})
        if 2*len(den)>max_terms:
            raise ValueError("endpoint expansion limit reached, use the mixed-radix test")
        den = diff(den,d)
    result = dict(equal=not total,nonzero_terms=len(total),strides=sorted(groups))
    if total:
        x = min(total)
        result.update(endpoint=list(x),coefficient=total[x])
    return result
