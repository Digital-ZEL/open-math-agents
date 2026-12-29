"""Recover every start in the 27-element blocks of fullBlock."""
import json
from supplement import ALL as TABLE
from inverse import verify_endpoint
BASES=(175,13,5)
SEEDS={}
for i,b in enumerate(TABLE):
    for j in range(len(b['templates'])):
        key=b['slope'],b['lo']+j,b['parity']
        SEEDS.setdefault(key,[]).append((b['q'],i,j))

def seed(r,a,c):
    """c is twice the slope. The undilated start is ceil(c*r/2)+b."""
    b=a-(c*r+1)//2
    for p in (None,r%2):
        for threshold,i,j in SEEDS.get((c,b,p),()):
            if r>=threshold:return r,i,j,1
    raise ValueError(('no seed',r,a,c))

def products(k):
    if type(k)!=int or k<3:raise ValueError('integer half-side from three required')
    def visit(p,idx,path):
        if idx==len(BASES):
            yield p,path
            return
        i=0
        while 6*p<=k:
            yield from visit(p,idx+1,path+(i,))
            p*=BASES[idx]
            i+=1
    yield from visit(1,0,())

def blocks(k):
    """Yield first, last, step, multiplier and exponent tuple for each progression."""
    for p,(h,i,j) in products(k):
        tip=(12*k*k-11*p)//(5*p-1)
        step,count=(1,27)
        last=tip-tip%step
        yield last-step*(count-1),last,step,p,(h,i,j)

def adjust(t):
    return (t+1)//2 if t%4==1 else t//2

def extend(r,t,f,d):
    """Yield successive cumulative lengths and twice the slope of each new piece."""
    m=(t+2)//3
    if f==175:
        if not 0<=d<175:raise ValueError('bad 175 step')
        i=min(4,d//25)
        j=min(13,(d-25*i)//5)
        r=7*r+adjust(t)+i-2
        yield r,4
        r=5*r+m+j
        yield r,6
        yield 5*r+m+d-25*i-5*j,6
    elif f==5:yield 5*r+m+d,6
    elif f==13:yield 13*r+t-8+d,2
    else:raise ValueError('bad factor')

def recover(k,t,exps):
    if type(k)!=int or type(t)!=int or len(exps)!=3 or any(type(x)!=int or x<0 for x in exps):
        raise ValueError('invalid parameters')
    h,i,j=exps
    p=175**h*13**i*5**j
    if 6*p>k:raise ValueError('multiplier too large')
    q=k*k
    tip=(12*q-11*p)//(5*p-1)
    if not tip-26<=t<=tip:raise ValueError('outside interval')
    parts=[]
    for f,count in zip(BASES,exps):
        for _ in range(count):
            shift={175:25*adjust(t)+6*((t+2)//3)-50,13:t-8,5:(t+2)//3}[f]
            r,d=divmod(q-shift,f)
            z=r
            step=[]
            for next_q,c in extend(r,t,f,d):
                step.append(seed(next_q-z,t+12*z,c))
                z=next_q
            if z!=q:raise ValueError('length mismatch')
            parts.extend(reversed(step))
            q,p=r,p//f
            if not (5*t+11)*p<=12*q+t+14 or not 12*q+t<(5*t+148)*p+8:
                raise ValueError('rounding bound failed')
    parts.append(seed(q,t,6))
    parts.reverse()
    verify_endpoint(TABLE,k*k,t,parts)
    return parts

if __name__=='__main__':
    import sys
    n=int(sys.argv[1])
    if n%2 or n<6:raise ValueError('even side from six required')
    k=n//2
    if len(sys.argv)==2:
        print(json.dumps(dict(side=n,signed_lower_bound=sum(2*((u-l)//d+1)
                  for l,u,d,p,e in blocks(k)))))
    else:
        a=int(sys.argv[2])
        t=max(a,1-3*n*n-a)
        for l,u,d,p,e in blocks(k):
            if t in range(l,u+1,d):
                print(json.dumps(dict(side=n,start=a,minimum=6*k*k,negate=a!=t,
                                  multiplier=p,exponents=e,pieces=recover(k,t,e))))
                break
        else:raise ValueError('outside listed progressions')
