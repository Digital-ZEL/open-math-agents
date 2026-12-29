from itertools import product,combinations
from math import gcd,lcm
def edges(v):return v+[x+y for x,y in zip(v,v[1:]+v[:1])]
def canon(v):
 out=[]
 for w in [v,[(a+s,-s) for a,s in v]]:
    for r in (w,w[::-1]):
        out += [tuple(r[i:]+r[:i]) for i in range(6)]
 return min(out)
def check(v):
 a,s=map(list,zip(*v))
 A,S=edges(a),edges(s)
 pairs=[]
 for i,j in combinations(range(12),2):
    if i//6!=j//6:continue
    x,y=sorted((A[i],A[i]+S[i]))
    u,w=sorted((A[j],A[j]+S[j]))
    if max(x,u)<min(y,w):
        g=gcd(S[i],S[j])
        pairs.append((i,j,gcd(g,A[i]-A[j])))
 n=lcm(*(g for i,j,g in pairs))
 total=0
 for b in product(range(n),repeat=5):
    B=edges([0,*b])
    if all((B[i]-B[j])%g for i,j,g in pairs):total+=1
 return n,total
if __name__=='__main__':
 shapes=set()
 for row in open('shapes'):
    r=list(map(int,row.split()))
    shapes.add(canon(list(zip(r[::2],r[1::2]))))
 for v in sorted(shapes):print(v,check(v))
