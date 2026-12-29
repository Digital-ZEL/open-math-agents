"""Exact multiplicative nets in [5^j, 5^(j+1)] and their uniform cutoffs."""
from math import isqrt
BASES=(3625,2925,35,13,5)

def rows(j):
    if type(j)!=int or j<0:raise ValueError('nonnegative integer exponent required')
    low=5**j
    def extend(p,i,exps):
        if i==4:
            z=0
            while p<low:p*=5;z+=1
            yield (p,exps+(z,))
            return
        b=BASES[i]
        u=0
        while p<low*5:
            yield from extend(p,i+1,exps+(u,))
            p*=b
            u+=1
    yield from extend(1,0,())
    yield (5*low,(0,0,0,0,j+1))

def info(j):
    a=sorted(p for p,_ in rows(j))
    b,c=a[:2]
    for x,y in zip(a,a[1:]):
        if not x<y:raise ValueError('duplicated product')
        if c*x<b*y:b,c=x,y
    if (a[0],a[-1])!=(5**j,5**(j+1)):raise ValueError('bad endpoints')
    return (137*b//(c-b)-11)//5,len(a),b,c

def bound(j,T):
    if type(T)!=int or T<54:raise ValueError('positive upper start from 54')
    top,n,b,c=info(j)
    if top<T:raise ValueError('mesh too sparse')
    q=((5*T+11)*5**j-T+11)//12
    k=max(31,isqrt(q-1)+1)
    return dict(exponent=j,products=n,through=T,maximum=top,cycles=q,side=2*k,widest=[b,c])

def select(j,k,t):
    low=5**j
    x=(12*k*k+t)//(5*t+11)
    if x<low:raise ValueError('below mesh threshold')
    degree=0
    while x>=low*5:
        degree+=1;x//=5
    p,a=max((p,a) for p,a in rows(j) if p<=x)
    p*=5**degree
    if not (5*t+11)*p<=12*k*k+t<(5*t+148)*p:
        raise ValueError('no mesh certificate')
    return p,a[:4]+(a[4]+degree,)

if __name__=='__main__':
    import sys,json
    for j in map(int,sys.argv[1:]):
        top,n,b,c=info(j)
        print(j,n,top,flush=True)
