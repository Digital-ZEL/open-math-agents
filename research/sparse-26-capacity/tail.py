"""Verify the 39-edge search on all cores with at least twelve internal edges."""
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, ProcessPoolExecutor
from hashlib import sha256
from pathlib import Path
from itertools import combinations
import os
import sys
import subprocess
import tempfile
import json
from check_capacity import core, codes, require, parse, direct, verify_cut
from column_capacity import column_capacity
from replay import first, N


def compact(i, values):
    return str(i)+" "+bytes(x >> 10 for x in values[:10]).hex()


def expand(line):
    label, raw = line.split()
    i, rows = int(label), bytes.fromhex(raw)
    require(len(rows) == 10 and all(0 < v < 128 for v in rows), "tail row masks")
    edges = [list(p) for p in sorted(core(i))]
    require(len(edges) >= 12, "small core in tail")
    edges += [[v, 10+j] for v, a in enumerate(rows) for j in range(7) if a >> j & 1]
    require(len(edges) == 39, "residual count")
    adj = [set() for _ in range(17)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    return dict(vertices=26, degree=8, edges=edges, marked=list(range(10, 17)),
                maximize_outside=True), adj


def inspect(job):
    r = column_capacity(**job, max_multisets=20000)
    require(r["status"] == "excluded", "unsolved residual or budget cutoff")
    if r["stage"] == "multisets":
        reason = "no capacity-feasible multiset"
    else:
        reason = verify_cut(r)
    return r, reason


def audit_row(line):
    job, adj = expand(line)
    r, reason = inspect(job)
    return reason, r.get("checked", 0), direct(job, adj, r["columns"])


def audit(lines, workers):
    counts = Counter()
    n = checked = 0
    with ProcessPoolExecutor(workers) as pool:
        for reason, used, trials in pool.map(audit_row, lines, chunksize=16):
            counts[reason] += 1
            n += trials
            checked += used
    return dict(rejections=dict(sorted(counts.items())), last_multisets=checked, direct_multisets=n)


def compare(i, primary, alternate):
    counts, filtered = first(primary, i, 39)
    lines = alternate.splitlines()
    a = list(map(int, lines[-1].split()))
    require(a[0] == i and a[1:8] == counts[:7] and a[7] == len(lines)-1, "count disagreement")
    others, raw = [], []
    for row in lines[:-1]:
        tag, *fields = row.split()
        require(tag == b"T", "record")
        v = list(map(int, fields))
        job, _, cols = parse(" ".join(map(str, [i, *v])), 39)
        r, _ = inspect(job)
        require(cols == r["columns"], "alternate columns")
        if r["stage"] != "coverage":
            others.append(v)
        raw.append(compact(i, v))
    require(sorted(others) == filtered, "compulsory multiset")
    return counts, sorted(raw)


def profiles(raw):
    data = {}
    for line in raw.splitlines():
        i, e, k = map(int, line.split())
        require(i not in data and e == len(core(i)) and k > 0, "profile table")
        data[i] = (e, k)
    return data


def combine(data, blocks):
    totals = {}
    records = []
    require(set(blocks) == {i for i, (e, _) in data.items() if e >= 12}, "tail coverage")
    for i in sorted(blocks):
        counts, rows = blocks[i]
        e, q = data[i]
        require(q == counts[0] and len(rows) == counts[6], "tail size")
        summary = totals.setdefault(str(e), [0]*9)
        for j, v in enumerate([1]+counts):
            summary[j] += v
        records.extend(rows)
    return dict(counts=totals, records=len(records)), "".join(row+"\n" for row in records)


def rerun(work, workers):
    cores = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-tq", "10"])
    require(cores == Path("core10.txt").read_bytes() and len(codes()) == N, "input")
    for tool in ["profiles39", "prefix", "alternate"]:
        subprocess.run([os.getenv("CXX", "g++"), "-Wall", "-Wextra", "-Werror",
                        "-std=c++17", "-O3", tool+".cpp", "-o", work/tool], check=True)
    raw = subprocess.check_output([work/"profiles39"])
    require(raw == Path("profiles39.txt").read_bytes(), "profile totals")
    data = profiles(raw)
    def one(i):
        def run(tool):
            with open("core10.txt", "rb") as src:
                return subprocess.check_output([work/tool, "39", str(i), str(i+1)], stdin=src)
        return i, compare(i, run("prefix"), run("alternate"))
    with ThreadPoolExecutor(workers) as pool:
        blocks = dict(pool.map(one, [i for i, (e, _) in data.items() if e >= 12]))
    summary, text = combine(data, blocks)
    require(text == Path("tail.txt").read_text(), "tail records")
    return summary


if __name__ == "__main__":
    require(sys.argv[1:] in ([], ["--replay"]), "usage: tail.py [--replay]")
    workers = int(os.getenv("JOBS", "4"))
    expected = json.loads(Path("tail.json").read_text())
    if len(sys.argv) == 2:
        work = Path(tempfile.mkdtemp(prefix="side-39-")).resolve()
        print("Working directory", work, flush=True)
        require(rerun(work, workers) == expected["search"], "search summary")
    raw = Path("tail.txt").read_bytes()
    require(sha256(raw).hexdigest() == expected["sha256"], "record digest")
    summary = audit(raw.decode().splitlines(), workers)
    require(summary == expected["audit"], "direct checks")
    print(json.dumps(summary, indent=2))
