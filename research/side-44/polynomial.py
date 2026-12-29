"""Check all thirteen row identities by canceling pairs of symbolic exponents."""
from collections import Counter
from typing import NamedTuple
from half import template
from verify import require


class Power(NamedTuple):
    """Represents the exponent u*m+v."""
    u: int
    v: int

    def __add__(self, other):
        if type(other) is int:
            return Power(self.u,self.v+other)
        return Power(self.u+other.u,self.v+other.v)

    __radd__ = __add__

    def __rmul__(self, k):
        return Power(k*self.u,k*self.v)


def identity(r):
    m = Power(1,0)
    fixed, base = template(r,m)
    q = m+len(fixed)
    t = 3*q+(-r)
    terms = Counter()

    def marks(row):
        return [Power(0,0)+x for x in row]+[t+x+y for x,y in zip(row,row[1:]+row[:1])]

    def difference(a,b):
        terms[a] += 1
        terms[b] -= 1

    # Multiply each contribution by 1-X^2. For a decreasing column,
    # first reverse the m terms to obtain a positive stride.
    for row in fixed:
        for x in marks(row):
            difference(x,x+2)
    steps = (1,1,-2,1,1,-2)
    for x,d in zip(marks(base),steps+tuple(a+b for a,b in zip(steps,steps[1:]+steps[:1]))):
        if d < 0:
            x = x+d*(m+(-1))
            d = -d
        require(d in (1,2), "stride")
        difference(x,x+d*m)
        if d == 1:
            difference(x+1,x+m+1)
    # Subtract (1+X)(1-X^(12q)).
    for i in (0,1):
        difference(12*q+i,Power(0,i))
    require(all(c==0 for c in terms.values()), f"uncanceled terms in identity {r}")
    return len(terms)


if __name__ == "__main__":
    print("All coefficients cancel. Distinct exponent pairs per identity:",
          [identity(r) for r in range(13)])
