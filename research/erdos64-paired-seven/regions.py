"""Enumerate paired bare seven-cycles and their turn costs."""
from itertools import product

def graph(t):
    n=2
    g=[{i-i%7+(i+1)%7,i-i%7+(i+6)%7} for i in range(7*n)]
    for i,j in t:g[i].add(j+7);g[j+7].add(i)
    return g

def paths(g,x,y):
    def go(i,S):
        if i==y:yield len(S)
        else:
            for j in g[i]-S:yield from go(j,S|{j})
    return frozenset(go(x,{x}))
A=[(2,7),(2,6,7),(3,4,6,7),(3,4,5,6,7)]
Y=A+[(3,6),(4,5),(3,5,6),(4,5,6),(4,5,6,7)]
ts=[((0,0),(1,3)), ((0,0),(1,3),(3,1)),
                ((0,0),(2,2)), ((0,0),(2,2),(3,6))]
ps=[];turn=[]
for t in ts:
    g=graph(t)
    p=[i for i,s in enumerate(g) if len(s)==2];ps.append(p)
    turn.append({(i,j):tuple(sorted(paths(g,i,j))) for i in p for j in p if i!=j})
Z=sorted(set(w for d in turn for w in d.values()))
S=[tuple(int(c,16) for c in w) for w in '678abc 5678abcd 6789abc 45689bce'.split()]

def usable(k,j):
    return not (k==0 and j==12 or k==2 and j in (1,8))


def canonical(t):
    return min(tuple(sorted(((a*x+b)%7,(c*y+d)%7) for x,y in r))
               for r in [t,[(y,x) for x,y in t]]
               for a,c in product((1,-1),repeat=2)
               for b,d in product(range(7),repeat=2))


def classify_regions():
    # Rotate one edge to (0,0), grow every possible ordered matching.
    seen=set()
    def grow(t):
        g=graph(t)
        if len(t)>=2:
            seen.add(canonical(t))
        for i,j in product(range(7),repeat=2):
            if len(g[i])==len(g[7+j])==2 and not paths(g,i,7+j)&{4,8}:
                grow(t+((i,j),))
    grow(((0,0),))
    assert seen==set(map(canonical,ts))
    for k,p in enumerate(ps):
        for i in p:
            assert any(i!=j and usable(k,j) and turn[k][i,j] in S for j in p)
    print(len(seen),'symmetry classes,',len(Z),'closing sets')
