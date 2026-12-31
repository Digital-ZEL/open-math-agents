"""Reconstruct the light graphs and compare all column and row completions."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import tempfile

from bipartite_extension import bipartite_extension

BASE = Path(__file__).resolve().parent
# light edges -> light order, size of J, number of eight-columns, number of empty rows
CASES = {21: (13, 9, 0, 1), 22: (14, 9, 5, 0), 23: (14, 9, 4, 1),
         28: (14, 8, 0, 0), 30: (15, 8, 4, 0)}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def indices(bits):
    while bits:
        b = bits & -bits
        yield b.bit_length() - 1
        bits ^= b


@lru_cache(1024)
def graph(code):
    n = code[0] - 63
    require(13 <= n <= 15 and len(code) == 1 + (n*(n-1)//2 + 5)//6, "core length")
    require(all(63 <= c <= 126 for c in code), "graph6 byte")
    stream = "".join(format(c - 63, "06b") for c in code[1:])
    rows = [0]*n
    p = 0
    for v in range(n):
        for u in range(v):
            if stream[p] == "1":
                require(not rows[u] & rows[v], "triangle")
                rows[v] |= 1 << u
                rows[u] |= 1 << v
            p += 1
    require("1" not in stream[p:], "padding")
    return tuple(rows)


@lru_cache(None)
def uniform_bound(f, k, cost, hits):
    return bipartite_extension([f-3, 3], k, cost, hits, 15)["upper_bound"]


def check(record, edges):
    """Check the masks, reconstruct the full graph, recount the seed and its contacts."""
    code, *words = record.split()
    empty, *masks, seed = map(int, words)
    n, j, t, a = CASES[edges]
    f = 28 - n - j
    h = list(graph(code))
    require(len(h) == n and sum(map(int.bit_count, h)) == 2*edges, "core edges")
    require((0 <= empty < n) if a else (empty == -1), "empty support")
    require(len(masks) == j and masks == sorted(masks), "column order")
    require(all(0 < x < 1 << n for x in masks), "column label")
    require(sorted(x.bit_count() for x in masks) == [7]*(j-t)+[8]*t, "column sizes")
    for column in masks:
        union = 0
        for u in indices(column):
            union |= h[u]
            h[u] |= 1 << len(h)
        require(not union & column, "nonindependent column")
        if column.bit_count() == 8:
            require((union | column) & ((1 << n)-1) == (1 << n)-1, "undominated eight")
        h.append(column)
    require(all(h[i].bit_count() == 8+(i == empty) for i in range(n)), "row degree")
    require(0 < seed < 1 << len(h) and seed.bit_count() in (11, 12), "seed size")
    inside = sum((h[i] & seed).bit_count() for i in indices(seed)) // 2
    hits = sum(9-h[i].bit_count() for i in indices(seed))
    k = 14-seed.bit_count()
    limit = uniform_bound(f, k, inside, hits)
    require(limit <= 15, "extension fails")
    return k, limit, inside, hits


def samples():
    seen = set()
    for row in (BASE / "samples.txt").read_bytes().splitlines():
        case, record = row.split(b" ", 1)
        seen.add((int(case), check(record, int(case))[0]))
    require(seen == {(m, k) for m in CASES for k in (2, 3) if (m, k) != (21, 2)}, "sample coverage")
    print("Nine sample extensions checked.")


def verify(m, light, cols, rows):
    cores = set(light.splitlines())
    require(len(cores) == light.count(b"\n"), "repeated core")
    expected = set(rows.splitlines())
    require(len(expected) == rows.count(b"\n"), "repeated row assignment")
    sizes, bounds = Counter(), Counter()
    for line in cols.splitlines():
        assignment, _ = line.rsplit(b" ", 1)
        require(assignment in expected, "extra or duplicate assignment")
        expected.remove(assignment)
        require(assignment.split(b" ", 1)[0] in cores, "unknown core")
        k, limit, _, _ = check(line, m)
        sizes[k] += 1
        bounds[limit] += 1
    require(not expected, "missing assignments")
    return dict(cores=len(cores), add_two=sizes[2], add_three=sizes[3],
                upper_bounds={str(k): v for k, v in sorted(bounds.items())},
                core_sha256=sha256(light).hexdigest(), witness_sha256=sha256(cols).hexdigest())


def compile_programs(folder, names):
    result = {}
    for name in names:
        result[name] = folder / name
        subprocess.run([os.getenv("CXX", "c++"), "-std=c++17", "-O3",
                        str(BASE / (name + ".cpp")), "-o", str(result[name])], check=True)
    return result


def run(selected, nauty):
    saved = json.loads((BASE / "counts.json").read_text())
    total = 0
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        names = ["catalogue", "columns", "rows"] + (["check_core"] if nauty else [])
        programs = compile_programs(folder, names)
        for m in selected:
            n = CASES[m][0]
            def call(name, data, *args):
                output = subprocess.run([programs[name], *map(str, args)], input=data,
                                        capture_output=True, check=True)
                return output.stdout, list(map(int, output.stderr.split()))
            light, counts = call("catalogue", b"", n, m)
            columns, c1 = call("columns", light)
            rows, c2 = call("rows", light)
            record = verify(m, light, columns, rows)
            record.update(catalogue=counts, columns=c1, rows=c2)
            require(record == saved[str(m)], "record mismatch at " + str(m))
            amount = record["add_two"] + record["add_three"]
            print(n, m, record["cores"], "cores,", amount, "individual witnesses", flush=True)
            total += amount
            if nauty:
                with subprocess.Popen([os.getenv("GENG", "nauty-geng"), "-tD9", str(n), str(m)],
                                      stdout=subprocess.PIPE) as gen:
                    filtered = subprocess.check_output([programs["check_core"]], stdin=gen.stdout)
                    require(gen.wait() == 0, "geng failed")
                def canon(raw):
                    return sorted(subprocess.check_output(
                        [os.getenv("LABELG", "nauty-labelg"), "-q"], input=raw).splitlines())
                first, second = canon(light), canon(filtered)
                require(first == second and len(set(first)) == len(first), "nauty mismatch")
                print("Canonical lists identical.", flush=True)
    print("Both searches agree on", total, "assignments. All extensions passed.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--samples", action="store_true")
    parser.add_argument("--nauty", action="store_true")
    parser.add_argument("--case", choices=CASES, type=int)
    args = parser.parse_args()
    if args.samples:
        if args.case or args.nauty:
            parser.error("sample mode cannot regenerate cases")
        samples()
    else:
        run([args.case] if args.case else CASES, args.nauty)
