"""The sharp 1/32 gap applies only to the 135-template positive family."""
from inverse import verify_endpoint
from trees import TABLE

ENDS=((444888041,574647053,145628,728131),(444894151,574654945,145630,728141))

def gap_range(q):
    """Inclusive bounds, possibly empty."""
    a,b,_,_=ENDS[0]
    c,d,_,_=ENDS[1]
    return (a*q+b)//(2*b)+1,(c*q+d-1)//(2*d)

def gap_info(k,t):
    q=k*k
    lo,hi=gap_range(q)
    if lo<=t<=hi:return dict(member=False,first=lo,last=hi)
    x=2*t-1
    for a,b,r,y in ENDS:
        if x*b!=a*q:continue
        u,v=divmod(q,b)
        if v or u%2==0:raise ValueError('impossible endpoint')
        pieces=[(115,82,0,y*u),(r,75,0,3371*u)]
        verify_endpoint(TABLE,q,t,pieces)
        return dict(member=True,pieces=pieces)
    return None

def ceiling(q):
    """Upper bound on the number of positive starts in the fixed family."""
    if type(q)!=int or q<1:raise ValueError
    d=0
    while 1095**((d+1)*2**(d+1))<=q:d+=1
    return d,min(3*q,22*q//5**d)

if __name__=='__main__':
    import sys,json
    k,t=map(int,sys.argv[1:])
    if k<3 or t<1:raise ValueError
    print(json.dumps(dict(side=2*k,start=t,family=gap_info(k,t),interval=gap_range(k*k))))
