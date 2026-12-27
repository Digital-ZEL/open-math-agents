"""Independent checks using Python 3.10+ and no external libraries.
Optionally pass the unchanged two-column OEIS b-file as the sole argument."""
from itertools import product
from math import comb
from hashlib import sha256
from pathlib import Path
import json, sys
if not __debug__: raise RuntimeError("Enable Python assertions")

def weighted(n):
    return sum(comb(2*k-1,k)*comb(n-2*k,k) for k in range(1,n//3+1))
def gap(n):
    return 2*weighted(n-1)-weighted(n)
# Directly evaluate both expectations' common-denominator numerators.
margins={n:gap(n) for n in range(6,501)}
assert margins[6] == -1 and margins[7] == 0 and margins[8] == 4
assert min(margins[n] for n in range(8,501))>0
assert [n for n,g in margins.items() if g==0] == [7]
print('Levin: 494 cases at 7..500. Equality only at 7. Fails at 6.')

def valid(xs):
    lo,mid,_,hi=sorted(xs)
    return lo+mid==hi
def block(u):
    return [v for x,y in zip(u,u[1:]) for v in (y,y,x)]
def fib_terms(n):
    x,y=0,1
    for i in range(n):
        yield x if i%3==2 else y
        if i%3==2:x,y=y,x+y
a=list(fib_terms(10001))
assert all(valid(a[i:i+4]) for i in range(len(a)-3))
assert not valid(block([1,2,4])[:4])
# A decrease can make the converse fail: look for the first witness.
assert valid([1,1,2,1]) and 1!=2+1
def digest(items):
    return sha256(''.join(f'{i} {t}\n' for i,t in items).encode()).hexdigest()
hash1=digest(enumerate(a))
if len(sys.argv)>1:
    data=[tuple(map(int,l.split())) for l in Path(sys.argv[1]).read_text().splitlines()
          if l.strip() and not l.startswith('#')]
    assert data == list(enumerate(a)) and digest(data)==hash1
    print('OEIS: 10001 source terms matched the formula.')
print('FourTerms: 9998 windows. Normalized table SHA-256',hash1)

def formula(es):
    if any(e<=0 for e in es) or es[-1:]==(2,): return None
    off=sum(3**(len(es)-1-i)*2**sum(es[:i]) for i in range(len(es)))
    start,rem=divmod(2**sum(es)-off,3**len(es))
    return start if rem==0 and start>=1 else None
def backwards(es):
    y=1
    for e in reversed(es):
        if e<=0:return None
        y,rem=divmod(y*(2**e)-1,3)
        if rem or y<=1 or y%2==0:return None
    return y
def forward(n,es):
    out=[n]
    for e in es:
        assert n>1 and n%2
        v=3*n+1
        assert (v & -v)==(1<<e)
        n=v>>e
        out.append(n)
    assert n==1
    return out
assert forward(formula((2,3,4)),(2,3,4)) == [17,13,5,1]
assert forward(formula((1,4)),(1,4)) == [3,5,1]
assert formula((4,2)) is None and formula((0,4)) is None and formula((1,)) is None
seen=good=0
for k in range(7):
    for es in product(range(1,7), repeat=k):
        seen+=1
        n=formula(es)
        assert n==backwards(es)
        if n is not None:
            forward(n,es)
            good+=1
print(f'OddChain: {seen} lists including empty. {good} accepted and forward-verified.')
