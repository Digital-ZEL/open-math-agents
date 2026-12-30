from verify import induced
from anchor import solve,F,V,E
from itertools import combinations
import json
if not __debug__:raise RuntimeError('enable assertions')
assert len(E)==26 and all(induced(t) for t in combinations(V,5))

def bound(x,r):
    return (26+F(65,4)*r*r)*(x*x+(F(1,2)-x)**2)
for x,r in [(300,0),(299,49),(290,149),(280,200),(260,247),(250,250)]:
    assert bound(F(x,1000),F(r,1000))<=F(169,50)
assert bound(F(3,10),F(1,175))>F(169,50)
assert bound(F(1,4),F(26,100))>F(169,50)
def witness(blocks,links):
    d=solve(blocks,links)
    n=sum(map(sum,blocks))
    b=d['selected']
    assert all(0<=x<=y for m,t in zip(b,blocks) for x,y in zip(m,t))
    assert sum(map(sum,b))==n//2 and d['theorem_applies']
    c=sum(m[i]*m[j] for m in b for i,j in E)
    c+=sum(b[i][a]*b[j][l] for i,j,r in links for a in V for l in V if r[a]>>l&1)
    assert c==d['induced_edges']<=F(d['initial'])<=F(n*n,50)
    return d['mode']

rows=[sum(1<<((i+j)%13) for j in (0,2,4,6)) for i in V]
pairs=list(combinations(range(4),2))
counts={}
for mask in range(64):
    links=[(i,j,rows) for k,(i,j) in enumerate(pairs) if mask>>k&1]
    if any(all((i,j,rows) in links for i,j in combinations(t,2)) for t in combinations(range(4),3)):continue
    for sizes,eps in [([1]*4,250),([299,280,220,201],49),([300,300,200,200],0),([280,250,250,220],200)]:
        blocks=[[(1000-eps)*v]*12+[(1000+12*eps)*v] for v in sizes]
        mode=witness(blocks,links)
        counts[mode]=counts.get(mode,0)+1
assert sum(counts.values())==41*4 and len(counts)==2
print('four-block tests',counts)
for n in range(34,53):
    r=[0]*13
    for a,b in [(a,b) for a in V for b in V if rows[a]>>b&1][:n]:r[a]|=1<<b
    witness([[3]*12+[16]]*4,[(i,(i+1)%4,r) for i in range(4)])
print('cycle link sizes 34 through 52 passed')
for i in (1,3):
    witness([[v]*13 for v in (299,240,220,190,52)],[(0,j,rows) for j in range(1,i+1)])
for links,err in [([(0,1,[3]+[0]*12)],'label triangle'), ([(0,1,rows),(1,2,rows),(0,2,rows)],'label triangle'), ([(0,1,[8192]*13)],'link mask')]:
    try:solve([[1]*13]*4,links)
    except ValueError as ex:assert str(ex)==err
    else:raise AssertionError
print('odd totals and negative controls passed')
print('example',witness(**json.load(open('example.json'))))
identity=[1<<i for i in V]
shift=[1<<((i+1)%13) for i in V]
try:solve([[1]*13]*4,[(0,1,identity),(1,2,identity),(0,2,shift)])
except ValueError as exc:assert str(exc)=='neighbors not independent'
else:raise AssertionError
# A triangle among nonneighbors of the first largest block is allowed.
assert witness([[1]*13]*4,[(1,2,identity),(2,3,identity),(1,3,shift)])=='nonneighbors'
print('local independence controls passed')
