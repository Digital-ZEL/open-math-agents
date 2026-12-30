"""Construct weights from a supplied C5 labeling, then round them exactly."""
from fractions import Fraction as Q
from round_half import round_half
import json,sys

def weights(m):
    if len(m)!=5 or any(type(i)!=int or i<0 for i in m):
        raise ValueError("group sizes")
    n=sum(m)
    a=max(range(5),key=lambda i:m[i]+m[(i+2)%5])
    b=(a+2)%5
    if m[a]>m[b]:
        a,b=b,a
    d=(a-1 if (b-a)%5==2 else a+1)%5
    s=m[a]+m[b]
    w=[Q(0)]*5
    w[a]=w[b]=Q(1)
    if 2*s<n:
        w[d]=Q(n-2*s,2*m[d])
    return w

def solve(labels,edges):
    n=len(labels)
    if any(type(i)!=int or not 0<=i<5 for i in labels):
        raise ValueError("label")
    for i,j in edges:
        if any(type(k)!=int or not 0<=k<n for k in (i,j)) or (labels[i]-labels[j])%5 not in (1,4):
            raise ValueError("edge incompatible with labels")
    w=weights([labels.count(i) for i in range(5)])
    return dict(group_weights=list(map(str,w)),**round_half(n,edges,[w[i] for i in labels]))

if __name__=='__main__':
    print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
