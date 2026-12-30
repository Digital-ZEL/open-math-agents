"""Sufficient mass test for the theorem. Link legality is a separate hypothesis."""
from fractions import Fraction as F
import json,sys

def saving(h):
    # Use the two endpoints of the affine bound for L <= 47 and the dense bound.
    assert 0<=h<=1
    return F(174,175)**2*min(13-h*F(12721023377,4*1248000000),
        F(5,4)+h*F(19231165803,4*2704000000),h*F(285,52))

def radius_squared(k):
    # For k=1 there is no edge with two selected endpoints.
    cross=(13-saving(F(1,k)))**2/13
    return cross if k==1 else max(cross,13-saving(F(2,k)))

def certificate(blocks):
    if not blocks or any(len(m)!=13 or any(type(v)!=int or v<=0 for v in m)
            or 175*13*min(m)<174*sum(m) for m in blocks):
        raise ValueError('group sizes')
    n=sum(map(sum,blocks))
    order=sorted(range(len(blocks)),key=lambda i:-sum(blocks[i]))
    q=[F(sum(blocks[i]),n) for i in order]
    s=sum(x*x for x in q)
    budget=4*(F(169,50)-F(30401,10000)*s-F(1,4000))
    h=0
    for k,x in enumerate(q,1):
        h+=x
        r=radius_squared(k)
        rem=budget-r*h*h-13*(1-h)**2
        if rem>=0 and rem**2>=52*r*h*h*(1-h)**2:
            return dict(status='mass test passed',centers=order[:k],share=str(h),squares=str(s))
    return dict(status='inconclusive',squares=str(s))

if __name__=='__main__':
    print(json.dumps(certificate(json.load(sys.stdin)['blocks']),indent=2))
