from near import *
from inverse import endpoint_path
from trees import build
from verify import reject
if not __debug__:raise ValueError('enable assertions')
assert B in (set(range(47))|{48},set(range(49)))
assert sum(len(s['templates']) for s in TABLE)==82+len(B)
for s in TABLE:
    assert s['slope']<=6 and s['hi']<=9 and s['q']<=100
    if s['slope']==6:assert s['parity'] is None
    if s['slope']==5:
        assert s['parity'] in [0,1]
        assert s['hi']<=1+s['parity']
for r in range(1,251):assert all(a<=3*r for a,_ in choices(r))
for r in range(2,251):
    offsets={3*r-a for a,_ in choices(r)}
    for b in range(r//2):
        assert (b in offsets)==(b in B or r-2*b-1 in (1,2,4)),(r,b)
count=hits=0
def check(q,d):
    global count,hits
    p=certificate(q,d)
    assert bool(p)==bool(endpoint_path(TABLE,q,3*q-d)),(q,d)
    if p:hits+=1
    count+=1
for q in range(2,321):
    for d in range(q//2):check(q,d)
for d in range(1001):
    m=2*d+1
    for q in [m+1,m+2,m+3,m+4,m+5,13*m,10**24+d]:check(q,d)
for k in range(5,161):
    for d in B:assert endpoint_path(TABLE,k*k,3*k*k-d)
for k in [5,6,7,11,26,50]:
    for d in B & {46,47,48}:
        t=3*k*k-d
        a=build(2*k,t)
        assert build(2*k,1-12*k*k-t)==[[p,-v] for p,v in a]
        a[-1][1]+=1
        reject(2*k,t,a)
for m,j,w in [(99,1,25),(101,2,103),(101,4,105)]:
    q=(m+j)*w
    off=(m*w-1)//2
    assert certificate(q,off) and q-(2*off+1)==j*w
assert not certificate(104,50)
assert certificate(105,50)
assert not certificate(106,50)
assert not certificate(10000,50)
for q,d in [(101,50),(0,0),(4,-1),(True,0)]:
    try:certificate(q,d)
    except ValueError:continue
    raise AssertionError((q,d))
print(count,'comparisons,',hits,'positive certificates,',156*len(B),'boundary tests passed')
