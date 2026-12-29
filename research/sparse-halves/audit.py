"""Rebuild every terminal graph and recount one sparse half in it."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys


def require(condition, msg):
    if not condition:
        raise ValueError(msg)


def check(line, d, n=22):
    code, *fields = line.split()
    t = n-1-d
    require(ord(code[0])-63 == t and len(fields)==d+2, "wrong order or row length")
    bits = "".join(format(ord(c)-63, "06b") for c in code[1:])
    require(len(bits)==6*((t*(t-1)//2+5)//6), "graph6 width")
    # T is 0,...,t-1, A is t,...,n-2, and n-1 is the pivot.
    edges = {(i,j) for (j,i),b in zip(((j,i) for j in range(t) for i in range(j)),bits) if b=="1"}
    *columns, residual, take = map(int,fields)
    require(take in (0,1) and all(0<=c<2**t for c in [residual]+columns), "mask range")
    for j,c in enumerate(columns,t):
        edges.add((j,n-1))
        edges.update((i,j) for i in range(t) if c>>i & 1)
    adj = [set() for _ in range(n)]
    for a,b in edges:
        adj[a].add(b)
        adj[b].add(a)
    require(max(map(len,adj))==d,"maximum degree")
    for i,j in combinations(range(n),2):
        if i in adj[j]:
            require(not (adj[i]&adj[j]),"triangle")
        elif n==22:
            require(bool(adj[i]&adj[j]),"unsaturated nonedge")
    vertices = {i for i in range(t) if residual>>i & 1}
    if take:
        vertices.add(n-1)
    need = n//2-len(vertices)
    require(0<=need<=d,"bad completion size")
    chosen = sorted(range(t,n-1),key=lambda i:len(adj[i]&vertices))[:need]
    vertices.update(chosen)
    num = sum(i in vertices and j in vertices for i,j in edges)
    require(len(vertices)==n//2 and num<=n*n//50,"invalid witness")
    return num


def audit(folder):
    folder=Path(folder)
    small = Counter()
    for raw in (folder/"small.txt").read_text().splitlines():
        n,d,t,graphs,retained,leaves,unresolved = map(int,raw.split())
        rows=(folder/f"small-{n}-{d}.rows").read_text().splitlines()
        require(len(rows)==leaves and not unresolved,"small graph counts")
        for row in rows:
            check(row,d,n)
        small[n]+=len(rows)
    print("through 20",sum(small.values()),"witnesses",sorted(small.items()))
    files = [(f"seven-{j}",7) for j in range(4)]+[("eight",8)]
    for stem,d in files:
        counts = Counter()
        for line in (folder/(stem+".rows")).read_text().splitlines():
            counts[check(line,d)] += 1
        row=(folder/(stem+".txt")).read_text().splitlines()[-1].split()
        require(row[0]=="complete" and int(row[1])==int(row[3])==sum(counts.values())
                and row[-2:]==["unresolved","0"] and counts, "terminal counts")
        print(stem,sum(counts.values()),"edge counts",sorted(counts.items()))


if __name__=="__main__":
    audit(sys.argv[1])
