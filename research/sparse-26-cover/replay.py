"""Rebuild the search from graph6. Match every core and all penultimate rows."""
from concurrent.futures import ThreadPoolExecutor, as_completed
from hashlib import sha256
from pathlib import Path
import json
import os
import subprocess
import tempfile

N = 12172
TOOLS = ("residual", "independent")
COLUMNS = ("profiles", "constructions", "five", "marked", "full_and_union", "covered", "remaining")


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def parse(raw, start, stop):
    records, rows, group = [], [], []
    for line in raw.splitlines():
        if line.startswith(b"T "):
            masks = bytes(map(int, line[2:].split()))
            require(len(masks) == 10 and min(masks) and max(masks) < 128, "owner masks")
            group.append(masks)
        else:
            idx, *values = map(int, line.split())
            require(idx == start + len(rows) and len(values) == len(COLUMNS), "core sequence")
            require(values[-1] == 0 and values[-2] == len(group), "record count")
            records.extend(idx.to_bytes(2, "big") + g for g in sorted(group))
            rows.append(values)
            group = []
    require(len(rows) == stop-start and not group, "truncated chunk")
    return rows, records


def job(work, task):
    m, start, stop = task
    runs = []
    for tool in TOOLS:
        with (work/"core10.txt").open("rb") as src:
            raw = subprocess.check_output([work/tool, *map(str, task)], stdin=src)
        runs.append(parse(raw, start, stop))
    require(runs[0] == runs[1], f"enumerator disagreement at {task}")
    return task, runs[0]


def collect(work, results):
    report, sample = {}, []
    for m in [36, 37]:
        chunks = [results[t] for t in sorted(results) if t[0] == m]
        rows = [r for block, _ in chunks for r in block]
        require(len(rows) == N, "core count")
        raw = "".join(" ".join(map(str, [i, *v]))+"\n" for i, v in enumerate(rows)).encode()
        (work/f"counts-{m}.txt").write_bytes(raw)
        records = [r for _, block in chunks for r in block]
        require(len(records) == sum(r[-2] for r in rows), "penultimate count")
        totals = dict(zip(COLUMNS, map(sum, zip(*rows))))
        report[m] = dict(cores=N, with_profiles=sum(bool(r[0]) for r in rows), **totals,
                         counts_sha256=sha256(raw).hexdigest(),
                         rows_sha256=sha256(b"".join(records)).hexdigest())
        # Keep all records at 36. At 37 keep the first and last record of each
        # nonempty core, plus regular checkpoints in the entire sequence.
        for j, rec in enumerate(records):
            if (m == 36 or j % 4096 == 0 or j+1 == len(records)
                    or records[j-1][:2] != rec[:2] or records[j+1][:2] != rec[:2]):
                sample.append(f"{m} {j} {int.from_bytes(rec[:2], 'big')} {rec[2:].hex()}\n")
    (work/"sample.txt").write_text("".join(sample))
    (work/"results.json").write_text(json.dumps(report, indent=2)+"\n")


def run(work):
    for tool in TOOLS:
        subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                        "-Werror", tool+".cpp", "-o", work/tool], check=True)
    cores = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-tq", "10"])
    require(len(cores.splitlines()) == N and cores == Path("core10.txt").read_bytes(), "graph6")
    (work/"core10.txt").write_bytes(cores)
    print("graph6", N, sha256(cores).hexdigest(), flush=True)
    tasks = [(m, i, min(i+8, N)) for i in range(0, N, 8) for m in [37, 36]]
    results = {}
    with ThreadPoolExecutor(int(os.getenv("JOBS", "4"))) as pool:
        for f in as_completed([pool.submit(job, work, t) for t in tasks]):
            key, result = f.result()
            results[key] = result
            if len(results) % 250 == 0:
                print(len(results), "chunks matched", flush=True)
    collect(work, results)


if __name__ == "__main__":
    directory = Path(tempfile.mkdtemp(prefix="sparse-side-")).resolve()
    print("Replay directory", directory, flush=True)
    run(directory)
    for name in ("sample.txt", "results.json"):
        require((directory/name).read_bytes() == Path(name).read_bytes(), name)
    print("Matched every core, all counts, both penultimate multisets, their digests and the sample.")
