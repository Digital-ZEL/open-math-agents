"""Audit saved witnesses or reproduce the two catalogues and both searches in each case."""

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from itertools import combinations
import json
import os
from pathlib import Path
import subprocess
import tempfile

from cores import ROOT, generate, verify, require


def edge_list(g):
    return [[i, j] for i, j in combinations(range(28), 2) if g[i] >> j & 1]


def audit_one(case, g, half):
    require(
        case in (1, 2) and len(g) == 28 and all(type(v) == int and 0 <= v < 2**28 for v in g),
        "graph",
    )
    adj = [{j for j in range(28) if v >> j & 1} for v in g]
    for i, row in enumerate(adj):
        require(len(row) == 8 and i not in row, "degree")
        for j in range(i):
            require((j in row) == (i in adj[j]), "asymmetry")
            common = len(row & adj[j])
            require(common == 0 if j in row else common >= case, "triangle or codegree")
    if case == 1:
        require(adj[26] & adj[27] == {25} and 27 not in adj[26], "marked path")
    else:
        require(
            27 in adj[26] and min(len(adj[i] & adj[27]) for i in adj[26] - {27}) == 2,
            "marked edge",
        )

    def cycles(i, j):
        return sum(b in adj[a] for a in adj[i] - {j} for b in adj[j] - {i})

    counts = [cycles(*e) for e in edge_list(g)]
    require(min(counts) < 16 or max(counts) > 18, "inside window")
    require(type(half) == int and 0 <= half < 2**28 and half.bit_count() == 14, "half mask")
    cost = sum(1 for i, j in edge_list(g) if half >> i & half >> j & 1)
    require(cost <= 15, "dense half")
    return min(counts), max(counts), cost


def audit():
    records = []
    for line in (ROOT / "terminal.txt").read_text().splitlines():
        case, i, other, h, *g = map(int, line.split())
        require(other in [0, 1] and 0 <= i < ({1: 25049, 2: 171600}[case]), "index")
        records.append((case, i, other, h, tuple(g), audit_one(case, g, h)))
    require(
        Counter((r[0], r[2]) for r in records) == {(1, 0): 13, (1, 1): 28, (2, 0): 14, (2, 1): 3},
        "terminal split",
    )
    return records


def parse(output, start, n, case, primary):
    rows = []
    graphs = []
    for line in output.splitlines():
        tag, *values = line.split()
        if tag == b"T":
            i, *g = map(int, values)
            require(i == len(rows) < n and len(g) == 28, "terminal index")
            if not primary:
                # Both primary encodings place the distinguished vertices at 26,27.
                perm = list(range(28))
                a = 24 + case
                perm[a], perm[a + 1] = a + 1, a
                g = [sum(1 << j for j, u in enumerate(perm) if g[v] >> u & 1) for v in perm]
            graphs.append((start + i, tuple(g)))
        else:
            require(tag.isdigit() and int(tag) == len(rows) < n, "index or surviving graph")
            fields = tuple(map(int, values))
            require(
                len(fields) == (5 if primary else (10 if case == 1 else 6)) and min(fields) >= 0,
                "counts",
            )
            rows.append(fields)
    require(len(rows) == n, "incomplete block")
    counts = Counter(i for i, g in graphs)
    for i, row in enumerate(rows):
        require(
            counts[start + i] == row[3 if primary else (8 if case == 1 else 4)], "terminal count"
        )
        if primary or case == 1:
            require(row[-1] == 0, "window")
    return rows, graphs


def check_block(case, codes, start, outputs):
    (a, g), (b, f) = [
        parse(data, start, len(codes), case, j == 0) for j, data in enumerate(outputs)
    ]
    require(not (Counter(f) - Counter(g)), "extra secondary completions")
    for r, s in zip(a, b, strict=True):
        require(r[:2] == (s[0], s[1 if case == 1 else 2]), "load profile count mismatch")
    return [r + s for r, s in zip(a, b, strict=True)], g, f


def report(codes, rows):
    h = sha256()
    for code, row in zip(codes, rows, strict=True):
        h.update(code + b" " + b" ".join(str(v).encode() for v in row) + b"\n")
    return dict(inputs=len(codes), totals=[sum(col) for col in zip(*rows)], sha256=h.hexdigest())


def catalogue(folder):
    def compile(name):
        exe = folder / name
        subprocess.run(
            [
                os.getenv("CXX", "g++"),
                "-std=c++17",
                "-O3",
                "-Wall",
                "-Wextra",
                ROOT / (name + ".cpp"),
                "-o",
                exe,
            ],
            check=True,
        )
        return exe

    one = list(generate())
    require(verify(one) == 1075770090, "colored catalogue")
    a = b"".join(one)
    b = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-qtD4", "12", "15:17"])
    require(
        sha256(a).hexdigest()
        == "31e628cf8f9f5c2f607e82e717caa01fa66c63efd0b9c41554690d522e9fb22d",
        "colored input order",
    )
    require(
        sha256(b).hexdigest()
        == "3bf514162ea086dfa5ad29c2dd0653191d92ed8ac1dca8b889fdcd6a1d5cffe3",
        "graph6 order, use nauty 2.8.8",
    )
    require(
        subprocess.check_output([compile("catalogue")], input=b)
        == (ROOT / "catalogue.txt").read_bytes(),
        "extension counts",
    )
    print("Both catalogues checked", flush=True)
    return [a.splitlines(), b.splitlines()], compile


def main(mode, jobs):
    records = audit()
    expected = json.loads((ROOT / "counts.json").read_text())
    for case in (1, 2):
        row = expected[str(case)]
        require(
            (row["inputs"], *row["totals"][:2])
            == {1: (25049, 17298, 4475599), 2: (171600, 157036, 58994596)}[case],
            "totals",
        )
        require(row["totals"][3] == sum(r[0] == case for r in records), "witness count")
    print(len(records), "saved halves checked", flush=True)
    if mode == "saved":
        return
    with tempfile.TemporaryDirectory() as tmp:
        pools, build = catalogue(Path(tmp).resolve())
        if mode == "catalogue":
            return
        first = build("trie")
        for case, codes in enumerate(pools, 1):
            second = build("singleton" if case == 1 else "spoke")

            def work(i):
                block = codes[i : i + 64]
                data = b"\n".join(block) + b"\n"
                return check_block(
                    case,
                    block,
                    i,
                    [subprocess.check_output([p], input=data) for p in (first, second)],
                )

            rows = []
            g = []
            f = []
            with ThreadPoolExecutor(jobs) as pool:
                for part, x, y in pool.map(work, range(0, len(codes), 64)):
                    rows.extend(part)
                    g.extend(x)
                    f.extend(y)
            require(report(codes, rows) == expected[str(case)], "table digest")
            for other, out in enumerate((g, f)):
                require(
                    Counter(out)
                    == Counter(
                        (i, graph)
                        for c, i, flag, _, graph, _ in records
                        if c == case and (not other or flag)
                    ),
                    "labeled terminal multiset",
                )
            print(case, len(rows), "inputs matched both searches", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", nargs="?", default="saved", choices=["saved", "catalogue", "full"])
    main(parser.parse_args().mode, int(os.getenv("JOBS", "2")))
