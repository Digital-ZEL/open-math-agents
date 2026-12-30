"""Regenerate each graph6 stream and compare two attachment traversals."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json
import os
import subprocess
import tempfile

from check_witnesses import audit, require

ORDERS = {8: 410, 9: 1897, 10: 12172}
CASES = [(n, m) for n in (8, 9) for m in (34, 35, 36)] + [(10, 40)]
TOOLS = ("anchors", "reverse")


def tasks():
    for n, count in ORDERS.items():
        # The early sparse nine-vertex cores are the most expensive.
        start = 0
        while start < count:
            size = 1 if n == 9 and start < 120 else 12 if n != 10 else 32
            end = min(start+size, count)
            for order, m in CASES:
                if order == n:
                    yield n, m, start, end
            start = end


def parse(raw, n, m, start, end):
    stats, records = [], []
    for line in raw.splitlines(keepends=True):
        fields = line.split()
        if fields[0] == b"C":
            row = list(map(int, fields[1:]))
            require(len(row) == 10 and row[0] == start+len(stats), "core sequence")
            stats.append(row[1:])
        else:
            require(fields[0] == b"T" and list(map(int, fields[1:4])) == [n, m, start+len(stats)],
                    "terminal sequence")
            records.append(line)
    require(len(stats) == end-start and sum(row[6] for row in stats) == len(records), "chunk size")
    return stats, sorted(records)


def job(work, task):
    n, m, start, end = task
    runs = []
    for tool in TOOLS:
        with (work / f"core{n}.txt").open("rb") as src:
            data = subprocess.check_output([work/tool, *map(str, task)], stdin=src)
        runs.append(parse(data, *task))
    return compare(task, *runs)


def compare(task, first, second):
    require(first[1] == second[1], f"terminal disagreement {task}")
    require([r[:4] for r in first[0]] == [r[:4] for r in second[0]], f"profile mismatch {task}")
    return task, (first[0], second[0], first[1])


def combine(work, results):
    cases, raw = [], b""
    for n, m in CASES:
        chunks = [results[key] for key in sorted(results) if key[:2] == (n, m)]
        rows, other, records = zip(*chunks)
        data = b"".join(sorted(line for part in records for line in part))
        raw += data
        summary = dict(core=n, residual=m, cores=ORDERS[n], terminals=len(data.splitlines()))
        for name, blocks in zip(TOOLS, (rows, other)):
            stats = [row for block in blocks for row in block]
            require(len(stats) == ORDERS[n], "missing cores")
            summary[name] = list(map(sum, zip(*stats)))
            require(summary[name][6] == summary["terminals"], "terminal total")
        cases.append(summary)
    (work / "terminal.txt").write_bytes(raw)
    report = dict(cases=cases, audit=audit(raw))
    text = json.dumps(report, indent=2)+"\n"
    (work / "results.json").write_text(text)
    return text


def build(work):
    for tool in TOOLS:
        subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                        "-Werror", tool+".cpp", "-o", work/tool], check=True)
    for n, count in ORDERS.items():
        raw = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-tq", str(n)])
        file = f"core{n}.txt"
        require(len(raw.splitlines()) == count and raw == Path(file).read_bytes(), "core stream")
        (work/file).write_bytes(raw)
        print(file, count, sha256(raw).hexdigest(), flush=True)


if __name__ == "__main__":
    work = Path(tempfile.mkdtemp(prefix="edge-anchors-")).resolve()
    print("Replay directory", work, flush=True)
    build(work)
    jobs = sorted(tasks(), key=lambda t: (t[0] != 9, t[2], t[1]))
    with ThreadPoolExecutor(int(os.getenv("JOBS", "4"))) as pool:
        results = dict(pool.map(lambda t: job(work, t), jobs))
    report = combine(work, results)
    require(report == Path("results.json").read_text(), "counts or record digest")
    require((work/"terminal.txt").read_bytes() == Path("terminal.txt").read_bytes(), "witnesses")
    print("All core streams, profile counts, terminal multisets and witnesses matched.")
