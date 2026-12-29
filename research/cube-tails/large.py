"""Recover an explicit sequence of dilated seeds from a sufficient cutoff."""
from pathlib import Path
import json
from inverse import endpoint_path,verify_endpoint
from trees import TABLE

LIMITS={int(t):z for t,z in json.loads(Path(__file__).with_name('limits.json').read_text()).items()}

def parameters(k,t):
    if k<3 or t<7:
        return None
    for seed in ([t] if t in LIMITS else [])+list(LIMITS):
        if seed>t:
            break
        A,K=LIMITS[seed]
        w,rem=divmod(2*t-1,2*seed-1)
        if rem or k*k%w:
            continue
        q=k*k//w
        if q>=A or (w==1 and k>=K):
            return seed,q,w,A
    return None

def build_tail(k,t):
    param=parameters(k,t)
    if param is None:
        raise ValueError('outside sufficient range')
    seed,q,w,A=param
    m=(seed+2)//3
    p=q
    extra=[]
    while p>=5*A+m:
        prev=(p-m)//5
        length=p-prev
        start=seed+12*prev
        for i,b in enumerate(TABLE):
            if b['slope']!=6 or b['q']>length or b['parity'] not in (None,length%2):
                continue
            j=start-3*length-b['lo']
            if 0<=j<len(b['templates']):
                extra.append((length,i,j,1))
                break
        else:
            raise ValueError('missing growth digit')
        p=prev
    base=endpoint_path(TABLE,p,seed)
    if base is None:
        raise ValueError('missing base case')
    parts=tuple((r,i,j,w*z) for r,i,j,z in base+tuple(reversed(extra)))
    verify_endpoint(TABLE,k*k,t,parts)
    return parts

if __name__=='__main__':
    import sys
    n,a=map(int,sys.argv[1:])
    if n<6 or n%2: raise ValueError('even side from six required')
    t=max(a,1-3*n*n-a)
    pieces=build_tail(n//2,t)
    print(json.dumps(dict(side=n,start=a,positive_start=t,reflected=a!=t,
                          pieces=pieces,minimum=3*n*n//2)))
