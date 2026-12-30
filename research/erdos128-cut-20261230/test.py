from cut import *
from obstruction import homs,P
from itertools import combinations
from pathlib import Path
if not __debug__:raise RuntimeError('enable assertions')
def verify(g):
    r=solve(**g)
    n=len(g['block'])
    s=set(r['subset'])
    assert len(s)==n//2 and s<=set(range(n))
    assert sum(i in s and j in s for i,j in g['edges'])==r['induced_edges']<=n*n//50
    return r
def reject(g,why):
    try:solve(**g)
    except ValueError as ex:assert str(ex)==why
    else:raise AssertionError('invalid input accepted')
H=sorted(E)
maps=homs()
assert len(maps)==52 and set(maps)==set(P)
match=[(0,0),(1,2),(2,4)]
def fit(p,q,links):
    return all(tuple(sorted((p[i],q[j]))) in E for i,j in links)
assert not any(fit(p,q,match) for p in maps for q in maps)
assert all(any(fit(p,q,s) for p in maps for q in maps) for s in combinations(match,2))
print('52 endomorphisms, 2704 map pairs excluded. Each two-link submatching maps.')
def pair(links):
    return dict(block=[1]*13+[2]*13,labels=list(V)*2,
                edges=H+[(13+i,13+j) for i,j in H]+[(i,j+13) for i,j in links])
r=verify(pair(match))
print('Two copies',r['charge'],r['limit'],r['induced_edges'])
more=match+[(3,6),(4,8),(5,10),(6,12)]
verify(pair(more[:6]))
reject(pair(more),'partition inconclusive')
assert all(not all(tuple(sorted((p[i],v))) in E for i in (0,2,4)) for p in maps for v in V)
g=dict(block=[1]*13+[0]*5,labels=list(V)+[None]*5,
       edges=H+[(i,13) for i in (0,2,4)]+[(13+i,13+(i+1)%5) for i in range(5)])
r=verify(g)
print('Cycle extension',r['charge'],r['limit'],r['induced_edges'])
assert r['charge']==613 and r['limit']==648
reject(dict(g,edges=g['edges']+[(0,14)]),'triangle')
reject(dict(g,edges=g['edges']+[(0,2)]),'C13 edge')
reject(dict(g,edges=g['edges']+[(1,0)]),'simple graph')
reject(dict(g,edges=g['edges']+[(1,15)]),'partition inconclusive')
verify(dict(block=[],labels=[],edges=[]))
for t in range(1,5):
    verify(dict(block=[i for i in g['block'] for _ in range(t)],
                labels=[i for i in g['labels'] for _ in range(t)],
                edges=[(i*t+a,j*t+b) for i,j in g['edges'] for a in range(t) for b in range(t)]))
print('Controls passed including balanced blow-ups of orders 18, 36, 54 and 72')
assert json.loads(Path('example.json').read_text())==json.loads(json.dumps(g))
# A core with four copies of each label and a Mycielski extension on one transversal.
assert all(any(e in E for e in combinations(t,2)) for t in combinations(V,5))
colors=[0,1,0,1,0,1,2,0,1,2,0,1,2]
def color(i):
    if i==13:return True
    for k in range(4):
        if all(colors[j]!=k for j in range(i) if (j,i) in E):
            colors[i]=k
            if color(i+1):return True
    return False
assert color(0) and all(colors[i]!=colors[j] for i,j in H)
def extension(a):
    labels=[i%13 for i in range(a)]
    return dict(block=[1]*a+[0]*14,labels=labels+[None]*14,
                edges=[(i,j) for i,j in combinations(range(a),2) if tuple(sorted((labels[i],labels[j]))) in E]+
                [(i,a+j) for i in V for j in V if tuple(sorted((i,j))) in E]+[(a+i,a+13) for i in V])
reject(extension(45),'partition inconclusive')
for a in (46,52):
    r=verify(extension(a))
    print('Mycielski extension',a+14,'vertices',r['charge'],r['limit'],r['induced_edges'],'edges')
print('Proper coloring of H',colors)
