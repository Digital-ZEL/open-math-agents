"""Rebuild the two incidence tests and compare the intervening data, offline."""

import json
import os
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path

from deficits import audit
from weights import data, feasible, lists, name

ROOT = Path(__file__).resolve().parent
CORES = ROOT / "core10.txt"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def brute_lists(total):
    """An independent enumeration by a nondecreasing row word."""

    def rec(start, need, deficit, left, prefix):
        if need < left * start or need > 9 * left or deficit > 12:
            return
        if not left:
            if sum(prefix[:5]) >= 10:
                yield name([i for i in prefix if i < 4], [i for i in prefix if i > 4])
            return
        for v in range(start, min(9, need // left) + 1):
            yield from rec(v, need - v, deficit + max(0, 4 - v), left - 1, prefix + [v])

    return sorted(rec(1, total, 0, 18, []))


def required(light, p):
    """A lower bound on edges induced by the other rows."""
    k = len(light)
    if k <= 5:
        return {3: 22, 4: 19, 5: 16}[k]
    h = 9 * k - sum(light) - 2 * p
    numerator = (k - 5) * (k - 1) * h + (k - 5) * (k - 6) * p
    return 16 - numerator // (k * (k - 1))


def run(exe, *args, content=b""):
    result = subprocess.run(
        [exe, *map(str, args)], input=content, capture_output=True, check=True
    )
    return result.stdout, result.stderr


def normalized(raw):
    lines = []
    for line in raw.splitlines():
        words = line.split()
        require(
            len(words) == 9 and all(len(t) == 10 and t.isdigit() for t in words),
            "column syntax",
        )
        lines.append(b" ".join(sorted(words)))
    require(len(set(lines)) == len(lines), "duplicate type multiset")
    return sorted(lines)


def parse_table(blob, keys):
    rows = [line.split() for line in blob.decode().splitlines()]
    require([line[0] for line in rows] == keys, "key coverage")
    return {line[0]: list(map(int, line[1:])) for line in rows}


def build_all(dest, jobs):
    def compile_one(source):
        result = dest / source.stem
        subprocess.run(
            [
                os.getenv("CXX", "g++"),
                "-std=c++17",
                "-O3",
                "-Wall",
                "-Wextra",
                source,
                "-o",
                result,
            ],
            check=True,
        )
        return source.stem, result

    with ThreadPoolExecutor(jobs) as pool:
        return dict(pool.map(compile_one, sorted(p for p in ROOT.glob("*.cpp") if p.stem not in {"rectangles", "supports", "orbits"})))


def cases(programs, W, jobs):
    weights = list(lists(W))
    keys = [name(l, h) for l, h in weights]
    require(sorted(keys) == brute_lists(W), "weight list coverage")
    raw, err = run(
        programs["dual"], "lists", content="".join(k + "\n" for k in keys).encode()
    )
    other = parse_table(raw, keys)
    selected = []
    for key, (light, high) in zip(keys, weights, strict=True):
        result = feasible(data(light, high))
        require([result] == other[key], "type feasibility " + key)
        if result:
            selected.append(key)
    content = "".join(k + "\n" for k in selected).encode()
    first = parse_table(run(programs["light"], content=content)[0], selected)
    second = parse_table(run(programs["padded"], CORES, content=content)[0], selected)
    survivors = []
    report = {}
    for key in selected:
        a, b, p = first[key]
        pad, ok, q = second[key]
        require(
            p == q and bool(b) == bool(ok) == (p != 99), "light graph mismatch " + key
        )
        report[key] = dict(
            labeled=a, passing=b, padded=pad, weighted=ok, least_edges=p if b else None
        )
        if b:
            survivors.append(key)
    print(
        W,
        len(keys),
        "weight lists,",
        len(selected),
        "type-feasible,",
        len(survivors),
        "after light test",
        flush=True,
    )

    def one(key):
        p = first[key][-1]
        limit = required(list(map(int, key.split("+")[0])), p)
        a, summary = run(programs["types"], key)
        b, summary2 = run(programs["dual"], key)
        lines = normalized(a)
        require(summary == summary2 and lines == normalized(b), "type mismatch " + key)
        types, words, local, kept = parse_table(summary, [key])[key]
        require(kept == len(lines), "column total " + key)
        checks = []
        for exe, source in [("prefix", a), ("groups", b)]:
            out, err = run(programs[exe], key, limit, content=source)
            parts, totals = out.decode().strip().split("|")
            data = parse_table(parts.encode(), [key])[key]
            require(
                not err and len(data) == 12 and data[0] == limit and data[2] == kept,
                "prefix record " + key,
            )
            checks.append((data, list(map(int, totals.split()))))
        (path, ends), (other_path, other_ends) = checks
        require(
            path == other_path and ends == [0] * 5 and other_ends == [0],
            "completion or mismatch " + key,
        )
        return dict(
            required=limit,
            types=types,
            words=words,
            local=local,
            retained=kept,
            sha256=sha256(b"\n".join(lines)).hexdigest(),
            signatures=path[1],
            prefixes=path[2:],
            complete=ends[0],
        )

    with ThreadPoolExecutor(jobs) as pool:
        for key, row in zip(survivors, pool.map(one, survivors), strict=True):
            report[key]["check"] = row
            print(
                W,
                key,
                row["required"],
                row["retained"],
                row["prefixes"][-1],
                row["complete"],
                flush=True,
            )
    return dict(
        weights=len(keys),
        admitted=len(selected),
        passing=len(survivors),
        records=report,
    )


def regenerate(jobs):
    require(jobs > 0, "nonpositive job count")
    with tempfile.TemporaryDirectory() as tmp:
        programs = build_all(Path(tmp), jobs)
        cat, err = run(programs["catalogue9"], content=CORES.read_bytes())
        require(cat == (ROOT / "catalogue9.txt").read_bytes(), "order-ten catalogue")
        require(audit() == json.loads((ROOT / "deficits.json").read_text()), "deficit replay")
        print("Catalogue complete. Light deficit at most twelve.", flush=True)
        return {str(w): cases(programs, w, jobs) for w in range(60, 64)}


if __name__ == "__main__":
    report = regenerate(int(os.getenv("JOBS", "2")))
    require(
        report == json.loads((ROOT / "counts.json").read_text()),
        "saved results mismatch",
    )
    print(
        "All light minima, type multisets and prefix counts matched. No complete incidence matrix."
    )
