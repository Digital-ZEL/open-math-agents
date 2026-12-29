"""Find a cover from its exclusive upper endpoint without building a table."""
from functools import lru_cache
from math import isqrt

def verify_endpoint(table,q,t,pieces):
    """Check the actual seed rows by taking a two-step difference of multiplicities."""
    from collections import Counter
    used=0
    for r,i,j,w in pieces:
        if min(r,w)<1 or w%2!=1 or min(i,j)<0:
            raise ValueError('bad length, index or dilation')
        fixed,moving=table[i]['templates'][j]
        m,rem=divmod(r-len(fixed),len(moving))
        a,left=divmod(t+12*used+w//2,w)
        if m<0 or rem or left or a<1:
            raise ValueError('invalid seed or join')
        diff=Counter()
        for pos,row in enumerate(fixed+moving):
            size=1 if pos<len(fixed) else m
            vals=[c*m+b for c,b in row]
            if len(vals)!=6:
                raise ValueError('invalid row')
            step=[1,1,-2]*2
            for k in range(6):
                for x,s in ((vals[k],step[k]),
                            (a+vals[k]+vals[k-1],step[k]+step[k-1])):
                    if s<0:
                        x+=s*(size-1)
                        s=-s
                    for d in range(2//s):
                        diff[x+d]+=1
                        diff[x+d+size*s]-=1
        for d in (0,1):
            diff[d]-=1
            diff[12*r+d]+=1
        if any(diff.values()):
            raise ValueError('seed labels do not cover the interval')
        used+=w*r
    if used!=q:
        raise ValueError('incorrect total length')


def single_piece(table,q,t):
    """Solve the affine seed equation for the odd dilation directly."""
    for i,b in enumerate(table):
        if b['parity'] not in (None,q%2):
            continue
        c=b['slope']
        rounding=c*q%2
        left=2*t-1-c*q
        for j in range(b['hi']-b['lo']+1):
            denom=2*(b['lo']+j)+rounding-1
            # If both coefficients vanish, w=1 maximizes the seed length.
            w,rem=divmod(left,denom) if denom else (1,left)
            if rem or w<1 or w%2==0 or q%w:
                continue
            r=q//w
            if r<b['q']:
                continue
            a=(c*r+1)//2+b['lo']+j
            if 1<=a<=3*r and t==w*a-w//2:
                return ((r,i,j,w),)
    return None


def endpoint_path(table, q, t):
    """Return (seed cycles, template index, row index, dilation) for each piece."""
    if type(q) is not int or type(t) is not int or q < 1 or not 1 <= t <= 3*q:
        return None

    @lru_cache(None)
    def solve(n):
        if n == 0:
            return ()
        if t > 3*n:
            return None
        # Depth.single rules out every join above this strict threshold.
        if n<2*t:
            return single_piece(table,n,t)
        end = 24*n + 2*t - 1
        for d in range(1, isqrt(end)+1, 2):
            if end % d:
                continue
            for w in (d, end//d):
                if w > n:
                    continue
                target = end//w
                for i,band in enumerate(table):
                    c = band['slope']
                    # (24+c)*r + (c*r mod 2) + 2*b - 1 = target
                    lo = max(band['q'], (target-2*band['hi']+23+c)//(24+c))
                    hi = min(n//w, (target-2*band['lo']+1)//(24+c))
                    for r in range(lo,hi+1):
                        u = n-w*r
                        if u and t > 3*u:
                            continue
                        if band['parity'] not in (None,r%2):
                            continue
                        a = (target+1)//2-12*r
                        b = a-(c*r+1)//2
                        if not (1 <= a <= 3*r and band['lo'] <= b <= band['hi']):
                            continue
                        if t+12*u != w*a-w//2:
                            raise ValueError('inconsistent endpoint')
                        prefix = solve(u)
                        if prefix is not None:
                            return prefix+((r,i,b-band['lo'],w),)
        return None

    result = solve(q)
    if result is not None:
        verify_endpoint(table,q,t,result)
    return result

if __name__ == '__main__':
    import sys,json
    from trees import TABLE
    n,a=map(int,sys.argv[1:])
    if n<6 or n%2:
        raise ValueError('even side from six required')
    t=max(a,1-3*n*n-a)
    pieces=endpoint_path(TABLE,(n//2)**2,t)
    print(json.dumps(dict(side=n,start=a,positive_start=t,reflected=a!=t,
                          pieces=pieces,minimum=3*n*n//2 if pieces else None)))
