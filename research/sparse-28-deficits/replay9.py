"""Check both near-regular degree-nine enumerations and their common terminal multiset."""

from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json, os, subprocess, tempfile
from nine_check import CORES, ROOT, records, require
from replay import build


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


def run(mode="saved", jobs=2):
    require(
        sha256((ROOT / "terminal9.txt").read_bytes()).hexdigest()
        == "c089314fadfe7c98ff13fdc8dce87306cdba9433badf961c454991ee7febf866",
        "terminal digest",
    )
    report = json.loads((ROOT / "counts9.json").read_text())
    saved = {1: [], 2: []}
    hist = {1: Counter(), 2: Counter()}
    for d, i, g, h, e, v in records():
        saved[d].append((i, g))
        hist[d][str(v)] += 1
    require(len(CORES) == 12172 and set(report) == {"1", "2"}, "catalogue and cases")
    for d in saved:
        group = report[str(d)]
        require(
            len(saved[d]) == group["search"]["terminals"] and hist[d] == group["costs"],
            "saved totals",
        )
        require(saved[d] == sorted(saved[d]), "saved order")
        print(d, len(saved[d]), "degree-nine marked graphs and halves checked", flush=True)
    if mode == "saved":
        return
    stream = (ROOT / "core10.txt").read_bytes()
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp).resolve()
        require(
            subprocess.check_output([build(dest, "catalogue9")], input=stream)
            == (ROOT / "catalogue9.txt").read_bytes(),
            "catalogue coverage",
        )
        print("Ten-vertex catalogue checked by independent extensions", flush=True)
        if mode == "catalogue":
            return
        programs = [build(dest, k + "9") for k in ["rectangles", "supports"]]
        for d in saved:

            def shard(lo):
                hi = min(lo + 10, len(CORES))
                return compare(
                    *(
                        parse(
                            subprocess.check_output([p, str(lo), str(hi), str(d)], input=stream),
                            lo,
                            hi,
                        )
                        for p in programs
                    )
                )

            rows = []
            found = []
            with ThreadPoolExecutor(jobs) as pool:
                for block, leaves in pool.map(shard, range(0, len(CORES), 10)):
                    rows.extend(block)
                    found.extend(leaves)
            require(
                found == saved[d] and summary(rows, found) == report[str(d)]["search"],
                "degree-nine replay mismatch",
            )
            print(
                d, "both searches matched every profile count and all labeled graphs", flush=True
            )


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=["saved", "catalogue", "full"], nargs="?", default="saved")
    run(parser.parse_args().mode, int(os.getenv("JOBS", "2")))
