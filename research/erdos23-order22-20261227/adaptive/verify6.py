"""Classify six-vertex graphs independently by deleting entire orbits."""
from itertools import combinations, permutations
from pathlib import Path
import ast
edges=[(i,j) for i in range(6) for j in range(i)]
bits={frozenset(e):1<<i for i,e in enumerate(edges)}
def b(i,j):return bits[frozenset((i,j))]
forbidden=[b(i,j)|b(j,k)|b(k,i) for i,j,k in combinations(range(6),3)]
remaining={m for m in range(1<<len(edges)) if all(m&t!=t for t in forbidden)}
largest=set()
while remaining:
 m=min(remaining)
 pairs=[(i,j) for i,j in edges if m&b(i,j)]
 orbit={sum(b(p[i],p[j]) for i,j in pairs) for p in permutations(range(6))}
 assert orbit<=remaining
 remaining-=orbit
 largest.add(max(orbit,key=lambda x:tuple((x>>i)&1 for i in range(len(edges)))))
expected=ast.literal_eval(Path('Moves.lean').read_text().split('def expected : List Nat := ')[1])
assert sorted(largest)==expected
print('All six-vertex representatives matched:',len(largest))
