"""Replay the slice exchanges. No random search or external packages required."""
from collections import Counter,defaultdict
from itertools import product
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent

def tiled(tiles,kind):
    small,(anchors,one,two)=tiles[kind]
    points=list(map(tuple,small))
    for i,j in product(range(3),repeat=2):
        if i==j==0:continue
        tile=tiles['hole' if i==j else 'full'][0]
        groups=(i,j,(-i-j)%3)
        for p in tile:
            points.append(tuple(x+4*g+3 if i!=j else x+4*g if x>=3 else x
                                for x,g in zip(p,groups)))
    return points+list(map(tuple,anchors+one+two))

def inspect(points,kind):
    assert len(set(points))==len(points)==(337 if kind=='zero' else 338)
    lines=defaultdict(list)
    for i,p in enumerate(points):
        assert len(p)==3 and all(0<=x<15 for x in p)
        for d in range(3):lines[d,p[:d]+p[d+1:]].append(i)
    assert len(lines)==(674 if kind=='zero' else 675)
    assert max(map(len,lines.values()))==2
    single=[r[0] for r in lines.values() if len(r)==1]
    count=337 if kind=='zero' else 336
    assert sorted(single)==list(range(count))
    graph={i:set() for i in single}
    for r in lines.values():
        if len(r)==2 and all(i<count for i in r):
            a,b=r
            graph[a].add(b)
            graph[b].add(a)
    expected=Counter({2:337}) if kind=='zero' else Counter({2:332,1:2,0:2})
    assert Counter(map(len,graph.values()))==expected
    sizes=[]
    while graph:
        stack=[next(iter(graph))]
        before=len(graph)
        while stack:
            stack.extend(graph.pop(stack.pop(),()))
        sizes.append(before-len(graph))
    return sorted(sizes,reverse=True)

def replay(kind):
    data=json.loads((HERE/'switches.json').read_text())
    points=tiled(data['tiles'],kind)
    initial=inspect(points,kind)
    for axis,a,b,ids in data['moves'][kind]:
        assert axis in range(3) and 0<=a<15 and 0<=b<15 and a!=b
        assert len(ids)==len(set(ids))
        for i in ids:
            assert 0<=i<(337 if kind=='zero' else 332)
            p=list(points[i])
            assert p[axis] in (a,b)
            p[axis]=a+b-p[axis]
            points[i]=tuple(p)
        final=inspect(points,kind)
    assert final==([333,4] if kind=='zero' else [330,4,1,1])
    rows=json.loads((HERE/'side15.json').read_text())
    support={(15*x+y)*15+z for x,y,z in points}
    starts=range(-337,0) if kind=='zero' else range(1,176)
    matches=[t for t,row in rows if t in starts and set(dict(row))==support]
    assert matches==list(starts)
    print(kind,initial,'to',final,'verified on',len(matches),'arrays')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    for kind in ['zero','path']:replay(kind)
