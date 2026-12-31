"""Verify per-core records. The full mode rebuilds them from both traversal programs."""

from base64 import b85decode
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import argparse
import json
import os
import struct
import subprocess
import tempfile
import zlib

ROOT = Path(__file__).resolve().parent
CORES = (ROOT / "core10.txt").read_text().splitlines()
CASES = (60, 51, 50, 42, 41, 40, 33, 32, 30)
ROW = struct.Struct(">4Q")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parse(raw, lo, hi):
    rows = []
    for line in raw.splitlines():
        fields = line.split()
        require(len(fields) == 5 and fields[0] == b"C", "unexpected survivor or malformed record")
        idx, profiles, visits, n = map(int, fields[1:])
        require(idx == lo + len(rows) < hi, "core index")
        require(n == 0 and min(profiles, visits) >= 0, "survivor or negative count")
        require(bool(profiles) == bool(visits), "profile/visit mismatch")
        rows.append((profiles, visits, n))
    require(len(rows) == hi - lo, "missing counters")
    return rows


def compare(first, second):
    rows = []
    for (p, a, n), (q, b, m) in zip(first, second, strict=True):
        require(p == q and n == m == 0, "profile or survivor disagreement")
        rows.append((p, a, b, n))
    return rows


def summarize(rows):
    require(len(rows) == len(CORES) == 12172, "catalogue length")
    digest = sha256()
    for code, row in zip(CORES, rows, strict=True):
        p, a, b, n = row
        require(n == 0 and bool(p) == bool(a) == bool(b), "invalid saved counts")
        digest.update((code + " " + " ".join(map(str, row)) + "\n").encode("ascii"))
    p, a, b, n = map(sum, zip(*rows))
    return dict(
        profiles=p,
        rectangle_visits=a,
        support_visits=b,
        terminals=n,
        cores_with_profiles=sum(bool(r[0]) for r in rows),
        sha256=digest.hexdigest(),
    )


def saved():
    records = (ROOT / "records.txt").read_text().splitlines()
    report = json.loads((ROOT / "counts.json").read_text())
    require(tuple(map(int, report)) == CASES and len(records) == len(CASES), "case coverage")
    cases = {}
    for key, line in zip(CASES, records, strict=True):
        case, data = line.split()
        require(int(case) == key, "wrong case")
        obj = zlib.decompressobj()
        unpacked = obj.decompress(b85decode(data), len(CORES) * ROW.size + 1)
        require(obj.eof and not obj.unused_data and not obj.unconsumed_tail, "damaged stream")
        require(len(unpacked) == len(CORES) * ROW.size, "packed length")
        rows = list(ROW.iter_unpack(unpacked))
        require(summarize(rows) == report[str(key)], "case digest or totals")
        cases[key] = rows
    return cases


def gather(key, get):
    rows = []
    for lo in range(0, len(CORES), 10):
        hi = min(len(CORES), lo + 10)
        pair = [parse(get(name, key, lo), lo, hi) for name in ("rectangles", "supports")]
        rows.extend(compare(*pair))
    return rows


def build(dest, name):
    exe = dest / name
    subprocess.run(
        [
            os.getenv("CXX", "g++"),
            "-O3",
            "-std=c++17",
            "-Wall",
            "-Wextra",
            ROOT / (name + ".cpp"),
            "-o",
            exe,
        ],
        check=True,
    )
    return exe


def run(mode, jobs):
    require(jobs > 0, "worker count")
    cases = saved()
    total = sum(row[0] for rows in cases.values() for row in rows)
    print(
        len(cases),
        "cases,",
        len(CORES),
        "cores each,",
        total,
        "profiles, zero survivors",
        flush=True,
    )
    if mode == "saved":
        return
    data = (ROOT / "core10.txt").read_bytes()
    with tempfile.TemporaryDirectory() as temp:
        dest = Path(temp).resolve()
        raw = subprocess.check_output([build(dest, "catalogue9")], input=data)
        require(raw == (ROOT / "catalogue9.txt").read_bytes(), "catalogue coverage")
        print("Catalogue checked by independent extensions.", flush=True)
        three = subprocess.check_output(
            [build(dest, "three_edges")], input=(ROOT / "three.txt").read_bytes()
        )
        require(
            three == (ROOT / "three_counts.txt").read_bytes(), "three-edge completion disagreement"
        )
        print("All 37 three-edge records matched.", flush=True)
        if mode == "catalogue":
            return
        programs = {name: build(dest, name) for name in ("rectangles", "supports")}
        if mode == "full":
            from three_edges import check

            require(check() == [2657, 2657], "independent support search")
            print("Independent three-edge search complete.", flush=True)
        for key, expected in cases.items():
            blocks = list(range(0, len(CORES), 10))
            if mode == "sample":
                # Include a nonempty profile and the short last shard.
                first = next(i for i, r in enumerate(expected) if r[0] and i >= 9000)
                blocks = sorted({first // 10 * 10, 12170})

            def one(item):
                name, lo = item
                hi = min(len(CORES), lo + 10)
                raw = subprocess.check_output(
                    [programs[name], str(lo), str(hi), str(key)], input=data
                )
                return (name, lo), raw

            with ThreadPoolExecutor(jobs) as pool:
                parts = dict(pool.map(one, [(name, lo) for lo in blocks for name in programs]))
            if mode == "full":
                rows = gather(key, lambda name, case, lo: parts[name, lo])
                require(rows == expected, "complete replay disagreement")
            else:
                for lo in blocks:
                    hi = min(len(CORES), lo + 10)
                    rows = compare(*(parse(parts[name, lo], lo, hi) for name in programs))
                    require(rows == expected[lo:hi], "sample disagreement")
            print("Case", key, len(blocks), "paired shards matched.", flush=True)


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument(
        "mode", nargs="?", default="saved", choices=["saved", "catalogue", "sample", "full"]
    )
    run(cli.parse_args().mode, int(os.getenv("JOBS", "2")))
