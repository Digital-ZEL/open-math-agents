"""Independent direct tests of the two endpoint examples."""
from itertools import combinations
from pathlib import Path
import ast,re

def prefix(G,order):
    done=set()
    future=set()
    widths=[]
    for x in order:
        assert x not in done and len(G[x])>=3
        done.add(x)
        future=(future|G[x])-done
        widths.append(len(future))
    assert max(widths)<=5
    return future

def cycles(G,k):
    def rec(start,x,seen):
        if len(seen)==k:return int(start in G[x])
        return sum(rec(start,y,seen|{y}) for y in G[x]-seen if y>start)
    return sum(rec(start,start,{start}) for start in range(len(G)))//2

def test_graph(G):
    for i,row in enumerate(G):
        assert i not in row and all(i in G[j] for j in row)
    assert not cycles(G,4) and not cycles(G,8)

def literal(name):
    return ast.literal_eval(re.search('def '+name+r' : .*? := (\[.*?\])\n',Path('WidthFive.lean').read_text(),re.S)[1])

def sharp():
    internal=[(0,1),(0,2),(1,2),(3,4),(4,5),(3,5),(6,0),(6,3),(1,4)]
    edges=[(x+7*i,y+7*i) for i in range(4) for x,y in internal]
    ports=[iter((6,2,5)) for i in range(4)]
    for i,j in combinations(range(4),2):
        edges.append((7*i+next(ports[i]),7*j+next(ports[j])))
    G=[set() for _ in range(28)]
    for a,b in edges:
        G[a].add(b)
        G[b].add(a)
    assert G==list(map(set,literal('graph')))
    assert all(len(x)==3 for x in G)
    test_graph(G)
    order=literal('order')
    assert sorted(order)==list(range(28)) and not prefix(G,order)
    w=literal('witness')
    assert len(set(w))==len(w)==16 and all(x in G[y] for x,y in zip(w,w[1:]+w[:1]))
    print('cubic example',len(G),'vertices, 16-cycles',cycles(G,16))

def end():
    a,b=Path('endpoint.txt').read_text().split('|')
    G=[{i for i in range(int(m).bit_length()) if int(m)>>i&1} for m in a.split()]
    seq=list(map(int,b.split()))
    test_graph(G)
    assert len(seq)==30 and not cycles(G,16)
    live=prefix(G,seq)
    assert len(G)==35 and len(live)==5
    assert all(not G[x]&live for x in live)
    # With five live vertices, processing one leaves at most one fresh slot.
    # Processing a fresh vertex instead leaves no fresh slot.
    attempts=0
    for x in live|{35}:
        for m in range(6):
            for old in combinations(live-{x},m):
                for new in range(1+int(x in live)):
                    H=[row.copy() for row in G]+[set()]
                    if len(H[x])+m+new<3:continue
                    for y in list(old)+([35] if new else []):
                        H[x].add(y)
                        H[y].add(x)
                    assert any(cycles(H,k) for k in (4,8,16))
                    attempts+=1
    print('30-step example, blocked continuations',attempts)
if __name__=='__main__':
    if not __debug__:raise SystemExit('assertions required')
    sharp()
    end()
