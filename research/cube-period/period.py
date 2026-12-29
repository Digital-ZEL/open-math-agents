"""Decide membership near the top for the 126 templates of cube-catalog."""
from fractions import Fraction
from math import gcd, isqrt
from pathlib import Path
import json

B=tuple(range(42))+(43,45)

def widths(d):
    if type(d)!=int or d<0:raise ValueError('nonnegative integer defect required')
    return [(b,(2*d+1)//(2*b+1)) for b in B if (2*d+1)%(2*b+1)==0]

def result(q,d):
    rows=widths(d)
    if type(q)!=int or q<22*(2*d+1):raise ValueError('below sufficient threshold')
    for b,w in reversed(rows):
        if q%w==0:
            return (q//w,b,w)
    return None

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

if __name__=='__main__':
    import sys
    k,d=map(int,sys.argv[1:])
    if k<3:raise ValueError('expected a positive half-side from three')
    piece=result(k*k,d)
    print(json.dumps(dict(side=2*k,start=3*k*k-d,defect=d,seed_length_offset_width=piece,
                          minimum=6*k*k if piece else None,half_side_moduli=moduli(d),
                          family_density=str(density(d)))))
