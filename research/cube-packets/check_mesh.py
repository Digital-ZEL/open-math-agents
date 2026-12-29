"""Recheck the finite nets independently, filling the power of 13 last."""
from bisect import bisect_left
from pathlib import Path
import json
if not __debug__:raise ValueError('enable assertions')
for row in json.loads(Path(__file__).with_name('nets.json').read_text()):
    J,T=row['exponent'],row['through']
    left=5**J
    right=5*left
    powers=[1]
    while powers[-1]<right:powers.append(13*powers[-1])
    candidates=[]
    a=1
    while a<right:
        b=a
        while b<right:
            c=b
            while c<right:
                d=c
                while d<right:
                    idx=bisect_left(powers,(left+d-1)//d)
                    product=d*powers[idx]
                    if product<right:candidates.append(product)
                    d*=5
                c*=35
            b*=2925
        a*=3625
    candidates.sort()
    assert candidates[0]==left and len(candidates)+1==row['products']
    last=right
    tight=False
    for p in reversed(candidates):
        assert p<last and (last-p)*(5*T+11)<=137*p
        if (last-p)*(5*T+16)>137*p:tight=True
        last=p
    assert tight
    n=row['side']
    assert n%2==0 and n>=62
    assert 3*(n-2)**2+T<(5*T+11)*left<=3*n*n+T
    print('verified',J,T,len(candidates)+1,flush=True)
