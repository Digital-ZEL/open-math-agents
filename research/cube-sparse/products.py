"""Recover whole intervals of lengths by iterating blocks of 13 and then 5."""

def product_window(q,t):
    """Return (exponent of 5, exponent of 13) when the blocks cover q."""
    if t<7:
        return None
    m=(t+2)//3
    low=max(m,6)
    high=m+4
    if m>=17:
        high=(t+34)//3
    if q<low:
        return None
    # An exponent of 13 fixes the initial interval [low, high].
    # For the remaining fives the lower endpoint after i steps is
    # ((4*low+m)*5**i-m)/4. Only the largest feasible i is needed.
    bottom,top=m,(t+34)//3
    i,p=0,1
    while (4*low+bottom)*p*5<=4*q+bottom:
        i,p=i+1,p*5
    j=0
    while low<=q:
        while i and (4*low+bottom)*p>4*q+bottom:
            i,p=i-1,p//5
        if (4*high+top)*p>=4*q+top:
            return i,j
        low,high=13*low+t-9,13*high+t+4
        j+=1
    return None


def build_product(k,t):
    from trees import TABLE
    from inverse import verify_endpoint
    q=k*k
    result=product_window(q,t)
    if result is None:
        raise ValueError('outside product window')
    i,j=result
    m=(t+2)//3
    lo=max(6,m)
    hi=m+4 if m<17 else (t+34)//3
    history=[]
    for factor,count,first,last in [(13,j,t-9,t+4),(5,i,m,(t+34)//3)]:
        for _ in range(count):
            history.append((lo,hi,factor,first))
            lo,hi=factor*lo+first,factor*hi+last
    if not lo<=q<=hi:
        raise ValueError('bad product')
    def single(r,a,c):
        for index,b in enumerate(TABLE):
            if b['slope']!=c or b['q']>r or b['parity'] not in (None,r%2):
                continue
            d=a-c*r//2-b['lo']
            if 0<=d<len(b['templates']):
                return r,index,d,1
        raise ValueError('missing seed')
    parts=[]
    for lo,hi,factor,first in reversed(history):
        prev=min(hi,(q-first)//factor)
        if prev<lo:
            raise ValueError('short prefix')
        parts.append(single(q-prev,t+12*prev,6 if factor==5 else 2))
        q=prev
    parts.append(single(q,t,6))
    parts.reverse()
    verify_endpoint(TABLE,k*k,t,parts)
    return parts


if __name__=='__main__':
    import json,sys
    n,a=map(int,sys.argv[1:])
    if n<6 or n%2:
        raise ValueError('even side from six required')
    t=max(a,1-3*n*n-a)
    print(json.dumps(dict(side=n,start=a,positive_start=t,reflected=a!=t,
                          pieces=build_product(n//2,t),minimum=3*n*n//2)))
