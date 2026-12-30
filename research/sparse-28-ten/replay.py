"""Reproduce both assignments, the two profile generators and the saved witnesses."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile
from check_witnesses import audit, require, stream

ORDERS = {8: 410, 9: 1897}
CASES = [(n, m) for n in ORDERS for m in range(32, 41 if n == 8 else 45)]
TOOLS = ("anchors", "profiles", "reverse")


def tasks():
    for n, m in CASES:
        for lo in range(0, ORDERS[n]):
            if n == 9 and lo < 32:
                yield n, m, lo, lo+1
            elif n == 9 and lo % 16 == 0:
                yield n, m, lo, min(lo+16, ORDERS[n])
            elif n == 8 and lo == 0:
                yield n, m, lo, ORDERS[n]


def parse(task, raw, profiles=False):
    n, m, lo, hi = task
    counts, records = [], []
    for line in raw.splitlines(keepends=True):
        fields = line.split()
        if fields[0] == b"C":
            row = list(map(int, fields[1:]))
            require(len(row) == (2 if profiles else 11) and row[0] == lo+len(counts), "sequence")
            counts.append(row)
        else:
            require(not profiles and fields[0] == b"T" and
                    list(map(int, fields[1:4])) == [n, m, lo+len(counts)], "terminal order")
            records.append(line)
    require(len(counts) == hi-lo, "incomplete block")
    if not profiles:
        require(sum(v[8] for v in counts) == len(records), "terminal count")
    return counts, sorted(records)


def compare(task, raw):
    a, first = parse(task, raw["anchors"])
    b, second = parse(task, raw["reverse"])
    c, _ = parse(task, raw["profiles"], True)
    require(first == second, f"witness disagreement {task}")
    rows = []
    for l, r, p in zip(a, b, c, strict=True):
        require(l[:6] == r[:6] and l[8] == r[8], "masks or profiles disagree")
        require([l[0], l[5]] == p, "independent list count")
        rows.append([*task[:2], *l, *r[6:8], *r[9:]])
    return rows, first


def aggregate(blocks):
    rows, labels = [], []
    for task in tasks():
        counts, records = blocks[task]
        rows.extend(counts)
        labels.extend(records)
    return ("".join(" ".join(map(str, row))+"\n" for row in rows).encode(),
            b"".join(sorted(labels)))


def details(counts, terminal):
    rows = [list(map(int, s.split())) for s in counts.splitlines()]
    require([(a, b, c) for a, b, c, *_ in rows] ==
            [(n, m, i) for n, m in CASES for i in range(ORDERS[n])], "core grid")
    require(terminal.splitlines() == sorted(terminal.splitlines()), "record order")
    actual = {}
    for line in terminal.splitlines():
        key = tuple(map(int, line.split()[1:4]))
        actual[key] = actual.get(key, 0)+1
    cases = []
    for row in rows:
        require(len(row) == 17 and min(row) >= 0, "count format")
        n, m, i, e, mark, a, b, c, d, f, t, calls, leaves, d2, f2, calls2, leaves2 = row
        require(mark <= 1 and (mark or a == 0) and (a or b == 0) and b >= c, "load counts")
        require(calls >= leaves >= d >= f >= t and calls2 >= leaves2 >= d2 >= f2 >= t,
                "attachment counts")
        require(t == actual.pop((n, m, i), 0), "witness count by core")
    require(not actual, "unaccounted case")
    for n, m in CASES:
        totals = list(map(sum, zip(*(v[4:] for v in rows if v[:2] == [n, m]))))
        cases.append(dict(core=n, residual=m, counts=totals))
    return dict(cases=cases, counts_sha256=sha256(counts).hexdigest(), audit=audit(terminal))


def build(folder, tools):
    for tool in tools:
        subprocess.run([os.environ.get("CXX", "g++"), "-O3", "-std=c++17", "-Wall",
                        "-Wextra", "-Werror", tool+".cpp", "-o", folder/tool], check=True)
    for n, size in ORDERS.items():
        data = subprocess.check_output([os.environ.get("GENG", "nauty-geng"), "-tq", str(n)])
        require(len(stream(n)) == size and data == Path(f"core{n}.txt").read_bytes(),
                "nauty graph6 stream")


def execute(folder, task, mode):
    raw = {}
    n, m, lo, hi = task
    for tool in (("profiles",) if mode == "--profiles" else TOOLS):
        with open(f"core{n}.txt", "rb") as f:
            raw[tool] = subprocess.check_output([folder/tool, *map(str, task)], stdin=f)
    if mode == "--profiles":
        return parse(task, raw["profiles"], True)[0]
    return compare(task, raw)


def main(mode):
    require(mode in ("--saved", "--profiles", "--full"), "use --saved, --profiles or --full")
    counts = Path("counts.txt").read_bytes()
    labels = Path("terminal.txt").read_bytes()
    result = details(counts, labels)
    require(result == json.loads(Path("results.json").read_text()), "summary")
    if mode != "--saved":
        with tempfile.TemporaryDirectory(prefix="degree-ten-") as tmp:
            folder = Path(tmp).resolve()
            build(folder, ["profiles"] if mode == "--profiles" else TOOLS)
            with ThreadPoolExecutor(int(os.environ.get("JOBS", "4"))) as pool:
                work = list(tasks())
                values = dict(zip(work, pool.map(lambda t: execute(folder, t, mode), work), strict=True))
            if mode == "--profiles":
                got = [pair for t in work for pair in values[t]]
                require(got == [[int(v[2]), int(v[7])] for v in map(bytes.split, counts.splitlines())],
                        "profile count disagreement")
            else:
                require(aggregate(values) == (counts, labels), "replay disagreement")
    print(mode, len(counts.splitlines()), "core cases,",
          sum(v["counts"][3] for v in result["cases"]), "paired profiles,",
          result["audit"]["records"], "recounted witnesses")


if __name__ == "__main__":
    require(len(sys.argv) <= 2, "at most one mode")
    main(sys.argv[1] if len(sys.argv) == 2 else "--full")
