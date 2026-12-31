"""Rebuild the integer tables, graphs, support lists and sparse-half records."""

import argparse, json, os, subprocess, tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from itertools import combinations
from pathlib import Path
from audit import ROOT, fee, large, read_rows, require, validate
from cases import cuts, words
from isolated import run as isolated
from support_fill import support_fill


def compile_one(dest, name, audit=False):
    exe = dest / (name + ("-audit" if audit else ""))
    flags = ["-O3", "-std=c++17", "-Wall", "-Wextra"] + (["-DAUDIT"] if audit else [])
    subprocess.run(
        [os.environ.get("CXX", "g++"), *flags, ROOT / (name + ".cpp"), "-o", exe], check=True
    )
    return exe


def checked_words():
    cases = []
    for t in range(4, 8):
        batch = sorted(words(t))
        require(len(batch) == len(set(batch)), "duplicate case")
        cases.extend(batch)
    require(len(set(cases)) == len(cases) == 58, "case coverage")
    return cases


def weighted(line, case):
    parts = line.split()
    require(parts[:2] == ["C", case], "unexpected survivor or missing counts")
    nums = list(map(int, parts[2:]))
    require(len(nums) >= 16 and nums[13] == 0 and len(nums) == 16 + nums[14], "malformed counts")
    require(min(nums) >= 0 and nums[9] == nums[-1], "invalid leaf total")
    return nums


def placements(text):
    """Independently derive compatible deficit placements for support-fill."""
    for line in text.splitlines():
        if not line.startswith("V "):
            continue
        *s, forced = map(int, line.split()[1:])
        rows = [[i for i in range(18) if m >> i & 1] for m in s]
        for pair in [()] + [
            pair
            for pair in combinations(range(18), 2)
            if all(len(set(pair) & set(row)) == 1 for row in rows)
        ]:
            if forced & ~sum(1 << i for i in pair):
                continue
            yield dict(
                degree=9,
                deficits=[1 + int(i in pair) for i in range(18)],
                supports=rows,
                count_all=True,
            )


def big_check(dest, external=False):
    generator = compile_one(dest, "subcubic")
    run = subprocess.run([generator, "generate"], capture_output=True, check=True)
    data = {f: [code for code in run.stdout.splitlines() if code[0] == 63 + f] for f in (16, 17)}
    require([len(data[f]) for f in data] == [74391, 16381], "catalogue sizes")
    if external:
        stream = b"".join(
            subprocess.check_output(
                [os.environ.get("GENG", "nauty-geng"), "-t", "-d2", "-D3", str(f), str(e)]
            )
            for f, e in ((16, 22), (17, 25))
        )
        subprocess.run([generator, "compare"], input=stream, check=True)
        print("Independent nauty catalogues matched by explicit isomorphisms.", flush=True)
    cycles = compile_one(dest, "cycles")
    streams = {
        tag: subprocess.check_output(
            [cycles, str(tag)], input=b"\n".join(data[17 if tag == 17 else 16]) + b"\n"
        ).decode()
        for tag in (0, 1, 2, 3, 17)
    }
    matching = subprocess.check_output([compile_one(dest, "matching")], text=True)
    stats, rows = large(data, streams, matching)
    stats["generator"] = run.stderr.decode().splitlines()
    stats["catalogue_sha256"] = sha256(run.stdout).hexdigest()
    hist = Counter()
    for job in placements(matching):
        answer = support_fill(**job)
        require(answer["exhaustive"], "support-fill cutoff")
        hist[answer["count"]] += 1
    stats["independent_counts"] = {str(k): v for k, v in sorted(hist.items())}
    require(
        sum(hist.values()) == stats["completion"]["placements"]
        and sum(k * v for k, v in hist.items()) == stats["completion"]["maximal"],
        "completion mismatch",
    )
    return stats, rows


def run(mode, jobs, external=False):
    require(jobs > 0, "positive number of jobs required")
    report = json.loads((ROOT / "counts.json").read_text())
    cases = checked_words()
    require(
        report["cuts"] == {str(t): list(map(list, cuts(t))) for t in range(4, 12)}, "cut mismatch"
    )
    require(report["isolated"] == isolated(), "light-row counts")
    require(list(report["weighted"]) == cases, "weighted cases")
    for word in cases:
        for label in ("weighted", "reversed"):
            nums = report[label][word]
            require(weighted("C " + word + " " + " ".join(map(str, nums)), word) == nums, "counts")
        require(report["weighted"][word][:9] == report["reversed"][word][:9], "wing mismatch")
    rows = read_rows()
    hist = Counter((len(r["deficient"]), fee(validate(r), r["half"])) for r in rows)
    require(
        hist == Counter({(16, 15): 292, (18, 13): 2, (18, 14): 26, (18, 15): 92}),
        "witness histogram",
    )
    require(support_fill(**json.loads((ROOT / "fill.json").read_text()))["count"] == 2, "example")
    print(
        "Cut table, isolated vertices, 58 case names and 412 labeled graphs with halves checked.",
        flush=True,
    )
    if mode == "saved":
        return
    with tempfile.TemporaryDirectory() as temp:
        dest = Path(temp).resolve()
        observed, computed = big_check(dest, external)
        require(observed == report["large"] and computed == rows, "large-case disagreement")
        print(
            "Catalogues, cycles, paths and matchings reproduced. All 1,290 placements cross-checked.",
            flush=True,
        )
        if mode == "large":
            return
        for label in ("weighted", "reversed"):
            exe = compile_one(dest, "weighted", label == "reversed")

            def one(word):
                line = subprocess.check_output([exe, word], text=True)
                data = weighted(line, word)
                require(data == report[label][word], label + " disagreement on " + word)
                return data[9]

            with ThreadPoolExecutor(jobs) as pool:
                total = sum(pool.map(one, cases))
            print(
                label,
                len(cases),
                "cases,",
                total,
                "support lists and zero maximal graphs.",
                flush=True,
            )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", nargs="?", choices=["saved", "large", "full"], default="saved")
    parser.add_argument(
        "--nauty", action="store_true", help="also compare against nauty in large or full mode"
    )
    args = parser.parse_args()
    if args.nauty and args.mode == "saved":
        parser.error("--nauty requires large or full mode")
    run(args.mode, int(os.getenv("JOBS", "2")), args.nauty)
