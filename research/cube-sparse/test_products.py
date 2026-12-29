from products import product_window,build_product
from math import isqrt
from inverse import verify_endpoint
from trees import TABLE
from random import Random

def brute(q,t):
    m=(t+2)//3
    l,h=max(m,6),m+4 if m<17 else (t+34)//3
    while l<=q:
        a,b=l,h
        while a<=q:
            if q<=b:
                return True
            a,b=5*a+m,5*b+(t+34)//3
        l,h=13*l+t-9,13*h+t+4
    return False

if not __debug__:
    raise ValueError('enable assertions')
rng=Random(9831)
hits=0
for t in list(range(7,121))+[10001,12345,99999,123456,10**25]:
    m=(t+2)//3
    for i in range(80):
        k=rng.randrange(3,10**8)
        assert (product_window(k*k,t) is not None)==brute(k*k,t)
    for i in range(5):
        for j in range(6):
            q0=max(6,m)*13**j+(13**j-1)//12*(t-9)
            q=q0*5**i+(5**i-1)//4*m
            for k in (isqrt(q),isqrt(q)+1):
                if k<3:
                    continue
                hit=product_window(k*k,t)
                assert bool(hit)==brute(k*k,t)
                if hit:
                    build_product(k,t)
                    hits+=1
assert product_window(26**2,1993) is None
try: build_product(26,1993)
except ValueError: pass
else: raise AssertionError('accepted an unsupported length')
print('verified product decompositions',hits)
