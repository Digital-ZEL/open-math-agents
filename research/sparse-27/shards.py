"""Parallel replay of one large core. The full replay also works without splitting."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import sys
import subprocess

from replay import TOOLS, compare, parse, profiles, require

# There is one call tree per core per traversal. Each shard walks the same
# prefix through depth three. Number the depth-four calls in arrival order.
# Exactly one shard visits each subtree. Count the shared prefix only once.
SPLIT = """    static long long seen = 0;
    static int part = stoi(getenv("PART")), parts = stoi(getenv("PARTS"));
    if (i == 4 && seen++ % parts != part) return;
    if (i >= 4 || part == 0) steps[i]++;"""


def build(root, tool):
    source = Path(tool+".cpp").read_text()
    require(source.count("    steps[i]++;") == 1, "unexpected call counter")
    # Each translation unit uses the original includes in this directory.
    path = root/(tool+"-sharded.cpp")
    path.write_text(source.replace("    steps[i]++;", SPLIT))
    subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                    "-Werror", "-I.", path, "-o", root/tool], check=True)


def aggregate(i, entry, parts, blocks):
    require(parts > 0 and set(blocks) == set(range(parts)), "missing or extra shard")
    counts = [1, *entry[1:], 0, 0, 0, 0, 0]
    records = []
    for j in range(parts):
        row, assignments = parse(i, entry, blocks[j])
        for k in range(4, 9):
            counts[k] += row[k]
        records.extend(assignments)
    header = "C "+" ".join(map(str, [i, *counts]))+"\n"
    return b"".join(sorted(records))+header.encode("ascii")


def run(i, parts, workers):
    entry = profiles(Path("profile-counts.txt").read_bytes())[i]
    results = []
    with TemporaryDirectory() as tmp, ThreadPoolExecutor(workers) as pool:
        root = Path(tmp)
        for tool in TOOLS:
            build(root, tool)

            def job(part):
                with Path("core10.txt").open("rb") as f:
                    return subprocess.check_output([root/tool, "10", "39", str(i), str(i+1)],
                                                   env=dict(os.environ, PART=str(part),
                                                            PARTS=str(parts)), stdin=f)

            blocks = dict(enumerate(pool.map(job, range(parts))))
            results.append(aggregate(i, entry, parts, blocks))
    a, b, rows = compare(i, entry, *results)
    counts = [int(x) for line in Path("counts.txt").read_text().splitlines()
              if line.split()[0] == str(i) for x in line.split()]
    require(counts == [i, entry[0], *a, *b[7:]], "combined counts")
    with Path("terminal.txt").open("rb") as f:
        require(rows == [r for r in f if int(r.split()[3]) == i], "combined records")
    print("Matched both traversals on core", i, "using", parts, "shards each.")


if __name__ == "__main__":
    require(len(sys.argv) == 3, "usage: python3 -B shards.py CORE PARTS")
    run(int(sys.argv[1]), int(sys.argv[2]), int(os.getenv("JOBS", "4")))
