"""Forward and inverse minimum support for prescribed signed intervals on odd cubes.

Uses the previous finite classifications through 49. The formula from 51
combines the zero and upper constructions with the common plateau.
"""
import argparse
import json


def _data(n):
    if type(n) is not int or n<3 or n%2!=1:
        raise ValueError("use an odd integer side of at least three")
    N = 3*n*n
    return N,(N+1)//2,(N+29)//4,(5*n*n+2)//3


def minimum(n,a):
    N,W,L,K = _data(n)
    if type(a) is not int:
        raise ValueError("integer start required")
    t = max(a,1-N-a)
    if n==3:
        return 14+int(t>=1)
    if t<=0:
        return W-1
    if t<L:
        return W
    if n==5 and t==53:
        return 41
    return min(K,W+1+max(0,(2*(t-L)-1)//27))


def ranges(n,support):
    """Return up to two closed intervals. None is an unbounded end."""
    N,W,L,K = _data(n)
    if type(support) is not int:
        raise ValueError("integer support required")
    if n==3:
        return {14:[[-26,0]],15:[[None,-27],[1,None]]}.get(support,[])
    if support<W-1 or support>K:
        return []
    if support==W-1:
        return [[1-N,0]]
    if support==W:
        return [[2-N-L,-N],[1,L-1]]
    j = support-W-1
    lo = L+(27*j//2+1 if j else 0)
    hi = None if support==K else L+27*(j+1)//2
    if n==5:
        if support==40:
            hi = 52
        if support==41:
            lo = 53
    return [[1-N-hi if hi is not None else None,1-N-lo],[lo,hi]]


def odd_minimum(side,start=None,support=None):
    """Supply exactly one of start and support."""
    N,W,L,K = _data(side)
    if (start is None)==(support is None):
        raise ValueError("supply either start or support")
    out = dict(side=side,minimum_range=[14 if side==3 else W-1,K])
    if start is not None:
        support = minimum(side,start)
        out.update(start=start,reflected_start=max(start,1-N-start),minimum=support)
    intervals = ranges(side,support)
    return dict(out,support=support,attained=bool(intervals),optimal_start_ranges=intervals)


if __name__=="__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("side",type=int)
    q = p.add_mutually_exclusive_group(required=True)
    q.add_argument("--start",type=int)
    q.add_argument("--support",type=int)
    args = p.parse_args()
    try:
        print(json.dumps(odd_minimum(**vars(args)),separators=(",",":")))
    except ValueError as exc:
        p.error(str(exc))
