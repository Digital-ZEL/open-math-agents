"""Recount terminal witnesses and audit the two external extremal lists."""
import hashlib
import json
from itertools import combinations
from pathlib import Path
import sys
import tarfile

ARCHIVE = "0424c19d8a4b00eb449b4c148d27ff38e53a9f1348850451d925b9312f6f7215"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def graph(code, n):
    require(len(code) == 1 + (n*(n-1)//2+5)//6 and ord(code[0]) == n+63, "graph6 order")
    bits = "".join(f"{ord(c)-63:06b}" for c in code[1:])
    pairs = ((i, j) for j in range(n) for i in range(j))
    return {(i, j) for (i, j), bit in zip(pairs, bits) if bit == "1"}


def neighbors(edges, n):
    a = [0]*n
    for i, j in edges:
        require(0 <= i < j < n, "malformed edge")
        a[i] |= 1 << j
        a[j] |= 1 << i
    require(all(not a[i] & a[j] for i, j in edges), "triangle")
    return a


def subsets(a, size, budget, chosen=0, start=0):
    """All subsets costing at most the budget, with their unused budget."""
    if size == 0:
        yield chosen, budget
        return
    for i in range(start, len(a)-size+1):
        left = budget - (chosen & a[i]).bit_count()
        if left >= 0:
            yield from subsets(a, size-1, left, chosen | (1 << i), i+1)


def check_witness(edges, mask, n=12):
    points = {i for i in range(24) if mask >> i & 1}
    cost = sum({i, j} <= points for i, j in edges)
    require(len(points) == n and cost <= 11, "failed twelve-set")
    return cost


def catalogue(path):
    require(hashlib.sha256(Path(path).read_bytes()).hexdigest() == ARCHIVE, "unrecognized catalogue")
    with tarfile.open(path, "r:") as archive:
        def read(name):
            return archive.extractfile(name).read().decode("ascii").splitlines()
        large, small = read("minbip23_20x.g6"), read("minbip22_17x.g6")
    require(len(set(large)) == len(large) == 6 and len(set(small)) == len(small) == 1076, "list size")
    for code in large:
        a = neighbors(graph(code, 23), 23)
        require(max(map(int.bit_count, a)) == 10, "unexpected degree at order 23")
    print("23 vertices, 6 extremal entries, all maximum degree 10")
    immediate = extensions = 0
    for code in small:
        edges = graph(code, 22)
        a = neighbors(edges, 22)
        witness = next(subsets(a, 12, 11), None)
        if witness is not None:
            check_witness(edges, witness[0])
            immediate += 1
            continue
        cheap = list(subsets(a, 11, 11))
        for mask, _ in subsets(a, 5, 0):
            if any(d.bit_count() == 8 and mask >> i & 1 for i, d in enumerate(a)):
                continue
            hit = next((u for u, spare in cheap if (mask & u).bit_count() <= spare), None)
            require(hit is not None, "unresolved extension")
            extra = {(i, 22) for i in range(22) if mask >> i & 1}
            check_witness(edges | extra, hit | (1 << 22))
            extensions += 1
    print("22 vertices,", len(small), "extremal entries,", immediate, "direct witnesses,",
          extensions, "independent five-set extensions checked")


def terminal(line):
    f, s, *fields = line.split()
    cols = list(map(int, fields))
    require(len(cols) == 10 and all(0 < c < 2**14 for c in cols), "column range")
    edges = graph(f, 14) | {(14+i, 14+j) for i, j in graph(s, 10)}
    edges.update((i, j) for j, c in enumerate(cols, 14) for i in range(14) if c >> i & 1)
    a = neighbors(edges, 24)
    for i, j in combinations(range(24), 2):
        require((i, j) in edges or a[i] & a[j], "unsaturated terminal")
    require(all(d.bit_count() == 7 for d in a), "unexpected terminal degree")
    witness = next(subsets(a, 12, 11), None)
    require(witness is not None, "unresolved terminal")
    check_witness(edges, witness[0])
    return edges, witness[0]


def main():
    catalogue(sys.argv[1])
    lines = Path(sys.argv[2]).read_text().splitlines()
    require(len(set(lines)) == len(lines) == 24, "terminal count")
    cases = json.loads(Path("projections.json").read_text())
    require([c["code"] for c in cases] == Path(sys.argv[3]).read_text().splitlines(), "profile cases")
    for case in cases:
        require(list(map(list, sorted(graph(case["code"], 13)))) == case["job"]["edges"], "profile input")
    graphs = [terminal(line) for line in lines]
    print("24 distinct assignments, each saturated, triangle-free, 7-regular and witnessed")
    ex = json.loads(Path("example.json").read_text())
    require(ex == dict(vertices=24, edges=list(map(list, sorted(graphs[0][0])))), "example")
    def relabel(line, edges):
        # Use the ten distinct F-neighborhoods as labels of the ten S vertices.
        perm = list(range(14))+list(map(int, line.split()[2:]))
        require(len(set(perm)) == len(perm), "ambiguous columns")
        return frozenset(tuple(sorted((perm[i], perm[j]))) for i,j in edges)
    require(len({relabel(l,g) for l,(g,_) in zip(lines, graphs)}) == 1, "distinct graphs")
    a = neighbors(graphs[0][0], 24)
    cheap = list(subsets(a, 12, 9))
    require(len(cheap) == 18 and all(spare == 0 for _, spare in cheap), "optimum or multiplicity")
    print("One graph up to column permutations, minimum 9 edges, 18 optimal labeled halves")
    print("First verified twelve-set", [i for i in range(24) if graphs[0][1] >> i & 1])


if __name__ == "__main__":
    main()
