"""Arithmetic regression checks for the shortcut and pruning arguments."""
from math import isqrt,log
from fractions import Fraction as F

def admissible(s,d):
    return 100*d<=s+100*isqrt(s)
def allowance(s):
    return s//100+isqrt(s)

# For the two shorter cycles to fail, even the sum of their least possible
# costs must fit in the defect budget, including both duplicated ends.
tests=0
for r in range(1,26):
    for a in [64*r*r,64*r*r+1,100*r*r,10000*r*r]:
        for b in [a,a+1,4*a,10**6*a]:
            assert allowance(a+r)+allowance(b+r)+2>allowance(a+b)+2*r
            tests+=1
assert admissible(17,4) and not admissible(17,5)
# Without a bonus, a single defective interior vertex can spoil both arcs.
assert 0<=34//100 and 1>19//100
# Negative control for demanding an isometric cycle with the bonus rule.
# Arc lengths 10 and 10, two defects on each including one endpoint apiece.
# A 4-edge shortcut with 3 defective internal vertices is allowed numerically.
assert admissible(20,4) and not admissible(14,6) and 4<10
print(tests,'shortcut boundary tests passed')
assert F(5,1000*4)-F(6,10000)-F(3,10**6)>F(5,10000)
assert F(5,1000)+F(5,10000)<F(6,1000)
assert F(5,1000)+F(5,10000)+F(2,10000)<F(1,100)
# When there is a single mark, a singleton leaf can satisfy the incidence
# condition. No nontrivial tree attached by just one edge can do so.
assert 200+100>=298
for q in range(2,10000):
    assert 2*q+1+F(2,10000)*q<F(298,100)*q
# Illustrate why a quadratic number of contacts is affordable after startup.
for j in (10**10,10**12,10**18):
    psi=j**4/(20000*(1+4*log(j)))
    assert psi/2>max(513*(j+1)**2+j+2,(j+1)**4-j**4)
print('Pruning and growth controls passed')
