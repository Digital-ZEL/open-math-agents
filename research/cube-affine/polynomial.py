"""Check all row identities by canceling pairs of symbolic exponents."""
from collections import Counter
from typing import NamedTuple
from formulas import TABLE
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


def identity(c,b,fixed,moving,half):
    m = Power(1,0)
    q = len(moving)*m+len(fixed)
    if half:
        require(len(moving)==2, "two progressions required")
        t = Power(c,(c*len(fixed)+len(fixed)%2)//2+b)
    else:
        t = c*q+b
    terms = Counter()

    def marks(row):
        return [Power(0,0)+x for x in row]+[t+x+y for x,y in zip(row,row[1:]+row[:1])]

    def difference(a,b):
        terms[a] += 1
        terms[b] -= 1

    # Multiply each contribution by 1-X^2. For a decreasing column,
    # first reverse the m terms to obtain a positive stride.
    for row in fixed:
        row = [Power(*pair) for pair in row]
        for x in marks(row):
            difference(x,x+2)
    steps = (1,1,-2,1,1,-2)
    for row in moving:
        base = [Power(*pair) for pair in row]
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
    require(all(c==0 for c in terms.values()), f"uncanceled terms in identity {(c,b)}")
    return len(terms)



if __name__ == '__main__':
    total = 0
    for band in TABLE:
        for i,(fixed,moving) in enumerate(band['templates']):
            c,b = band['c'], band['lo']+i
            identity(c,b,fixed,moving,band["half"])
            try:
                identity(c,b+1,fixed,moving,band["half"])
            except ValueError:
                total += 1
            else:
                raise RuntimeError('wrong constant passed')
    print(total, 'identities and', total, 'wrong constants rejected')
