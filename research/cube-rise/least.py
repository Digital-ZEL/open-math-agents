"""Least eventual period of template membership among half-sides."""
from math import lcm
from near import B
from fractions import Fraction
from math import gcd, isqrt
def widths(d):
    if type(d)!=int or d<0:raise ValueError('nonnegative integer defect required')
    return [(b,(2*d+1)//(2*b+1)) for b in B if (2*d+1)%(2*b+1)==0]

def root_divisor(w):
    """Least m such that w divides m squared, for a positive odd integer w."""
    if type(w)!=int or w<1 or w%2!=1:raise ValueError('positive odd width required')
    m=1
    p=3
    while p*p<=w:
        if w%p==0:
            m*=p
            w//=p
            if w%p==0:w//=p
        else:p+=2
    return m*w

def moduli(d):
    out=[]
    for m in sorted(set(root_divisor(w) for b,w in widths(d))):
        if all(m%v for v in out):out.append(m)
    return out

def density(d):
    """Exact natural density among half-sides. For moderate defects."""
    terms={}
    for m in moduli(d):
        old=list(terms.items())
        terms[m]=terms.get(m,0)+1
        for v,c in old:
            l=v*m//gcd(v,m)
            terms[l]=terms.get(l,0)-c
    return sum(Fraction(c,v) for v,c in terms.items())

def profile(d):
    """For k² > 2d+1, return the divisibility rule and every exception."""
    mods=moduli(d)
    m=2*d+1
    extra=set()
    for i in range(1,isqrt(m)+1,2):
        if m%i:continue
        for g in {i,m//i}:
            if m//g//2 in B:continue
            for j in (1,2,4):
                q=m+j*g
                k=isqrt(q)
                if k*k==q:extra.add(k)
    return dict(offset=d,domain_from=isqrt(m)+1,moduli=mods,
                extra_half_sides=sorted(extra),least_period=lcm(*mods),
                periodic_from=max(extra,default=isqrt(m))+1,
                density=str(density(d)))

if __name__=='__main__':
    import json,sys
    print(json.dumps(profile(int(sys.argv[1]))))
