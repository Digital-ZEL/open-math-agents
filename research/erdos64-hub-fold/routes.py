"""Reproduce the modular construction with arbitrary ordered triple costs."""
# Modular tests carried forward from Digital-ZEL research PR 130.
from itertools import product
from random import Random
from functools import lru_cache

def reach(q,changes):
    found={0:()}
    for i,c in enumerate(changes):
        for v,indices in list(found.items()):
            found.setdefault((v+c)%q,indices+(i,))
    return found

def exhaustive():
    cases=0
    for q in (2,4,8):
        for changes in product(range(1,q,2),repeat=q-1):
            assert len(reach(q,changes))==q
            cases+=1
    assert len(reach(8,[2]*7))==4
    assert 7 not in reach(8,[1]*6)
    return cases

def construct(q,d,seed):
    # All costs reduce to a constant plus a telescoping difference mod d.
    rng=Random(seed)
    @lru_cache(None)
    def phi(a,b): return rng.randrange(q)
    @lru_cache(None)
    def cost(a,b,c):
        return (1+phi(a,b)-phi(b,c)+d*rng.randrange(q))%q
    def value(C):
        return sum(cost(C[i-2],C[i-1],C[i]) for i in range(len(C)))%q
    C=list(range(8))*q
    assert value(C)==0
    for i in range(len(C)):
        C[i]=8+2*i+i%2
        assert value(C)%d==0
    assert len(set(C))==8*q
    if d==q:return
    changes=[]
    swaps=[]
    for j in range(q//d-1):
        i=8*j+2
        old=C[i]
        for attempt in range(200):
            new=100*q+400*j+2*attempt
            a,b,x,e,f=C[i-2:i+3]
            diff=(cost(a,b,new)+cost(b,new,e)+cost(new,e,f)
                  -cost(a,b,x)-cost(b,x,e)-cost(x,e,f))%q
            if diff%(2*d)==d:break
        else:raise AssertionError('no test switch')
        before=value(C)
        C[i]=new
        assert (value(C)-before)%q==diff
        C[i]=old
        changes.append(diff//d)
        swaps.append((i,new))
    plan=reach(q//d,changes)
    assert len(plan)==q//d
    for j in plan[(-value(C)//d)%(q//d)]:
        i,new=swaps[j]
        C[i]=new
    assert value(C)==0 and len(set(C))==8*q
    assert all(v%2==i%2 for i,v in enumerate(C))

print('ordered unit sequences',exhaustive())
cases=0
for k in range(1,7):
    for v in range(k+1):
        for seed in range(5):
            construct(2**k,2**v,seed)
            cases+=1
print('constructed cycles',cases)
# Exponent comparisons at a deliberately small R, independent of existence.
for R in (16,64,1024):
    M=R**100
    assert 2*R**8*R**57 < R**67
    assert R**67*(R**8+1)+3*M*(R**8+1)**2 <= R**120
    assert (4*R**28+2*R)*R**68 < R**97
    assert 2*R**8*R**2 < R**57
    assert 10*R**3-R**3-R**2 >= 5*R**3
    assert 8*10*R**3 <= 100*R**3
    assert 5*R**3//(2*R) >= R**2
    assert 2*R**2*100*R**3 <= R**35
for j in range(1,20):
    assert 2**j%3
print('size comparisons and odd modulus control passed')

# K4,4 with subdivided edges and an apex. Check every set of full groups.
from itertools import combinations
base=[(i,j) for i in range(4) for j in range(4,8)]
graph=[set() for _ in range(41)]
for k,(a,b) in enumerate(base):
    u=8+2*k
    for i,j in [(a,u),(u,u+1),(u+1,b),(40,u),(40,u+1)]:
        graph[i].add(j)
        graph[j].add(i)
assert min(map(len,graph))==3
used=set()
for a in range(8):
    x,y,z,w=sorted(graph[a])
    for i,j in [(x,y),(z,w)]:
        for edge in [(a,i),(i,40),(40,j),(j,a)]:
            assert edge[1] in graph[edge[0]]
            assert tuple(sorted(edge)) not in used
            used.add(tuple(sorted(edge)))
assert len(used)==64
tested=0
for n in range(5):
    for subset in combinations(range(8),n):
        cut=sum((a in subset)!=(b in subset) for a,b in base)
        assert 4*cut>=n
        tested+=1
print('apex example',len(used)//4,'edge-disjoint four-cycles, group cuts',tested)
