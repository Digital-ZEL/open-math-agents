"""Count the H2 inputs covered by Landing.lean, using intervals and residues.
Each current input x in [a,b] has the same orbit translation x+off.
The run ends exactly when the current integer root is even.
"""
from math import isqrt
from collections import Counter
from residual import count,odd,y_ranges,predecessor_ranges
from pathlib import Path
import json,sys
def sources(N):
    for s in range(6,isqrt(N)+2,2):
        for a,b in y_ranges((s-1)**2,min(s*s-1,N),s):
            c=a
            for l,h in predecessor_ranges(a,b):
                if c<l:yield c,l-1,s*s
                c=h+1
            if c<=b:yield c,b,s*s

def fast(N):
    out=Counter()
    for a,b,ss in sources(N):
        if not odd(a,b):continue
        t=isqrt(a+ss)+1
        off=ss+t*t
        stack=[(a,b,off,2)]
        while stack:
            l,h,off,k=stack.pop()
            while l<=h:
                r=isqrt(l+off)
                R=(r+1)**2
                end=min(h,R-1-off)
                total=odd(l,end)
                if total and r%2:
                    stack.append((l,end,off+R,k+1))
                elif total:
                    # gap G = R - off - x is positive and even.
                    # For each valuation v>=1, the good odd parts are
                    # u = R (mod 2^k), where G = 2^v * u.
                    A=R-off-end;B=R-off-l
                    good=0
                    m=1<<k
                    residue=R%m
                    low=A-1;high=B
                    while high>1:
                        high>>=1;low>>=1
                        good+=(high-residue)//m-(low-residue)//m
                    assert 0<=good<=total
                    out[k,'land']+=good
                    out[k,'interrupted']+=total-good
                l=end+1
    return +out
def f(x):return x//2 if x%2==0 else x+(isqrt(x)+1)**2
def classify(x):
    assert x%2
    n=x;k=0
    while isqrt(n)%2:
        n=f(n);k+=1
    R=(isqrt(n)+1)**2;g=R-n
    u=g//(g&-g)
    v=(g&-g).bit_length()-1
    w=R-u
    for _ in range(2*v):n=f(n)
    assert n==w
    if w%(1<<k):return k,'interrupted'
    for _ in range(k):n=f(n)
    assert n==w>>k and x<n<(isqrt(x)+2)**2
    return k,'land'
def brute(N):
    pred={f(i) for i in range(1,N+1,2)}
    return Counter(classify(x) for x in range(25,N+1,2)
        if x not in pred and isqrt(x)%2 and isqrt(f(x))%2)
def summary(N):
    c=fast(N)
    r=count(N)
    assert sum(c.values())==r[3]
    return dict(through=N,odd_root=r[1],two_odd_roots=r[2],h2=r[3],
                covered=sum(v for (k,t),v in c.items() if t=='land'),
                interrupted=sum(v for (k,t),v in c.items() if t=='interrupted'),
                by_k=[dict(k=k,covered=c[k,'land'],interrupted=c[k,'interrupted'])
                    for k in sorted(set(k for k,t in c))])
if __name__=='__main__':
    for n in [1,24,25,26,55,101,197,313,999,1001,99999,1000001]:
        assert brute(n)==fast(n),n
    assert classify(313)[1]=='interrupted'
    n=int(sys.argv[1]) if len(sys.argv)>1 else 1000000
    print(json.dumps(summary(n),indent=2))
