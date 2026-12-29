"""Rebuild every terminal graph and recount one sparse half in it."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys


def require(condition, msg):
    if not condition:
        raise ValueError(msg)


def check(line, d, n=24):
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
        else:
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
    total=0
    for j in range(6):
        counts=Counter()
        lines=(folder/f"{j}.rows").read_text().splitlines()
        for line in lines:
            counts[check(line,9)]+=1
        meta=(folder/f"{j}.txt").read_text().splitlines()[-1].split()
        require(meta[0]=="complete" and int(meta[1])==int(meta[3])==len(lines)
                and meta[-2:]==["unresolved","0"],"counts")
        print(j,len(lines),sorted(counts.items()))
        total+=len(lines)
    require(total==3816,"coverage")
    print("verified",total,"twelve-sets")


if __name__=="__main__":
    audit(sys.argv[1])
