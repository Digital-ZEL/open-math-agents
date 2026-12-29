"""Check two inequivalent optimal arrays with exactly the same interval."""
from collections import Counter, defaultdict
import json
from pathlib import Path
from middle import build
from side48 import construct, minimum
from verify import check, require


def components(cells):
    lines = defaultdict(list)
    for i,(p,v) in enumerate(cells):
        for a in range(3):
            lines[a,*p[:a],*p[a+1:]].append(i)
    require(Counter(map(len,lines.values()))=={1:3456,2:3456}, "line sizes")
    adj = [set() for _ in cells]
    for ids in lines.values():
        if len(ids)==2:
            u,v = ids
            adj[u].add(v)
            adj[v].add(u)
    require(all(len(s)==2 for s in adj), "bad degree")
    left = set(range(len(cells)))
    sizes = Counter()
    while left:
        stack = [left.pop()]
        length = 0
        while stack:
            i = stack.pop()
            length += 1
            for j in adj[i]:
                if j in left:
                    left.remove(j)
                    stack.append(j)
        sizes[length] += 1
    return dict(sizes)


if __name__=="__main__":
    for a in [6,-6917,288,-7199,-3411,-3500]:
        one = construct(a)
        many = build(48,a)[1]
        require(check(48,a,one)==check(48,a,many)==minimum(a)==3456,"minimum")
        require(components(one)=={3456:1} and components(many)=={6:576},"components")
        if a==6:
            for key,cells in [("long",one),("short",many)]:
                path = Path(__file__).with_name(f"Cube-48-6-{key}.json")
                require(json.loads(path.read_bytes())==cells,"example mismatch")
    print("Six intervals checked. Each has one long-cycle array and one with 576 six-cycles.")
