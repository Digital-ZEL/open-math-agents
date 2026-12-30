"""Compare load generation and both paired traversals. No cached results are used on a full run."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile
from check_witnesses import require, audit, core, stream
from paired_loads import paired_loads

TOOLS = ("anchors", "reverse")
N = 12172


def profiles(raw):
    rows = [list(map(int, line.split())) for line in raw.splitlines()]
    require(len(rows) == len(stream(10)) == N, "core count")
    prior = [list(map(int, line.split())) for line in Path("profiles39.txt").read_text().splitlines()]
    require([v[:3] for v in rows if v[2]] == [v for v in prior if v[1] <= 11], "PR 92 counts")
    for index, (i, e, a, before, after) in enumerate(rows):
        require(index == i and len(core(10, i)) == e, "core labels")
        require(before >= after >= 0 and (not before or a > 0) and (not a or 8 <= e <= 11),
                "profile totals")
    return {i: (e, a, before, after) for i, e, a, before, after in rows if a}


def parse(i, expected, raw):
    lines = raw.splitlines(keepends=True)
    require(lines and lines[-1].startswith(b"C "), "missing count line")
    counts = list(map(int, lines[-1].split()[1:]))
    require(len(counts) == 10 and counts[:5] == [i, 1, *expected[1:]], "profile mismatch")
    require(counts[7] == len(lines)-1 and counts[9] >= counts[5] >= counts[6] >= counts[7] >= 0,
            "terminal totals")
    for line in lines[:-1]:
        require(line.startswith(f"T 10 39 {i} ".encode("ascii")), "bad header")
    return counts[1:], sorted(lines[:-1])


def compare(i, entry, first, second):
    a, records = parse(i, entry, first)
    b, others = parse(i, entry, second)
    require(a[:7] == b[:7] and records == others, f"traversal disagreement at {i}")
    return a, b, records


def combine(data, blocks):
    require(set(data) == set(blocks), "missing or extra block")
    totals = {e: [[0]*9 for _ in TOOLS] for e in range(8, 12)}
    records, counts = [], []
    for i, (e, *_rest) in data.items():
        a, b, rows = blocks[i]
        for subtotal, metrics in zip(totals[e], (a, b)):
            for j, v in enumerate(metrics):
                subtotal[j] += v
        records.extend(rows)
        counts.append(" ".join(map(str, [i, e, *a, *b[7:]]))+"\n")
    raw = b"".join(records)
    per_core = "".join(counts).encode("ascii")
    cases = [dict(edges=e, anchors=u, reverse=v) for e, (u, v) in totals.items()]
    checked = audit(raw)
    require(checked["records"] == sum(x["anchors"][6] for x in cases), "lost records")
    report = dict(cases=cases, counts_sha256=sha256(per_core).hexdigest(), audit=checked)
    return raw, per_core, report


def run(work, name, lo, hi):
    args = [work/name, str(lo), str(hi)]
    if name in TOOLS:
        args[1:1] = ["10", "39"]
    with Path("core10.txt").open("rb") as f:
        return subprocess.check_output(args, stdin=f)


def build(work):
    graphs = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-tq", "10"])
    require(graphs == Path("core10.txt").read_bytes(), "nauty stream")
    for name in (*TOOLS, "profiles"):
        subprocess.run([os.getenv("CXX", "g++"), "-std=c++17", "-O3", "-Wall", "-Wextra",
                        "-Werror", name+".cpp", "-o", work/name], check=True)


def check_terminal_loads(raw):
    """Recheck the two load vectors using the general workflow, without twin sorting."""
    seen = {}
    for line in raw.decode("ascii").splitlines():
        _, _, _, index, masks, _ = line.split()
        x = bytes.fromhex(masks)
        a, b = (tuple(v.bit_count() for v in x[j::2]) for j in (0, 1))
        key = int(index), a
        if key not in seen:
            r = paired_loads(26, 8, [list(p) for p in core(10, int(index))], list(a), 39)
            require(r["status"] == "retained", "harness excluded a terminal")
            seen[key] = {tuple(p["loads"]) for p in r["profiles"]}
        require(b in seen[key], "opposite load missing")
    return len(seen)


def replay(work, workers, only_profiles=False):
    build(work)
    with ThreadPoolExecutor(workers) as pool:
        parts = pool.map(lambda i: run(work, "profiles", i, min(N, i+32)), range(0, N, 32))
        raw = b"".join(parts)
        require(raw == Path("profile-counts.txt").read_bytes(), "paired profiles")
        data = profiles(raw)
        print(N, "cores,", len(data), "first-side cases,", sum(x[-1] for x in data.values()),
              "paired profiles", flush=True)
        if only_profiles:
            return

        def job(i):
            first, second = [run(work, tool, i, i+1) for tool in TOOLS]
            return i, compare(i, data[i], first, second)

        blocks = dict(pool.map(job, data))
    raw, counts, report = combine(data, blocks)
    (work/"terminal.txt").write_bytes(raw)
    (work/"counts.txt").write_bytes(counts)
    require(raw == Path("terminal.txt").read_bytes(), "terminal multiset")
    require(counts == Path("counts.txt").read_bytes(), "per-core results")
    require(report == json.loads(Path("results.json").read_text()), "aggregate counts")
    print("Both traversals and all witness recounts matched.")


def saved():
    data = profiles(Path("profile-counts.txt").read_bytes())
    blocks = {}
    lines = Path("terminal.txt").read_bytes().splitlines(keepends=True)
    by_id = {i: [] for i in data}
    for line in lines:
        by_id[int(line.split()[3])].append(line)
    for row in Path("counts.txt").read_text().splitlines():
        i, e, *r = map(int, row.split())
        require(i not in blocks and data[i][0] == e and len(r) == 11, "counts row")
        require(r[:4] == [1, *data[i][1:]] and r[6] == len(by_id[i]), "witness count")
        blocks[i] = r[:9], r[:7]+r[9:], sorted(by_id[i])
    raw, counts, report = combine(data, blocks)
    require(raw == Path("terminal.txt").read_bytes(), "saved multiset")
    require(counts == Path("counts.txt").read_bytes(), "saved counts")
    require(report == json.loads(Path("results.json").read_text()), "saved totals")
    print(len(data), "input cores,", len(lines), "witnesses,",
          check_terminal_loads(raw), "distinct first-side inputs checked.")


if __name__ == "__main__":
    require(sys.argv[1:] in ([], ["--profiles"], ["--saved"]), "usage: replay.py [--profiles|--saved]")
    if sys.argv[1:] == ["--saved"]:
        saved()
    else:
        with tempfile.TemporaryDirectory(prefix="paired-halves-") as work:
            replay(Path(work), int(os.getenv("JOBS", "4")), bool(sys.argv[1:]))
