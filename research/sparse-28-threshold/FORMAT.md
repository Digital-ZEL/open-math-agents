# Replaying the marked pairs at 123 edges

Use Python 3.10 or newer, a C++17 compiler with GCC-compatible bit operations and Lean 4.33.1. From this directory run

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay.py sample
JOBS=4 python3 -B replay.py orbits
JOBS=4 python3 -B replay.py full
lean Marked.lean
```

On macOS replace the first command with `shasum -a 256 -c SHA256SUMS`. The Python replay and C++ searches are offline. Set CXX to another compiler path if necessary. The default job count is two. Full mode can take several CPU hours. A compiler, executable temporary directory and sufficient time are necessary for the rebuilding modes.

## What the modes check

- The default checks the saved records, orbit arithmetic, digests and totals. This is an integrity check.
- `catalogue` also proves coverage of the order-ten catalogue by explicit independent extensions. The catalogue and checker are from [PR 134](https://github.com/Digital-ZEL/open-math-agents/pull/134).
- `sample` adds short intervals from each search, including a nonempty profile, a fixed profile for equal budgets and the short final interval.
- `orbits` recomputes all profile counts before and after side exchange without searching attachments.
- `full` repeats all three traversals. It checks the individual counts on all 12,172 cores in each case.

A mismatch, an unexpected terminal, a missing index or a failed program stops the replay. Investigate it before relying on the result. The Lean file is separate. The graph searches do not run inside Lean.

## Single intervals

The two numbers before the case key form a half-open interval of zero-based indices into core10.txt. The case key is 10r+k. Every program reads graph6 from the start of the catalogue, even when the interval starts later.

```bash
for prog in orbits rectangles supports; do
  g++ -O3 -std=c++17 "$prog.cpp" -o "$prog"
  "./$prog" 12160 12172 22 < core10.txt
done
```

An O line contains the index, the count N of oriented profiles, the number F fixed by the exchange, and the expected number of profiles after exchange. For unequal budgets set F = 0 and keep N. For equal budgets keep (N+F)/2. A C line contains the index, profiles after this choice, recursive attachment visits and terminal count. A terminal would first produce an R line with its index and 28 adjacency masks in order Z, A, B, x, y. Bit j denotes adjacency to label j.

In records.txt each line contains a case key and a space, then Python base85 of a zlib stream. The stream has one record per core in catalogue order. Each record is four unsigned 64-bit integers in big-endian order, N, F, common visit count and terminal count. The two attachment programs must agree on both of the last two fields. The SHA-256 in counts.json covers the ASCII graph6 string followed by these four decimal numbers, single spaces between fields and one LF ending each record.

An optional independent catalogue check uses nauty 2.8.8. Use `geng` and `labelg` instead if your distribution omits the prefix.

```bash
nauty-geng -qt 10 | nauty-labelg -q | LC_ALL=C sort > generated.g6
nauty-labelg -q < core10.txt | LC_ALL=C sort > supplied.g6
cmp generated.g6 supplied.g6
```

## Weighted degree workflow

```bash
python3 -B -c 'import json, weighted_mantel as w; print(w.weighted_mantel(**json.load(open("mantel.json"))))'
```

In the installed Math Harness run `python3 -B scripts/harness.py workflow weighted-mantel --input examples/erdos128-weighted-mantel.json`. For weights 1,1,1,2,3 the maximum weighted degree sum is 21, attained by the complete bipartite graph with parts {3,4} and {0,1,2} using zero-based labels. A requirement of 22 is excluded. Lowering it to 21 is attainable among unrestricted triangle-free graphs. Additional constraints may still prevent that example. Stop if weights can be negative, the graph may contain a triangle or the objective has a different meaning.

## Additional 122-edge checks

The replay uses the same sources with `-DEIGHT_DEFICITS` for cases 80, 71, 70, 62, 61 and 60. Compile with that flag for an individual interval at 122 edges. The raw programs also accept other pairs with sums from six to eight in this build. Only the six specified keys are covered by the saved records and theorem at 122 edges.

For the small deficient sets run `python3 -B cut_screen.py`. The keys give f, minimum weight t and b, separated by slashes. Each sorted deficit string has three counts, for labeled triangle-free inputs, those with nonnegative budget, and those passing all remaining checks. Run `python3 -B -m unittest test_cut_screen` to compare with an independent forward table and check the larger-set inequality.

The 123-edge searches total 117,090,506 profiles. The six high-weight searches at 122 edges add 4,242,244. Thus the replay expects 121,332,750 profiles over eight cases.
