from fractions import Fraction as F
from itertools import combinations
import json
from pair import solve
if not __debug__:raise RuntimeError('enable assertions')

def verify(blocks,rows):
    z=solve(blocks,rows)
    x=sum(z['selected'],[])
    cap=sum(blocks,[])
    n=sum(cap)
    assert len(x)==26 and all(type(a)==int and 0<=a<=b for a,b in zip(x,cap))
    assert sum(x)==n//2
    def edge(i,j):
        if i//13==j//13:return (j-i)%13 in (1,5,8,12)
        return bool(rows[i]&(1<<(j-13)))
    def cost(w):
        return sum(w[i]*w[j] for i,j in combinations(range(26),2) if edge(i,j))
    assert len(set(z['core']))==13 and cost([i in z['core'] for i in range(26)])<=13
    assert cost(x)==z['induced_edges']<=F(z['initial'])<=F(n*n,50)
    return z['induced_edges']
print('example',verify(**json.load(open('example.json'))))
edges=[(i,(i+j)%13) for i in range(13) for j in (0,2,4,6)]
for n in range(53):
    r=[0]*13
    for i,j in edges[:n]:r[i]|=1<<j
    verify([[1]*13]*2,r)
    verify([[73]*13,[73]*12+[98]],r)
print('odd and unit sizes across 0 through 52 passed')
for bad in [[3]+[0]*12,[1,1]+[0]*11,[8192]+[0]*12]:
    try:solve([[1]*13]*2,bad)
    except ValueError as e:assert str(e) in ('triangle','mask')
    else:raise AssertionError
from pair import expand
if not __debug__:raise RuntimeError('enable assertions')
def slack(t):
    return 26**2*(t+1)**2-50*(13*t*t+65*t)
assert slack(73)>0>slack(72)
# Two cycles with cross offsets spaced by at least two are triangle-free.
ring=[(k+i,k+(i+1)%13) for k in (0,13) for i in range(13)]
tested=set()
for degree in range(7):
    cross=[(i,13+(i+2*j)%13) for i in range(13) for j in range(degree)]
    for skip in (0,1):
        graph=ring[skip:]+cross
        for excess in (25,26):
            for v in range(26):
                cap=[73]*26
                cap[v]+=excess
                result=expand(cap,graph,list(range(13)))
                x=sum(result['selected'],[])
                assert len(x)==26 and sum(x)==sum(cap)//2
                assert all(type(a)==int and 0<=a<=b for a,b in zip(x,cap))
                value=sum(x[i]*x[j] for i,j in graph)
                assert value==result['induced_edges']<=F(result['initial'])<=F(sum(cap)**2,50)
                tested.add((result['case'],result['method']))
assert {c for c,_ in tested}=={'paired','cheap','sparse'}
assert {m for _,m in tested}=={'given','complement','single'}
print('branches',sorted(tested))
for graph,err in [(ring+[(0,1)],'edge'),(ring+[(0,2)],'triangle'),
                  ([(0,i) for i in range(1,10)],'degree'),(ring+[(0,3)],'core edges')]:
    try:expand([73]*26,graph,list(range(13)))
    except ValueError as ex:assert str(ex)==err
    else:raise AssertionError
print('controls passed')
