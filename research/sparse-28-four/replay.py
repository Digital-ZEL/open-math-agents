"""Audit saved records, catalogue coverage and the two full searches."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json, os, subprocess, tempfile
from audit import ROOT, CASES, CORES, records, require
from six_supports import check as check_six


def parse(raw, lo, hi):
    counts = []
    found = []
    n = 0
    for line in raw.splitlines():
        tag, *fields = line.split()
        i, *data = map(int, fields)
        require(i == lo + len(counts) and i < hi, "input order")
        if tag == b"R":
            require(len(data) == 28 and all(0 <= x < 1 << 28 for x in data), "adjacency")
            found.append((i, tuple(data)))
            n += 1
        else:
            require(tag == b"C" and len(data) == 3 and min(data) >= 0 and data[2] == n, "counters")
            counts.append(tuple(data))
            n = 0
    require(len(counts) == hi - lo and not n, "truncated shard")
    return counts, sorted(found)


def compare(one, two):
    a, x = one
    b, y = two
    require(x == y and len(a) == len(b), "terminal disagreement")
    rows = []
    for (p, v, n), (p2, w, n2) in zip(a, b, strict=True):
        require(p == p2 and n == n2, "profile or terminal disagreement")
        rows.append((p, v, w, n))
    return rows, x


def summary(rows, graphs):
    require(len(rows) == len(CORES) == 12172, "catalogue size")
    digest = sha256()
    for code, row in zip(CORES, rows, strict=True):
        digest.update((code + " " + " ".join(map(str, row)) + "\n").encode("ascii"))
    p, v, w, n = map(sum, zip(*rows))
    require(n == len(graphs), "leaf count")
    return dict(
        sha256=digest.hexdigest(),
        profiles=p,
        rectangle_visits=v,
        support_visits=w,
        terminals=n,
        cores_with_profiles=sum(r[0] > 0 for r in rows),
        cores_with_terminals=sum(r[-1] > 0 for r in rows),
    )


def build(dest, name):
    exe = dest / name
    subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                    ROOT / (name + ".cpp"), "-o", exe], check=True)
    return exe


def gather(key, get):
    rows = []
    leaves = []
    for lo in range(0, 12172, 10):
        hi = min(12172, lo + 10)
        counts, graphs = compare(*(parse(get(name, key, lo, hi), lo, hi)
                                   for name in ("rectangles", "supports")))
        rows.extend(counts)
        leaves.extend(graphs)
    require(leaves == (records() if key == 11 else []), "labeled completion mismatch")
    return summary(rows, leaves)


def run(mode, jobs):
    require(len(CORES) == 12172 and jobs > 0, "catalogue size or worker count")
    report = json.loads((ROOT / "counts.json").read_text())
    require(list(map(int, report)) == list(CASES), "case list")
    require(sum(x["terminals"] for x in report.values()) == len(records()), "terminal total")
    print("Four marked graphs, bijections and sparse halves checked", flush=True)
    require(check_six() == [224755, 1061], "six-point totals")
    print("Six-point orbits, profiles and independent Python search checked", flush=True)
    if mode == "saved":
        return
    data = (ROOT / "core10.txt").read_bytes()
    with tempfile.TemporaryDirectory() as temp:
        dest = Path(temp).resolve()
        for name, stream, expected in [("catalogue9", data, "catalogue9.txt"),
                                      ("six", (ROOT / "six.txt").read_bytes(), "six-counts.txt")]:
            require(subprocess.check_output([build(dest, name)], input=stream)
                    == (ROOT / expected).read_bytes(), name + " disagreement")
        print("Catalogue coverage and C++ six-point counts checked", flush=True)
        if mode == "catalogue":
            return
        programs = {n: build(dest, n) for n in ("rectangles", "supports")}
        for key in CASES:
            def run_one(item):
                name, lo = item
                hi = min(12172, lo + 10)
                raw = subprocess.check_output([programs[name], str(lo), str(hi), str(key)], input=data)
                return (name, lo), raw
            with ThreadPoolExecutor(jobs) as pool:
                parts = dict(pool.map(run_one, [(n, lo) for lo in range(0, 12172, 10) for n in programs]))
            observed = gather(key, lambda name, k, lo, hi: parts[name, lo])
            require(observed == report[str(key)], "full replay mismatch")
            print(key, observed, flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=["saved", "catalogue", "full"], nargs="?", default="saved")
    run(parser.parse_args().mode, int(os.getenv("JOBS", "2")))
