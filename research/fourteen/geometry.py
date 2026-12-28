"""Reconstruct both long cycles from four small layouts and check all slice exchanges."""
from pathlib import Path
from itertools import product
from collections import defaultdict
import json
HERE=Path(__file__).resolve().parent

def tiled(tiles,c):
    points=list(map(tuple,tiles[str(c)]))
    for i,j in product(range(3),repeat=2):
        if i==j==0:continue
        tile=tiles['hole' if i==j else 'four']
        for p in tile:
            local=[x+2*int(i!=j) for x in p]
            points.append(tuple(x+4*g if x>=2 else x for x,g in zip(local,(i,j,(-i-j)%3))))
    assert len(points)==c
    if c==285:points.extend(map(tuple,tiles['fixed']))
    return points

def inspect(points,c):
    assert len(set(points))==len(points)==(294 if c==294 else 295)
    lines=defaultdict(list)
    for i,p in enumerate(points):
        assert len(p)==3 and all(0<=x<14 for x in p)
        for d in range(3):lines[d,p[:d]+p[d+1:]].append(i)
    assert len(lines)==588 and max(map(len,lines.values()))==2
    single=[r[0] for r in lines.values() if len(r)==1]
    assert sorted(single)==list(range(294 if c==294 else 291))
    graph={i:set() for i in range(c)}
    for r in lines.values():
        if len(r)==2:
            a,b=r
            if max(r)<c:
                graph[a].add(b)
                graph[b].add(a)
            else:assert c<=min(r)<291<=max(r)
    assert all(len(v)==2 for v in graph.values())
    sizes=[]
    while graph:
        stack=[next(iter(graph))]
        before=len(graph)
        while stack:stack.extend(graph.pop(stack.pop(),()))
        sizes.append(before-len(graph))
    return sorted(sizes,reverse=True)

def replay(c):
    data=json.loads((HERE/'switches.json').read_text())
    points=tiled(data['tiles'],c)
    initial=inspect(points,c)
    for axis,a,b,ids in data['moves'][str(c)]:
        assert axis in range(3) and 0<=a<14 and 0<=b<14 and a!=b
        assert len(ids)==len(set(ids))
        for i in ids:
            assert 0<=i<c
            p=list(points[i])
            assert p[axis] in (a,b)
            p[axis]=a+b-p[axis]
            points[i]=tuple(p)
        final=inspect(points,c)
    assert final==[c]
    rows=json.loads((HERE/'side14.json').read_text())
    support={(14*x+y)*14+z for x,y,z in points}
    starts=[t for t in range(-293,148) if t] if c==294 else list(range(148,162))
    matches=[t for t,row in rows if t in starts and set(dict(row))==support]
    assert matches==starts
    print(initial,'to',final,'matched',len(matches),'arrays')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    for c in (294,285):replay(c)
