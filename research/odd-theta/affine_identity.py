"""Decide equality of two bags of affine arithmetic progressions on N^k.

Each row has first and count vectors [constant, slope1, ...], a fixed
nonzero integer step, and optional positive integer multiplicity.
Use a single decisive substitution, without expanding even one progression.
"""
from math import gcd


def _need(test, message):
    if not test:
        raise ValueError(message)


def _forms(rows, dim, sign):
    _need(type(rows) is list, "expected a list of progressions")
    out = []
    for row in rows:
        _need(type(row) is dict and set(row) in ({"first","count","step"},
              {"first","count","step","multiplicity"}), "invalid progression fields")
        x,n,d,m = row["first"],row["count"],row["step"],row.get("multiplicity",1)
        for f in (x,n):
            _need(type(f) is list and len(f)==dim+1 and all(type(a) is int for a in f),
                  "each affine form needs one integer constant and one integer per parameter")
        _need(min(n)>=0, "count must be nonnegative throughout the orthant")
        _need(type(d) is int and d!=0, "step must be a nonzero integer")
        _need(type(m) is int and m>0, "multiplicity must be a positive integer")
        if not any(n):
            continue
        if d<0:
            x = [a+(b-int(j==0))*d for j,(a,b) in enumerate(zip(x,n))]
            d = -d
        if n==[1]+[0]*dim:
            d = 1
        out.append((tuple(x),tuple(n),d,m*sign))
    return out


def _reduce(dim,left,right):
    _need(type(dim) is int and dim>=0, "parameters must be a nonnegative integer")
    acc = {}
    for x,n,d,m in _forms(left,dim,1)+_forms(right,dim,-1):
        key = x,n,d
        acc[key] = acc.get(key,0)+m
    return [(x,n,d,m) for (x,n,d),m in acc.items() if m]


def _probe(dim,rows):
    # Multiply by one finite difference per distinct stride. Every shifted
    # endpoint moves by at most span-d. No polynomial is built.
    span = sum({d for _,_,d,_ in rows})
    low = [None]*(dim+1)
    high = [None]*(dim+1)
    for x,n,d,_ in rows:
        for j,(a,b) in enumerate(zip(x,n)):
            top = a+d*b+(span-d if j==0 else 0)
            low[j] = a if low[j] is None else min(low[j],a)
            high[j] = top if high[j] is None else max(high[j],top)
    widths = [b-a if a is not None else 0 for a,b in zip(low,high)]
    basis = [1]
    for w in widths[:-1]:
        basis.append(basis[-1]*(w+1))
    return dict(parameters=basis[1:],widths=widths,degree=span,
                multiplier="product")


def _value(f,v):
    return f[0]+sum(a*b for a,b in zip(f[1:],v,strict=True))


def _active(rows,v):
    for x,n,d,m in rows:
        size = _value(n,v)
        if size:
            a = _value(x,v)
            yield (a,a+d*(size-1),d,m)


def _intersection(A,B):
    a,b,d,_ = A
    c,e,f,_ = B
    low,high = max(a,c),min(b,e)
    if low>high:
        return None
    g = gcd(d,f)
    if (c-a)%g:
        return None
    k = f//g
    r = ((c-a)//g*pow(d//g,-1,k))%k if k>1 else 0
    step = d*k
    start = low+(a+d*r-low)%step
    if start>high:
        return None
    return start,high,step


def _energy(rows):
    """Sum of squared multiplicity differences as weighted intersection sizes."""
    total = 0
    for i,X in enumerate(rows):
        for j in range(i+1):
            Y = rows[j]
            cross = _intersection(X,Y)
            if cross:
                a,b,d = cross
                total += (1 if i==j else 2)*X[3]*Y[3]*((b-a)//d+1)
    return total


def _first_mismatch(rows):
    # Follow a nonzero-energy half. Clamp only upper endpoints in each prefix.
    lo,hi = min(x[0] for x in rows),max(x[1] for x in rows)
    while lo<hi:
        mid = (lo+hi)//2
        if _energy([(a,min(b,mid),d,m) for a,b,d,m in rows if a<=mid]):
            hi = mid
        else:
            lo = mid+1
    return lo


def multiplicity(rows, values, z):
    """Evaluate an original list at one point, retaining any repeated values."""
    _need(type(values) is list and all(type(t) is int and t>=0 for t in values)
          and type(z) is int, "invalid parameter vector or point")
    return sum(m for a,b,d,m in _active(_forms(rows,len(values),1),values)
               if a<=z<=b and (z-a)%d==0)


def affine_identity(parameters,left,right):
    """Return a universal identity proof by evaluation or a concrete discrepancy."""
    rows = _reduce(parameters,left,right)
    probe = _probe(parameters,rows)
    v = probe["parameters"]
    active = list(_active(rows,v))
    energy = _energy(active)
    _need(energy>=0,"negative squared norm")
    result = dict(equal=energy==0,domain="nonnegative integer parameters",
                  probe=probe,squared_error=energy,uncancelled=len(rows))
    if energy:
        z = _first_mismatch(active)
        x,y = multiplicity(left,v,z),multiplicity(right,v,z)
        _need(x!=y,"inconsistent discrepancy")
        result["counterexample"] = dict(parameters=v,value=z,left=x,right=y)
    return result


def verify(parameters,left,right,claim):
    """Replay a universal certificate, or check a counterexample directly."""
    _need(type(claim) is dict and type(claim.get("equal")) is bool,"invalid claim")
    rows = _reduce(parameters,left,right)
    if claim["equal"]:
        expected = _probe(parameters,rows)
        _need(claim.get("probe")==expected and claim.get("squared_error")==0,
              "decisive substitution mismatch")
        _need(_energy(list(_active(rows,expected["parameters"])))==0,"identity is false")
    else:
        w = claim.get("counterexample")
        _need(type(w) is dict and set(w)=={"parameters","value","left","right"} and
              type(w["parameters"]) is list and len(w["parameters"])==parameters,
              "invalid discrepancy")
        a,b = [multiplicity(side,w["parameters"],w["value"]) for side in (left,right)]
        _need(a==w["left"] and b==w["right"] and a!=b,"invalid discrepancy")
    return True
