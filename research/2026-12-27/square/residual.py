"""Count exactly the H2 domain of the A326823 reduction. No trajectories are needed."""
from math import isqrt,sqrt
import sys, itertools
def odd(a,b):return max(0,(b+1)//2-a//2)
def y_ranges(l,h,s):
    for r in range(isqrt(l+s*s)|1,isqrt(h+s*s)+1,2):
        a,b=max(l,r*r-s*s), min(h,(r+1)**2-1-s*s)
        if a<=b:yield a,b
def predecessor_ranges(a,b):
    # For a positive odd x, a smaller predecessor m must be odd, with
    # even next root t, and x=m+t^2 in [2t^2-2t+1,2t^2-1].
    start=isqrt(a//2)
    for t in range(start+(start%2),isqrt(b//2)+2,2):
        l=max(a,2*t*t-2*t+1);h=min(b,2*t*t-1)
        if l<=h:yield l,h
def count(N):
    qodd=rodd=residual=0
    for s in range(6,isqrt(N)+2,2):
        l=(s-1)**2;h=min(N,s*s-1)
        qodd+=odd(l,h)
        for a,b in y_ranges(l,h,s):
            n=odd(a,b);rodd+=n
            for c,d in predecessor_ranges(a,b):n-=odd(c,d)
            assert n>=0
            residual+=n
    return [N, qodd, rodd, residual]
def brute(N):
    def f(x):return x//2 if x%2==0 else x+(isqrt(x)+1)**2
    # All odd images of odd positive m are greater than m.
    pred={f(m) for m in range(1,N+1,2)}
    s=[x for x in range(25,N+1,2) if isqrt(x)%2]
    t=[x for x in s if isqrt(f(x))%2]
    return [N,len(s),len(t),sum(x not in pred for x in t)]
def tests():
    for N in list(range(181))+[999,1000,1001,1777,23141,123456,1000001]:
        assert count(N)==brute(N),N
if __name__=='__main__':
    tests()
    print('through,odd_x_odd_root,odd_next_root,h2,observed_fraction')
    for n in map(int,sys.argv[1:]):
        r=count(n);print(*r,r[-1]/n,sep=',',flush=True)
    print('limiting_fraction',(1+1/(2*sqrt(2)))/16,file=sys.stderr)
