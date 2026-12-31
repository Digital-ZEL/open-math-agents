"""Replay the saved witnesses, the catalogue, or both attachment searches."""

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import tempfile
from audit import ROOT, audit, require


def corpus():
    data = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-qtD6", "12", "15:36"])
    require(
        sha256(data).hexdigest()
        == "972e0b1e75d14b30f87b485d00faa5ab7defdb12e3f3ae8d0b98a4f91e6f0a95",
        "unexpected graph6 stream, use nauty 2.8.8",
    )
    return data


def groups(data):
    pools = {19: [], 18: []}
    for code in data.splitlines():
        e = sum((v - 63).bit_count() for v in code[1:])
        if e >= 18:
            pools[min(e, 19)].append(code)
    require([len(v) for v in pools.values()] == [583034, 196996], "input split")
    return pools


def parse(output, codes):
    lines = []
    records = []
    for line in output.splitlines():
        tag, ix, *fields = line.split()
        i = int(ix)
        require(i == len(lines) and i < len(codes), "shard order")
        values = tuple(map(int, fields))
        if tag == b"R":
            require(len(values) == 28, "adjacency")
            records.append((codes[i].decode(), values))
        else:
            require(
                (tag == b"X" and not fields)
                or (tag == b"C" and len(values) == 4 and min(values) >= 0),
                "counts",
            )
            lines.append(values)
    require(len(lines) == len(codes), "shard coverage")
    return lines, sorted(records)


def summary(codes, lines, records):
    require(len(lines) == len(codes), "coverage")
    digest = sha256()
    leaves = Counter(key for key, _ in records)
    counts = Counter()
    for code, row in zip(codes, lines, strict=True):
        digest.update(code + b" " + b" ".join(str(x).encode() for x in row) + b"\n")
        e = sum((v - 63).bit_count() for v in code[1:])
        counts[e, "cores"] += 1
        require(leaves[code.decode()] == (row[2] if row else 0), "per-core completions")
        if row:
            counts[e, "passed"] += 1
            for field, value in zip(
                ("profiles", "projected", "terminals", "visits"), row, strict=True
            ):
                counts[e, field] += value
    return dict(
        sha256=digest.hexdigest(),
        by_edges={
            str(e): {
                k: counts[e, k]
                for k in ("cores", "passed", "profiles", "projected", "terminals", "visits")
            }
            for e in sorted(set(e for e, _ in counts))
        },
    )


def build(folder, name):
    dest = folder / name
    subprocess.run(
        [
            os.getenv("CXX", "g++"),
            "-O3",
            "-std=c++17",
            "-Wall",
            "-Wextra",
            ROOT / (name + ".cpp"),
            "-o",
            dest,
        ],
        check=True,
    )
    return dest


def replay(mode, jobs):
    records = audit()
    expected = sorted((code, g) for code, g, *_ in records)
    report = json.loads((ROOT / "counts.json").read_text())
    stats = [row for group in report.values() for row in group["by_edges"].values()]
    require(
        sum(row["cores"] for row in stats) == 780030
        and sum(row["terminals"] for row in stats) == len(expected),
        "saved totals",
    )
    for group in report.values():
        for edge_count, row in group["by_edges"].items():
            require(
                row["terminals"] == sum(t[-3] - 1 == int(edge_count) for t in records),
                "terminal distribution",
            )
    print(len(records), "saved witnesses and endpoint certificates checked", flush=True)
    if mode == "saved":
        return
    data = corpus()
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp).resolve()
        result = subprocess.check_output([build(dest, "catalogue")], input=data)
        require(result == (ROOT / "catalogue.txt").read_bytes(), "extension counts")
        print("Catalogue checked by independent extensions", flush=True)
        if mode == "catalogue":
            return
        programs = [build(dest, name) for name in ("rectangles", "domains")]
        for group, rows in groups(data).items():

            def run(codes):
                stream = b"\n".join(codes) + b"\n"
                a, b = [parse(subprocess.check_output([p], input=stream), codes) for p in programs]
                require(a == b, "different counts or labeled graphs")
                return a

            counts = []
            found = []
            step = 500 if group == 19 else 32
            with ThreadPoolExecutor(jobs) as pool:
                for block, terminals in pool.map(
                    run, [rows[i : i + step] for i in range(0, len(rows), step)]
                ):
                    counts.extend(block)
                    found.extend(terminals)
            target = [
                (code, g)
                for code, g in expected
                if min(sum((ord(c) - 63).bit_count() for c in code[1:]), 19) == group
            ]
            require(sorted(found) == target, "different terminal multiset")
            require(summary(rows, counts, found) == report[str(group)], "changed count table")
            print(
                "Both searches agree on",
                len(rows),
                "cores and",
                len(found),
                "completions",
                flush=True,
            )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", nargs="?", choices=["saved", "catalogue", "full"], default="saved")
    args = parser.parse_args()
    replay(args.mode, int(os.getenv("JOBS", "2")))
