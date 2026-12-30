from fractions import Fraction as F
from itertools import combinations
import json
from pair import solve
from enumerate_links import run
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
    verify([[149]*13,[149]*12+[174]],r)
print('odd and unit sizes across 0 through 52 passed')
for bad in [[3]+[0]*12,[1,1]+[0]*11,[8192]+[0]*12]:
    try:solve([[1]*13]*2,bad)
    except ValueError as e:assert str(e) in ('triangle','mask')
    else:raise AssertionError
def slack(t):return 26**2*(t+1)**2-50*(13*t*t+104*t+F(169,4))
assert slack(149)>=0>slack(148)
admissible=[]
for d in range(1,7):
    for m in range(2,2*d+1):
        bmin={11:4,12:9}.get(m,int(m>8))
        low=(26-m)*(d-1)
        if d==2 and m<4:low+=6-(m-1)
        if low<=14*d-2*(2*d-m)-2*bmin:
            admissible.append((d,m))
assert admissible==[(d,2*d) for d in range(1,6)]
print('deficit screen',admissible)
print('controls passed')
run()
