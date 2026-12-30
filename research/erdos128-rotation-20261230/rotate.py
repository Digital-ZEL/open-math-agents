"""Exact cyclic template test for subgraphs of blow-ups of C13(1,5)."""
from fractions import Fraction
from itertools import combinations
from round_half import round_half
import json,sys

H=[(i,j) for i,j in combinations(range(13),2) if j-i in (1,5,8,12)]
T=(0,0,2,0,0,2,1,0,2,2,0,2,2)
R=[T[i:]+T[:i] for i in range(13)]

def choose(m):
    if len(m)!=13 or any(type(v)!=int or v<0 for v in m):
        raise ValueError('sizes')
    n=sum(m)
    cost,w=min((sum(m[i]*m[j]*w[i]*w[j] for i,j in H),w) for w in R
               if sum(a*b for a,b in zip(m,w))>=n)
    if 50*cost>4*n*n:
        raise ValueError('template inconclusive')
    return w

def solve(labels,edges):
    if any(type(k)!=int or not 0<=k<13 for k in labels):
        raise ValueError('label')
    for i,j in edges:
        if any(type(k)!=int or not 0<=k<len(labels) for k in (i,j)) or abs(labels[i]-labels[j]) not in (1,5,8,12):
            raise ValueError('edge')
    w=choose([labels.count(k) for k in range(13)])
    return round_half(len(labels),edges,[Fraction(w[i],2) for i in labels])

if __name__=='__main__':
    print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
