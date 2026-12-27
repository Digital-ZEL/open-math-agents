"""Independent integration of the weighted regions in DENSITY.md.
The integral below uses d as the outer variable. The note integrates h first.
"""
from decimal import Decimal as D,getcontext
from fractions import Fraction as Q
getcontext().prec=80
a=D(2).sqrt()
def b(i):return D(3)/((-2)**i-1)
def area(k):
    # At height d, clip p to [L*d,H*d] and the strip [-d,a-d].
    # The extra part is clipped also to p >= a-2d. Integrate piecewise
    # linear widths by subdividing at every pair of boundary intersections.
    L,H=sorted([b(k-2),b(k-1)]) if k>2 else (D(-1),None)
    lines=[(L,D(0)),(D(-1),a),(D(-2),a)]
    if H is not None:lines.append((H,D(0)))
    cuts={D(0),D(1)}
    for m,c in lines:
        for n,d in lines:
            if m!=n:
                t=(c-d)/(n-m)
                if 0<t<1:cuts.add(t)
    def width(t):
        left=L*t;right=min(a-t,H*t) if H is not None else a-t
        return max(D(0),right-left)+max(D(0),right-max(left,a-2*t))
    ts=sorted(cuts)
    return sum((y-x)*width((x+y)/2) for x,y in zip(ts,ts[1:]))
def test():
    C={k:area(k) for k in range(2,142)}
    for k,z in enumerate([a+D(1)/2,a-D(1)/6,2*a-D(29)/15],start=2):
        assert abs(C[k]-z)<D('1e-70')
    def p(i):return Q(3,(-2)**i-1)
    def F(t):return t+1/(t+2)-Q(1,2)
    for i in range(3,141):
        assert F(p(i))==p(i)+p(i+1)/2
    for k in range(5,142):
        z=abs(F(p(k-1))-F(p(k-2)))
        assert abs(C[k]-D(z.numerator)/D(z.denominator))<D('1e-70')
    done=sum((C[k]-C[k+1])/2**(k-1) for k in range(2,141))
    assert abs(done-D(1)/2)<D('1e-70')
    assert abs((C[2]-done)/(16*a)-D(1)/16)<D('1e-70')
    print('Area checks passed for k = 2 through 141. Interrupted density calculation agrees with 1/16.')
if __name__=='__main__':test()
