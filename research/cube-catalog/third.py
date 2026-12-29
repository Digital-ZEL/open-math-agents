"""Recover undilated covers for every product of 18125,45,175,13 and 5."""
import json
from pathlib import Path
from supplement import ALL as TABLE
from full175 import adjust
from inverse import verify_endpoint

INTERVALS=json.loads(Path(__file__).with_name('intervals.json').read_text())
BASES=(18125,45,175,13,5)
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
    for p,(w,m,h,i,j) in products(k):
        tip=(12*k*k-11*p)//(5*p-1)
        step,count=(3,9) if w or m else (1,27)
        last=tip-tip%step
        yield last-step*(count-1),last,step,p,(w,m,h,i,j)

def five(x,d):
    if not 0<=d<=13:raise ValueError('bad five digit')
    yield 5*x+4*d,6

def powers(x,n,d):
    if n==1:
        yield from five(x,d)
    elif n==2 and -8<=d<0:
        yield 25*x+4*d,1
    elif n in [2,3,4]:
        a,b,hi,offset={2:(1,1,13,0),3:(2,1,78,0),4:(2,2,78,8)}[n]
        j=min(hi,(d+offset)//5**b)
        for r,c in powers(x,a,j):yield r,c
        yield from powers(r,b,d-j*5**b)
    else:raise ValueError('bad exponent')

def packet(x,f,d):
    """x = 4 times the previous cycle count + start/3."""
    if not 0<=d<f:raise ValueError('invalid digit')
    if f==45:
        if d<=38:
            i=min(5,d//5)
            y=9*x+4*(i-3)
            yield y,3
            yield from five(y,d-5*i)
        else:
            y=5*x+12
            yield y,6
            yield 9*y+4*(d-42),3
    elif f==18125:
        for lo,hi,j,w,z,h in INTERVALS:
            if lo<=d<=hi:
                for y,c in powers(x,j,w):yield y,c
                mid=29*5**(j-1)*x+4*z
                if 29*y-5*mid!=4*h:raise ValueError('wrong rational step')
                yield mid,5
                yield from powers(mid,5-j,d-5**(5-j)*z)
                return
        raise ValueError('uncovered digit')
    else:raise ValueError('bad packet')

def extend(r,t,f,d):
    """Yield successive cumulative lengths and twice the slope of each new piece."""
    m=(t+2)//3
    if f in (45,18125):
        v,rem=divmod(t,3)
        if rem:raise ValueError('expected multiple of 3')
        for x,c in packet(4*r+v,f,d):
            length,rem=divmod(x-v,4)
            if rem:raise ValueError('nonintegral cycle count')
            yield length,c
    elif f==175:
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
    if type(k)!=int or type(t)!=int or len(exps)!=5 or any(type(x)!=int or x<0 for x in exps):
        raise ValueError('invalid parameters')
    w,m,h,i,j=exps
    p=18125**w*45**m*175**h*13**i*5**j
    if 6*p>k:raise ValueError('multiplier too large')
    q=k*k
    tip=(12*q-11*p)//(5*p-1)
    if not tip-26<=t<=tip:raise ValueError('outside interval')
    parts=[]
    for f,count in zip(BASES,exps):
        for _ in range(count):
            shift={18125:4531*(t//3),45:11*(t//3)-15,175:25*adjust(t)+6*((t+2)//3)-50,13:t-8,5:(t+2)//3}[f]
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
