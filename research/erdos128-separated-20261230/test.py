from verify import induced
from separate import solve,F,V,E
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
def witness(blocks,links,side=None):
    d=solve(blocks,links,side)
    n=sum(map(sum,blocks))
    b=d['selected']
    assert all(0<=x<=y for m,t in zip(b,blocks) for x,y in zip(m,t))
    assert sum(map(sum,b))==n//2 and 50*F(d['initial'])<=n*n
    c=sum(m[i]*m[j] for m in b for i,j in E)
    c+=sum(b[i][a]*b[j][l] for i,j,r in links for a in V for l in V if r[a]>>l&1)
    assert c==d['induced_edges']<=F(d['initial'])<=F(n*n,50)
    return d['induced_edges']

rows=[sum(1<<((i+j)%13) for j in (0,2,4,6)) for i in V]
pairs=list(combinations(range(3),2))
for mask in range(7):
    links=[(i,j,rows) for k,(i,j) in enumerate(pairs) if mask>>k&1]
    for sizes,r in [([1,1,1],250),([4,4,2],0),([499,300,201],49)]:
        for part in __import__('itertools').permutations(sizes):
            witness([[(1000-r)*v]*12+[(1000+12*r)*v] for v in part],links)
print('three-block permutations passed')
print('three equal',witness(**json.load(open('example.json'))))
print('four equal',witness(**json.load(open('four.json'))))
m=[[1]*13]*7
links=[(0,1,rows),(2,3,rows)]
print('odd total, separated collections',witness(m,links,[0,1]))
for side,err in [(None,'inconclusive'),([0,0],'side'),([7],'side')]:
    try:solve(m,links,side)
    except ValueError as ex:assert str(ex)==err
    else:raise AssertionError
try:solve([[1]*13]*2,[(0,1,rows)])
except ValueError as ex:assert str(ex)=='inconclusive'
else:raise AssertionError
print('negative controls passed')
