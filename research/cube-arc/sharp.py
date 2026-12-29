"""Second proof by intersecting two integer half-lines for the unknown seed."""
from fractions import Fraction as F
from trees import choices,TABLE
from inverse import verify_endpoint
from seeds import certify
import json
from math import gcd
A=444888041
B=14236417313
C=444894151
D=14236612831
def bands():
    for z in TABLE:
        for b in range(z['lo'],z['hi']+1):
            for p in (0,1):
                if z['parity'] not in (None,p):continue
                r=z['q']+(z['q']%2!=p)
                c=z['slope']
                h=2*((c*r+1)//2+b)-1
                yield h,h+24*r,2*c,2*c+48

def possible(a,b,J):
    # Strict membership requires both l+k*m >=1 and u+v*m >=1.
    if a*B<=5*b*A:return False
    for h,z,i,j in J:
        lo,hi=0,None
        for l,k in [(a*h*B-b*z*A,a*i*B-b*j*A),(b*z*C-a*h*D,b*j*C-a*i*D)]:
            if k>0:lo=max(lo,(-l)//k+1)
            elif k==0:
                if l<=0:break
            else:
                bound=(l-1)//(-k)
                hi=bound if hi is None else min(hi,bound)
        else:
            if hi is None or lo<=hi:return True
    return False

def check():
    certify()
    J=list(bands())
    assert F(1,125)<F(A,B)<F(1,32)<F(C,D)<F(1,25)
    assert not possible(1,1,J)
    # For lengths >= 2000, enclose each factor by its two extreme shifts.
    def window(c):
        x=max(0,2000*c-107)
        y=min(12000,2000*c+107)
        return F(x,x+48000),F(y,y+48000)
    for c in range(7):
        for e in range(7):
            x,y=window(c)
            u,v=window(e)
            assert y*v<=F(A,B) or x*u>=F(C,D)
    seen=set()
    for r in range(1,2000):
        for s,_ in choices(r):
            a=2*s-1
            g=gcd(a,r)
            key=a//g,(a+24*r)//g
            if key in seen:continue
            assert not possible(*key,J)
            seen.add(key)
    assert possible(611,3371,[(728131,4223203,0,0)])==False
    assert possible(1,1,[(1,32,0,0)])
    print('PASS exact inequalities',len(seen),len(J))

def edge(a,b,x,y):
    q,rem=divmod(b*y-a*x,24)
    assert rem==0 and q%2
    rows=[]
    for h,z,g in [(a,b,x),(x,y,b)]:
        r,left=divmod(z-h,24)
        assert left==0
        i,j=next((i,j) for t,(_,i,j) in choices(r) if 2*t-1==h)
        rows.append((r,i,j,g*q))
    t=(a*x*q+1)//2
    verify_endpoint(TABLE,q*q,t,rows)
    assert (2*t-1)*b*y==(24*q*q+2*t-1)*a*x
    return dict(side=2*q,start=t,minimum=6*q*q,pieces=rows)

def edges():
    return [edge(611,3371,728131,4223203),edge(611,3371,728141,4223261)]
if __name__=='__main__':
    if not __debug__:raise ValueError
    print(json.dumps(edges()),flush=True)
    check()
