"""Cross-check Lean output against an independent generator, including a deletion test."""
from pathlib import Path
from ast import literal_eval
import networkx as nx
import subprocess,os
if not __debug__: raise RuntimeError("Enable assertions")
def geng(*args):
    r=subprocess.run([os.environ.get("GENG","nauty-geng"),*args],check=True,capture_output=True)
    return [nx.from_graph6_bytes(x) for x in r.stdout.splitlines()]
def decode(x):
    G=nx.empty_graph(9)
    for i in range(9):
        for j in range(i):
            if x>>(9*i+j)&1:G.add_edge(i,j)
    assert sum(1<<(9*max(i,j)+min(i,j)) for i,j in G.edges)==x
    assert 18<=G.number_of_edges()<=27 and max(dict(G.degree()).values())<=6
    assert not any(nx.triangles(G).values())
    return G
s,t,u,keys=map(literal_eval,Path('cases.checked').read_text().splitlines())
assert t==tuple(len(geng('-t',str(n))) for n in (4,5,6))
from itertools import combinations
edge=list(combinations(range(5),2))
def ok(mask):
    g=nx.empty_graph(5)
    g.add_edges_from(e for k,e in enumerate(edge) if mask>>k&1)
    return not any(nx.triangles(g).values())
assert u==sum(map(ok,range(1<<len(edge))))
assert all(x>=y for x,y in zip(s,t)) and s[-1]>t[-1]
refs=geng('-tD6','9','18:27')
def label(x):
    g=decode(x)
    i,=[i for i,h in enumerate(refs) if nx.is_isomorphic(g,h)]
    return i
classes=[label(x) for x in keys]
assert len(refs)>1 and set(classes)==set(range(len(refs)))
survivors=[x for x in keys if label(x)!=0]
assert {label(x) for x in survivors}!=set(range(len(refs)))
print('Swaps',s,'full permutations',t,'five without pruning',u)
print('Order nine',len(keys),'outputs cover',len(refs),'classes, multiplicities',[classes.count(i) for i in range(len(refs))])
