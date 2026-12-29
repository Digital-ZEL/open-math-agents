"""Nearest one- and two-piece products around a reciprocal even integer."""
from fractions import Fraction as F
from trees import choices,TABLE
from math import gcd
from seeds import certify
import sys
def strands():
    for b in TABLE:
        c=b['slope']
        for j in range(b['lo'],b['hi']+1):
            for e in (0,1):
                if b['parity'] not in (e,None):continue
                r=b['q']+(b['q']%2!=e)
                s=2*j-1+c*e%2
                while c*r+s<=0 and c:r+=2
                if c*r+s>0:
                    assert 0<=c<=6 and abs(s)<=103 and c*r+s<6*r
                    yield c,s,r

def nearest(D):
    if type(D)!=int or not 25<D<125 or D%2:raise ValueError
    target=F(1,D)
    alphabet=list(strands())
    limits={F(c,c+24) for c,s,r in alphabet}
    pad=min(abs(a*b-target) for a in limits for b in limits)
    # Two lengths >= R have product distance < 2/R from a product of limits.
    R=int(3/pad)+1
    lo=max(F(1,125),target-pad/3)
    hi=min(F(1,25),target+pad/3)
    L=H=None
    def test(a,b,x,y):
        nonlocal lo,hi,L,H
        v=a*x
        w=b*y
        if v*D<w:
            if v*lo.denominator>lo.numerator*w:lo,L=F(v,w),(a,b,x,y)
        elif v*D>w:
            if v*hi.denominator<hi.numerator*w:hi,H=F(v,w),(a,b,x,y)
        else:raise AssertionError('unexpected rational equality')
    def row(a,b):
        # For f=(cr+s)/((24+c)r+s), solve D*a*f=b.
        if a*lo.denominator<5*b*lo.numerator:return
        C=D*a-b
        for c,s,u in alphabet:
            test(a,b,c,c+24)
            A=C*c-24*b
            r=max(u,(-C*s)//A) if A else u
            r-=(r-u)%2
            x=c*r+s
            test(a,b,x,x+24*r)
            x+=2*c
            test(a,b,x,x+24*(r+2))
            if r!=u:
                x=c*u+s
                test(a,b,x,x+24*u)
    # Account for individual seeds separately.
    row(1,1)
    seen=set()
    for r in range(1,R):
        for t,_ in choices(r):
            h=2*t-1
            g=gcd(h,r)
            a,b=h//g,(h+24*r)//g
            if (a,b) in seen:continue
            seen.add((a,b))
            row(a,b)
    assert lo<target<hi and L and H
    print('D R pairs',D,R,len(seen))
    print('bounds',lo,hi,'width',float(hi-lo))
    print('lower',*L)
    print('upper',*H)
    print('x/q',24*lo/(1-lo),24*hi/(1-hi))
    return lo,hi
if __name__=='__main__':
    if not __debug__:raise ValueError
    certify()
    nearest(int(sys.argv[1]))
