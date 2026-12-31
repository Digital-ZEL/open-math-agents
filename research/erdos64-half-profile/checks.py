from itertools import product
from fractions import Fraction as F
def peak(c,offset):
    return (252*c)**c < (24*c+offset)**c*(c+1)**(c+1)
assert all(peak(c,49) for c in range(1,11))
assert not peak(2,48)
assert 24*11+49>252
# Every legal first peel and residual target. Reversing a split of floor(n/2)
# changes that target by at most one, including odd orders.
trials=0
for n in range(1,160):
    for a in range(1,n//2+1):
        for t in range(n+1):
            u=t if t<=n-a else t-a
            assert 0<=u<=n-a
            trials+=1
    for r in range(1,n+1):
        for t in range(r+1):
            h=(n+1)//2
            if 0<=h-t<=n-r:
                x=h-t if 2*t<=r else n-r-(h-t)
                assert -1<=n//2-x and 2*(n//2-x)<=r
assert 5>9-6 and 5<6
# All neighbour group multiplicities via restricted growth strings.
def partitions(k,s=()):
    if len(s)==k:
        yield s
    else:
        for i in range(max(s,default=-1)+2):
            yield from partitions(k,s+(i,))
tests=0
for c in range(8):
    for s in partitions(c):
        d=len(set(s))
        for q in [F(1,3),F(3,5),F(7,10)]:
            mixed=0
            for bits in product([0,1],repeat=d):
                if any(not bits[i] for i in s):
                    mixed+=q**(1+sum(bits))*(1-q)**(d-sum(bits))
            assert mixed<=q*(1-q**c)
            tests+=1
print('peels',trials,'mixed cases',tests,'peak checks and controls passed')

# Check the boundary inclusion in actual graphs with a fixed order of peeling.
# Two peeled pieces of sizes 2 and 1 followed by three core vertices.
from itertools import combinations
edges=list(combinations(range(6),2))
piece=[0,0,1,2,2,2]
bad=cases=0
for mask in range(1<<len(edges)):
    adj=[0]*6
    marks=0
    for k,(i,j) in enumerate(edges):
        if mask>>k&1:
            adj[i]|=1<<j
            adj[j]|=1<<i
            if piece[i]!=piece[j]:marks|=1<<j
    for colours in range(32):
        red=(3 if colours&1 else 0) | ((colours>>1)<<2)
        for clean in (False,True):
            S=red&~marks if clean else red
            boundary=internal=0
            for i in range(6):
                if S>>i&1:
                    boundary|=adj[i]
                    if i>=3:internal|=adj[i]&56
            violation=boundary&~(S|marks|internal)
            if clean:
                assert not violation
                cases+=1
            elif violation:bad+=1
assert bad>0
print('boundary tests',cases,'failed without cleaning',bad)
