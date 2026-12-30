"""Check the five-row deficit bound at order 28, maximum degree eight or nine."""
from itertools import combinations
from pathlib import Path
import os
import subprocess


def graphs(n):
    # Independence at most four gives degree at most four. If a vertex
    # has nine nonneighbors those contain an independent four-set.
    command = [os.getenv("GENG", "nauty-geng"), "-qtD4", "-d"+str(max(0, n-9)), str(n)]
    for code in subprocess.check_output(command).splitlines():
        if code[0] != 63+n or len(code) != 1+(n*(n-1)//2+5)//6:
            raise ValueError("graph6 order or length")
        bits = "".join(f"{c-63:06b}" for c in code[1:])
        adj = [set() for _ in range(n)]
        pairs = ((i, j) for j in range(n) for i in range(j))
        for (i, j), b in zip(pairs, bits):
            if b == "1":
                adj[i].add(j)
                adj[j].add(i)
        yield adj


def capacities(adj):
    """Every five-set S needs at least one edge plus its weight deficit."""
    for group in combinations(range(len(adj)), 5):
        edges = sum(j in adj[i] for i, j in combinations(group, 2))
        yield group, edges-1


def assignments(n, rules, target):
    # Try all labeled 0,1,2 deficits summing to target. Prefix rejection
    # works because adding more deficit cannot restore a failed inequality.
    by_row = [[i for i, (group, _) in enumerate(rules) if v in group] for v in range(n)]
    slack = [cap for _, cap in rules]

    def visit(v, left):
        if left == 0:
            return 1
        if left > 2*(n-v):
            return 0
        total = 0
        for take in range(min(2, left, min(slack[i] for i in by_row[v]))+1):
            for i in by_row[v]:
                slack[i] -= take
            total += visit(v+1, left-take)
            for i in by_row[v]:
                slack[i] += take
        return total

    return visit(0, target)


def run():
    rows = []
    for n in range(7, 14):
        count = eligible = maximal = bad = 0
        for adj in graphs(n):
            count += 1
            if any(j not in adj[i] and not adj[i] & adj[j] for i, j in combinations(range(n), 2)):
                continue
            maximal += 1
            rules = list(capacities(adj))
            if min(c for _, c in rules) < 0:
                continue
            eligible += 1
            if n == 13:
                # At degree nine, 39 incidences cannot fit into nine sets
                # of size four. At degree eight every six need four edges.
                bad += assignments(n, rules, 1)
                bad += int(all(sum(j in adj[i] for i, j in combinations(group, 2)) >= 4
                               for group in combinations(range(n), 6)))
            else:
                bad += assignments(n, rules, 13-n)
        rows.append((n, count, maximal, eligible, bad))
        if bad:
            raise ValueError(rows[-1])
    return "".join(" ".join(map(str, r))+"\n" for r in rows)


if __name__ == "__main__":
    text = run()
    if text != Path("light-counts.txt").read_text():
        raise ValueError("unexpected graph counts")
    print(text, end="")
