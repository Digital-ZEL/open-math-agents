"""Explicit sequences with many different near-boundary starts under odd dilation."""
from itertools import product
from trees import TABLE
from inverse import verify_endpoint


def factors(l):
    if type(l)!=int or l<1:raise ValueError("positive factor count required")
    b=1
    for _ in range(l):
        yield 2*b+1
        b*=2*b+1


def construct(d,exponents):
    if type(d)!=int or d<0 or any(type(i)!=int or i<0 or i>d for i in exponents):
        raise ValueError('exponent outside the box')
    b=w=1
    for base,i in zip(factors(len(exponents)),exponents):
        b*=base
        w*=base**i
    k=3*b**d
    r,rem=divmod(k*k,w)
    if rem or r<6 or w%2==0:raise ValueError('invalid seed length')
    t=3*k*k-w//2
    j=next(i for i,s in enumerate(TABLE) if s['slope']==6 and s['lo']==0)
    parts=[(r,j,0,w)]
    verify_endpoint(TABLE,k*k,t,parts)
    return dict(side=2*k,start=t,minimum=6*k*k,pieces=parts)


def test():
    count=0
    for l,d in [(1,0),(1,3),(2,4),(3,3),(4,2),(5,2),(6,2),(7,1)]:
        xs=set()
        for exps in product(range(d+1),repeat=l):
            case=construct(d,exps)
            k=case['side']//2
            t=case['start']
            assert 3*k*k-(k//3-1)//2<=t<=3*k*k
            xs.add(t)
        assert len(xs)==(d+1)**l
        count+=len(xs)
    for args in [(-1,[0]),(2,[3]),(2,[])]:
        try:construct(*args)
        except ValueError:continue
        raise ValueError('accepted invalid exponent')
    print(count,'dilations, eight boxes and three negative tests passed')


if __name__=='__main__':
    import sys,json
    if len(sys.argv)==1:
        if not __debug__:raise ValueError('enable assertions')
        test()
    else:print(json.dumps(construct(int(sys.argv[1]),[int(v) for v in sys.argv[2:]])))
