"""Check the saved (4,3) counters or regenerate specified coverage."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse
import hashlib
import os
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
DATA = (ROOT / "core10.txt").read_bytes()
N = 12172
PROGRAMS = ("orbits", "rectangles", "supports")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def parse(raw, lo, hi, tag):
    rows = []
    for line in raw.splitlines():
        parts = line.split()
        require(len(parts) == 5 and parts[0] == tag, "unexpected terminal or bad record")
        i, p, q, r = map(int, parts[1:])
        require(lo + len(rows) == i < hi and min(p, q, r) >= 0, "index or sign")
        if tag == b"O":
            require(q == 0 and r == p, "unequal budgets preclude a side swap")
        else:
            require(r == 0 and bool(q) == bool(p), "survivor or empty search")
        rows.append((p, q, r))
    require(len(rows) == hi - lo, "incomplete interval")
    return rows


def compare(profiles, first, second):
    require(first == second, "attachment disagreement")
    require([p for p, _, _ in first] == [n for n, _, _ in profiles], "profile disagreement")
    return first


def verify_saved():
    require(len(DATA.splitlines()) == N, "core catalogue")
    saved = (ROOT / "records.txt").read_bytes()
    rows = parse(saved, 0, N, b"C")
    digest = hashlib.sha256(DATA + saved).hexdigest()
    require(digest == "9d899c7121d3f98955c34e51c60426bd6ed303c05a9434afcdb8266b89822ae5", "core or counter digest")
    totals = (sum(p > 0 for p, _, _ in rows), *map(sum, zip(*rows)))
    require(totals == (6916, 38276840, 11639930503, 0), "totals")
    print("12172 cores, %d active, %d profiles, %d visits per traversal, %d survivors" % totals,
          flush=True)
    return rows


def run(mode, jobs):
    require(jobs > 0, "worker count")
    expected = verify_saved()
    if mode == "saved":
        return
    with tempfile.TemporaryDirectory() as tmp:
        def build(name):
            exe = Path(tmp).resolve() / name
            flags = ["-DEIGHT_DEFICITS"] if name in PROGRAMS[1:] else []
            subprocess.run([os.getenv("CXX", "g++"), "-O3", "-std=c++17", "-Wall",
                            "-Wextra", *flags, ROOT / (name + ".cpp"), "-o", exe], check=True)
            return exe

        result = subprocess.check_output([build("catalogue9")], input=DATA)
        require(result == (ROOT / "catalogue9.txt").read_bytes(), "catalogue coverage")
        print("Catalogue matched by independent extensions.", flush=True)
        if mode == "catalogue":
            return
        names = PROGRAMS[:1] if mode == "profiles" else PROGRAMS
        binaries = [build(name) for name in names]
        starts = [0, 12170] if mode == "sample" else range(0, N, 10)

        def one(lo):
            hi = min(N, lo + 10)
            results = []
            for exe in binaries:
                raw = subprocess.check_output([exe, str(lo), str(hi), "43"], input=DATA)
                results.append(parse(raw, lo, hi, b"O" if exe.name == "orbits" else b"C"))
            if mode == "profiles":
                want = [(p, 0, p) for p, _, _ in expected[lo:hi]]
                require(results[0] == want, f"profile disagreement at {lo}")
            else:
                require(compare(*results) == expected[lo:hi], f"counter disagreement at {lo}")

        with ThreadPoolExecutor(jobs) as pool:
            list(pool.map(one, starts))
        print(len(starts), mode, "intervals matched.")


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("mode", nargs="?", default="saved",
                     choices=["saved", "catalogue", "sample", "profiles", "full"])
    run(cli.parse_args().mode, int(os.getenv("JOBS", "2")))
