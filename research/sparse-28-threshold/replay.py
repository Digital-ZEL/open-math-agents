"""Check saved per-core records, or rebuild them with three traversals."""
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
DATA = (ROOT / "core10.txt").read_bytes()
CORES = DATA.decode("ascii").splitlines()
CASES = (31, 22, 80, 71, 70, 62, 61, 60)
ROW = struct.Struct(">4Q")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def quotient(key, oriented, fixed):
    require(0 <= fixed <= oriented, "impossible fixed count")
    r, k = divmod(key, 10)
    if r != k:
        require(fixed == 0, "unequal budgets have no swap test")
        return oriented
    require((oriented - fixed) % 2 == 0, "unpaired orientations")
    return (oriented + fixed) // 2


def parse(raw, lo, hi, tag):
    rows = []
    for line in raw.splitlines():
        parts = line.split()
        require(len(parts) == 5 and parts[0] == tag, "unexpected terminal or bad record")
        idx, a, b, c = map(int, parts[1:])
        require(idx == lo + len(rows) < hi and min(a, b, c) >= 0, "index or sign")
        rows.append((a, b, c))
    require(len(rows) == hi - lo, "incomplete interval")
    return rows


def compare(key, orbits, rectangles, supports):
    data = []
    for (n, f, q), (p, v, a), (p2, w, b) in zip(orbits, rectangles, supports, strict=True):
        require(q == quotient(key, n, f) == p == p2, "profile disagreement")
        require(v == w and bool(v) == bool(q), "visit disagreement")
        require(a == b == 0, "unexpected survivor")
        data.append((n, f, v, a))
    return data


def summarize(key, rows):
    require(len(rows) == len(CORES) == 12172, "catalogue size")
    digest = sha256()
    total = 0
    for g, row in zip(CORES, rows, strict=True):
        n, f, v, a = row
        p = quotient(key, n, f)
        require(v >= 0 and bool(v) == bool(p) and a == 0, "invalid visit or survivor")
        total += p
        digest.update((g + " " + " ".join(map(str, row)) + "\n").encode("ascii"))
    n, f, v, a = map(sum, zip(*rows))
    return dict(oriented=n, fixed=f, profiles=total, visits_per_program=v, terminals=a,
                cores_with_profiles=sum(bool(row[0]) for row in rows), sha256=digest.hexdigest())


def saved():
    records = (ROOT / "records.txt").read_text().splitlines()
    report = json.loads((ROOT / "counts.json").read_text())
    require(tuple(map(int, report)) == CASES and len(records) == len(CASES), "case coverage")
    cases = {}
    for key, line in zip(CASES, records, strict=True):
        case, data = line.split()
        require(int(case) == key, "wrong case")
        obj = zlib.decompressobj()
        raw = obj.decompress(b85decode(data), len(CORES) * ROW.size + 1)
        require(obj.eof and not obj.unused_data and not obj.unconsumed_tail, "damaged stream")
        require(len(raw) == len(CORES) * ROW.size, "packed length")
        rows = list(ROW.iter_unpack(raw))
        require(summarize(key, rows) == report[str(key)], "case digest or totals")
        cases[key] = rows
    return cases


def build(dest, name, eight=False):
    exe = dest / (("eight-" if eight else "") + name)
    flags = ["-DEIGHT_DEFICITS"] if eight else []
    subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                    *flags, ROOT / (name + ".cpp"), "-o", exe], check=True)
    return exe


def run(mode, jobs):
    require(jobs > 0, "worker count")
    cases = saved()
    total = sum(quotient(k, n, f) for k, rows in cases.items() for n, f, _, _ in rows)
    print(len(cases), "cases,", len(CORES), "cores each,", total, "profiles, zero survivors", flush=True)
    if mode == "saved":
        return
    with tempfile.TemporaryDirectory() as temp:
        dest = Path(temp).resolve()
        raw = subprocess.check_output([build(dest, "catalogue9")], input=DATA)
        require(raw == (ROOT / "catalogue9.txt").read_bytes(), "catalogue coverage")
        print("Catalogue checked by independent extensions.", flush=True)
        if mode == "catalogue":
            return
        names = ["orbits"] if mode == "orbits" else ["orbits", "rectangles", "supports"]
        programs = {(eight, name): build(dest, name, eight) for eight in (False, True) for name in names}
        for key, expected in cases.items():
            starts = list(range(0, len(CORES), 10))
            if mode == "sample":
                # Include a nonempty core, a swap-fixed profile where applicable, and the short tail.
                chosen = max(i for i, (n, f, _, _) in enumerate(expected) if n)
                starts = sorted({10*(chosen//10), 12170})
                if any(f for _, f, _, _ in expected):
                    fixed = max(i for i, (_, f, _, _) in enumerate(expected) if f)
                    starts = sorted(set(starts) | {10*(fixed//10)})

            def one(lo):
                hi = min(len(CORES), lo + 10)
                tables = []
                for name in names:
                    raw = subprocess.check_output([programs[key >= 60, name], str(lo), str(hi), str(key)], input=DATA)
                    tables.append(parse(raw, lo, hi, b"O" if name == "orbits" else b"C"))
                if mode == "orbits":
                    want = [(n, f, quotient(key, n, f)) for n, f, _, _ in expected[lo:hi]]
                    require(tables[0] == want, f"orbit disagreement at {lo}")
                else:
                    require(compare(key, *tables) == expected[lo:hi], f"replay disagreement at {lo}")

            with ThreadPoolExecutor(jobs) as pool:
                list(pool.map(one, starts))
            print("Case", key, len(starts), mode, "intervals matched.", flush=True)


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("mode", nargs="?", default="saved",
                     choices=["saved", "catalogue", "sample", "orbits", "full"])
    run(cli.parse_args().mode, int(os.getenv("JOBS", "2")))
