"""Convolution by length parity and a bounded correction."""
from prism import *
from average import restricted,short
from fractions import Fraction
from math import pi

def summatory_prism(n):
    if type(n)!=int or n<3:raise ValueError
    total=0
    for p in (0,1):
        for j,v in terms(p).items():
            ev=restricted(n//2,j)
            total+=v*(restricted(n,j)-ev if p else ev)
    total+=sum(v*short(n,r) for r,v in CORR.items())
    # Virtual length 1 admits all three starts. Length 4 has ten upper starts.
    return total-len(reduced(1))-len(reduced(4))

def leading():
    c=Fraction()
    for p in (0,1):
        for j,v in terms(p).items():
            b=Fraction(v,2)
            for prime in small_factors(j)[0]:
                if prime!=2:b*=Fraction(prime-1,prime+1)
            c+=b
    return c
if __name__=='__main__':
    import sys
    n=int(sys.argv[1])
    print(n,summatory_prism(n),leading(),float(leading())/pi**2)
