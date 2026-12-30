"""Reproduce the graph6 streams, the screening and both completion traversals."""
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json
import os
import subprocess
import tempfile
from audit import audit, require

# M, core order, attachment code, number of contiguous chunks. Code 56 means
# insert a degree-five vertex first, then a degree-six vertex.
CASES = [
    (33, 15, 5, 1), (33, 15, 6, 4), (33, 15, 7, 4),
    (33, 14, 55, 24), (33, 14, 56, 96), (33, 14, 57, 2),
    (33, 14, 66, 2), (33, 14, 67, 1),
    (33, 13, 555, 144), (33, 13, 556, 4)
]


def source(m, n, r):
    edges = m - sum(map(int, str(r)))
    return n, edges, (3 if edges in (17, 20) else 4)


def generate(work, spec):
    n, e, d = spec
    path = work / f"core-{n}-{e}.g6"
    with path.open("wb") as out:
        subprocess.run([os.getenv("GENG", "nauty-geng"), f"-tD{d}", str(n), str(e)],
                       stdout=out, check=True)
    return spec, path


def chunks(paths):
    for m, n, r, parts in CASES:
        path = paths[source(m, n, r)]
        width = 2+(n*(n-1)//2+5)//6
        count, left = divmod(path.stat().st_size, width)
        require(count and not left, "graph6 stream size")
        for j in range(parts):
            start, end = count*j//parts, count*(j+1)//parts
            yield m, n, r, j, path, width, start, end


def verify(work, job):
    m, n, r, j, graph_file, width, start, end = job
    tag = f"{m}-{n}-{r}-{j:02d}"
    terms = work / (tag+".term")
    with tempfile.TemporaryFile(dir=work) as screened, graph_file.open("rb") as src:
        src.seek(width*start)
        proc = subprocess.run([work/"screen", str(n), str(m), str(r)],
                              input=src.read(width*(end-start)), stdout=screened,
                              stderr=subprocess.PIPE, check=True)
        stats = list(map(int, proc.stderr.split()))
        require(len(stats) == 7 and stats[0] == end-start, "graph6 record count")
        screened.seek(0)
        with terms.open("wb") as dest:
            proc = subprocess.run([work/"finish"], stdin=screened, stdout=dest,
                                  stderr=subprocess.PIPE, check=True)
        final = list(map(int, proc.stderr.split()))
        require(len(final) == 12 and final[0] == stats[-1], "completion input count")
        screened.seek(0)
        other = subprocess.run([work/"alternate"], stdin=screened, capture_output=True, check=True)
        require(list(map(int, other.stderr.split())) == [stats[-1], final[-1]], "second search counts")
    data = terms.read_bytes()
    projected = [line.rsplit(b" ", 1)[0] for line in data.splitlines()]
    require(sorted(projected) == sorted(other.stdout.splitlines()), "multiset disagreement")
    hist = audit(terms, m)
    require(sum(v for _, v in hist) == final[-1], "audit count")
    return (m, n, r, j), (stats, final, hist, data)


def combine(results, dest):
    cases = []
    for m, n, r, parts in CASES:
        rows = [results[m, n, r, j] for j in range(parts)]
        stats, final, hist, records = zip(*rows)
        counts = Counter()
        for h in hist:
            counts.update(dict(h))
        cases.append(dict(edges=m, core=list(source(m, n, r)), attachment=r,
                          screens=list(map(sum, zip(*stats))), completion=list(map(sum, zip(*final))),
                          witness_costs=sorted(counts.items())))
    summary = []
    for m in (33,):
        data = b"".join(results[key][3] for key in sorted(results) if key[0] == m)
        path = dest / f"terminal-{m}.txt"
        path.write_bytes(data)
        summary.append(dict(edges=m, witnesses=len(data.splitlines()), costs=audit(path, m),
                            sha256=sha256(data).hexdigest()))
    return json.dumps(dict(cases=cases, summary=summary), indent=2)+"\n"


def compile_tools(work):
    for tool in ("screen", "finish", "alternate"):
        subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall", "-Wextra",
                        "-Werror", tool+".cpp", "-o", work/tool], check=True)


if __name__ == "__main__":
    work = Path(tempfile.mkdtemp(prefix="pivot-33-")).resolve()
    print("Replay directory", work, flush=True)
    compile_tools(work)
    specs = sorted({source(m, n, r) for m, n, r, _ in CASES})
    with ThreadPoolExecutor(int(os.getenv("JOBS", "4"))) as pool:
        paths = dict(pool.map(lambda spec: generate(work, spec), specs))
        results = dict(pool.map(lambda job: verify(work, job), chunks(paths)))
    actual = combine(results, work)
    (work/"results.json").write_text(actual)
    require(actual == Path("results.json").read_text(), "reference mismatch")
    print("All screens, multisets, terminal checks and file digests matched.")
