"""Run both 38-edge traversals, compare per core and audit all coverage survivors."""
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
from hashlib import sha256
import json
import subprocess
import os
import tempfile
from check_capacity import require, audit, parse
from column_capacity import column_capacity

N = 12172


def first(blob, i, m=38):
    lines = blob.splitlines()
    if not lines:
        return [0]*8, []
    nums = list(map(int, lines[-1].split()[:-1]))
    require(len(nums) == 33 and nums[0] == i, "prefix counters")
    raw = []
    for line in lines[:-1]:
        tag, *fields = line.split()
        a = list(map(int, fields))
        require(tag == b"T" and a[:2] == [m, i] and a[19] == len(a)-20, "prefix record")
        raw.append(a[2:20]+sorted(a[20:]))
    require(nums[21] == len(raw), "prefix count")
    return [nums[2]]+nums[15:22], sorted(raw)


def second(blob, i):
    lines = blob.splitlines()
    counts = list(map(int, lines[-1].split()))
    require(len(counts) == 9 and counts[0] == i and counts[7] == len(lines)-1, "alternate count")
    all_records, survivors = [], []
    for line in lines[:-1]:
        tag, *values = line.split()
        require(tag == b"T", "alternate record")
        v = list(map(int, values))
        job, _, columns = parse(" ".join(map(str, [i, *v])))
        r = column_capacity(**job)
        require(columns == r["columns"] and r["status"] == "excluded", "unresolved column list")
        if r["stage"] == "capacity":
            survivors.append(v)
        all_records.append(v)
    return counts[1:8]+[len(survivors)], sorted(survivors), sorted(all_records)


def compare(i, p, a):
    counts, filtered, records = second(a, i)
    require((counts, filtered) == first(p, i), f"mismatch on core {i}")
    return counts, records


def job(work, i):
    def run(name):
        with (work/"core10.txt").open("rb") as src:
            return subprocess.check_output([work/name, "38", str(i), str(i+1)], stdin=src)
    return compare(i, run("prefix"), run("alternate"))


def save(work, blocks):
    require(sorted(blocks) == list(range(N)), "incomplete stream")
    totals, rows, records = [], [], []
    for i in range(N):
        counts, group = blocks[i]
        totals.append(counts)
        rows.append(" ".join(map(str, [i, *counts]))+"\n")
        records.extend(" ".join(map(str, [i, *r]))+"\n" for r in group)
    fields = ("profiles", "constructions", "five", "marked", "full_and_union", "preliminary",
              "covered", "compulsory")
    report = dict(cores=N, with_profiles=sum(t[0] > 0 for t in totals), **dict(zip(fields, map(sum, zip(*totals)))))
    require(report["covered"] == len(records), "record total")
    for name, values in [("counts", rows), ("terminal", records)]:
        raw = "".join(values).encode()
        (work/(name+".txt")).write_bytes(raw)
        report[name+"_sha256"] = sha256(raw).hexdigest()
    (work/"results.json").write_text(json.dumps(report, indent=2)+"\n")


if __name__ == "__main__":
    work = Path(tempfile.mkdtemp(prefix="column-capacity-")).resolve()
    print("Working directory", work, flush=True)
    data = subprocess.check_output([os.getenv("GENG", "nauty-geng"), "-tq", "10"])
    require(len(data.splitlines()) == N and data == Path("core10.txt").read_bytes(), "nauty input")
    (work/"core10.txt").write_bytes(data)
    for tool in ["prefix", "alternate"]:
        subprocess.run([os.getenv("CXX", "g++"), "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror",
                        tool+".cpp", "-o", work/tool], check=True)
    blocks = {}
    with ThreadPoolExecutor(int(os.getenv("JOBS", "4"))) as pool:
        pending = {pool.submit(job, work, i): i for i in range(N)}
        for f in as_completed(pending):
            blocks[pending[f]] = f.result()
            if len(blocks) % 500 == 0:
                print(len(blocks), "matched", flush=True)
    save(work, blocks)
    for name in ["results.json", "terminal.txt"]:
        require((work/name).read_bytes() == Path(name).read_bytes(), name)
    result = audit(Path("terminal.txt").read_text().splitlines(), True)
    require(result == json.loads(Path("audit.json").read_text()), "audit")
    print("All cores, counters, multisets and rejection checks matched.")
