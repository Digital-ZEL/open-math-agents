"""Reproduce the catalogue check and the searches, or just audit the saved data."""

import argparse, os, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
from pathlib import Path
from audit import audit, require, ROOT, CORES


def saved():
    table = [
        tuple(map(int, line.split())) for line in (ROOT / "counts.txt").read_text().splitlines()
    ]
    require(
        [r[0] for r in table] == list(range(12172))
        and all(len(r) == 5 and min(r) >= 0 for r in table),
        "counts",
    )
    require(
        tuple(sum(r[j] for r in table) for j in range(1, 5))
        == (10323928, 151666527, 151671425, 1729),
        "summaries",
    )
    records = Counter((r[0], r[1]) for r in audit())
    frequencies = Counter()
    for (i, _), mult in records.items():
        frequencies[i] += mult
    require(all(frequencies[i] == n for i, _, _, _, n in table), "terminal counts")
    print("12172 cores, 10323928 profiles, 1729 improvements and sparse halves checked", flush=True)
    return table, records


def compile_in(name, path):
    exe = path / name
    subprocess.run(
        [
            os.getenv("CXX", "g++"),
            "-O3",
            "-std=c++17",
            "-Wall",
            "-Wextra",
            str(ROOT / (name + ".cpp")),
            "-o",
            exe,
        ],
        check=True,
    )
    return exe


def rerun(mode, jobs):
    table, expected = saved()
    if mode == "saved":
        return
    stream = (ROOT / "core10.txt").read_bytes()
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp).resolve()
        gen = compile_in("catalogue", dest)
        out = subprocess.check_output([gen], input=stream)
        require(out == (ROOT / "catalogue.txt").read_bytes(), "extension totals")
        print("Independent extension check passed", flush=True)
        if mode == "catalogue":
            return
        for name, column in (("rectangles", 2), ("supports", 3)):
            if mode != "full" and name != mode:
                continue
            exe = compile_in(name, dest)

            def shard(bounds):
                lo, hi = bounds
                raw = subprocess.check_output([exe, str(lo), str(hi)], input=stream)
                ids = []
                found = Counter()
                for line in raw.decode("ascii").splitlines():
                    code, *fields = line.split()
                    i, *data = map(int, fields)
                    require(lo <= i < hi, "shard id")
                    if code == "R":
                        require(len(data) == 28, "adjacency list")
                        found[i, tuple(data)] += 1
                    else:
                        require(
                            code == "C" and data == [table[i][1], table[i][column], table[i][4]],
                            f"{name} count at {i}",
                        )
                        ids.append(i)
                require(ids == list(range(lo, hi)), "coverage")
                return found

            bounds = [(i, i + 1) for i in range(150)] + [
                (i, min(i + 50, len(CORES))) for i in range(150, len(CORES), 50)
            ]
            bounds.sort(key=lambda t: -sum(table[i][column] for i in range(*t)))
            actual = Counter()
            with ThreadPoolExecutor(jobs) as pool:
                for batch in pool.map(shard, bounds):
                    actual.update(batch)
            require(actual == expected, name + " terminal multiset")
            print(name, "all profiles counted and labeled terminal multiset matched", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "mode",
        choices=["saved", "catalogue", "rectangles", "supports", "full"],
        nargs="?",
        default="saved",
    )
    args = parser.parse_args()
    rerun(args.mode, int(os.getenv("JOBS", "2")))
