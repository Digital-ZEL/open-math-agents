def cycles(G,k):
    def rec(start,x,seen):
        if len(seen)==k:return int(start in G[x])
        return sum(rec(start,y,seen|{y}) for y in G[x]-seen if y>start)
    return sum(rec(start,start,{start}) for start in range(len(G)))//2

import ast,re
from pathlib import Path
if not __debug__:raise SystemExit('assertions required')
def literal(file,name):
    return ast.literal_eval(re.search('def '+name+r' : .*? := (\[.*?\])\n',Path(file+'.lean').read_text(),re.S)[1])
def verify(G,seq,w,live,k):
    n=len(G)
    assert sorted(seq)==sorted(set(range(n))-live)
    assert all(i not in m and all(i in G[j] for j in m) for i,m in enumerate(G))
    assert all(len(G[x])>=3 for x in seq)
    assert all(G[x] and not G[x]&live for x in live)
    widths=[]
    for t in range(1,len(seq)+1):
        b=set.union(*(G[j] for j in seq[:t]))-set(seq[:t])
        widths.append(len(b))
    assert b==live and max(widths)==w
    assert all(not cycles(G,l) for l in [3,4,8,16] if l<=k)
    print(n,'vertices, width',w,'processed',len(seq),'avoids triangles and powers through',k)
P=[set() for _ in range(10)]
for i in range(5):
    for x,y in [(i,(i+1)%5),(5+i,5+(i+2)%5),(i,i+5)]:
        P[x].add(y)
        P[y].add(x)
verify(P,[0,1,2,3,5,8,4,6,7,9],5,set(),4)
assert cycles(P,8)>0
G=list(map(set,literal('SharpSix','graph')))
verify(G,literal('SharpSix','order'),6,set(),8)
assert all(len(m)==3 for m in G) and cycles(G,16)==720
seen={0}
for _ in G:seen|=set.union(*(G[x] for x in seen))
assert seen==set(range(50))
assert [(i,j) for i in range(25) for j in G[i] if j>=25]==[(13,38)]
assert all({j+25 for j in G[i] if j<25}==G[i+25]-{13} for i in range(25))
H=list(map(set,literal('TriangleEight','graph')))
verify(H,literal('TriangleEight','order'),8,set(range(8)),16)
