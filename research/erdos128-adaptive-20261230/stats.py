from regular import *
W=[tuple(2*int(i in B)+int(i==j) for i in V) for B,j,C in map(option,P)]
def scores(r):
    bs=[[sum(w[j] for j in V if u>>j&1) for u in r] for w in W]
    return [[sum(i*j for i,j in zip(a,b)) for b in bs] for a in W]
def canonrows(r):
    return min(tuple(m[r[i]] for i in p) for m in maps for p in P)
