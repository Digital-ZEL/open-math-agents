# Replaying the independent weight-two exclusion

Use Python 3.10 or newer, a GCC-compatible C++17 compiler and Lean 4.33.1. Run from the extracted directory. On macOS use `shasum -a 256 -c SHA256SUMS` for the manifest.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py --samples
python3 -B replay.py
lean Independent.lean
```

The default replay compiles the three programs in a temporary directory, independently traverses the possible incidence matrices by rows and columns, compares the exact assignment sets and checks each witness in Python. It reconstructs the catalogue from degree lists and needs no network or external graph library. It ends with 262538 assignments. The nine samples are a small format check only.

To reproduce just the row with 21 light edges, use `python3 -B replay.py --case 21`. The other keys are 22, 23, 28 and 30. Set CXX to an alternative compiler path. Counts and digests use LF line endings.

## Optional graph library cross-check

Use `python3 -B replay.py --nauty` for a second catalogue generation with nauty 2.8.8. Set GENG and LABELG to the executable paths if the commands are named differently. This streams over a billion graphs and takes substantially longer. Keep the generator connected to the filter.

The original cross-check combined orders 14 with 22 and 23 edges in one call. The replay separates those two runs. Before the degree-sum and independent-set filters, the counts were 3,191,387 for (13,21), 113,204,943 for (14,22–23), 24,370,528 for (14,28) and 1,218,136,403 for (15,30). Both catalogues must give the same sorted canonical strings using the same version of labelg.

## Record format

All programs read or write one graph or assignment per line. For example, to inspect a single case directly, run

```bash
c++ -O3 -std=c++17 catalogue.cpp -o catalogue
c++ -O3 -std=c++17 rows.cpp -o rows
c++ -O3 -std=c++17 columns.cpp -o columns
./catalogue 13 21 > light.g6
./rows < light.g6 > rows.txt
./columns < light.g6 > columns.txt
```

The catalogue writes graph6 in its construction order. Each row-search line gives the graph6 code, the index of the empty support (−1 if absent) and the sorted integer masks of the columns. Bit i refers to light vertex i, starting at zero. Identical masks may repeat. Each column-search line has one additional integer, the seed mask on the light vertices followed by the column owners in the printed order. Each sample line starts with the light edge count followed by a column-search line.

In counts.json, catalogue gives the order, edge count, degree lists, lists passing the capacity checks, recursive calls, complete labeled leaves after symmetry choices, leaves with the required independent set and retained isomorphism classes. The columns values are the number of cores, recursive calls, two-point extensions and three-point extensions. The rows values are the core count, recursive calls and assignments. The SHA-256 digests cover the complete core and witness streams. Assignment equality is checked separately from the digests.

Stop on a missing witness, repeated or unmatched assignment, failed seed, different canonical catalogue or changed count or digest. Investigate before relying on the exclusion.

## Reusable extension calculation

```bash
python3 -B -c 'import json, bipartite_extension as b; print(b.bipartite_extension(**json.load(open("extension.json"))))'
```

In Math Harness run `python3 -B scripts/harness.py workflow bipartite-extension --input examples/erdos128-extension-pool.json`. The parts must be disjoint independent sets outside the seed. Enter their two positive sizes, the number to take, edges inside the seed, total contacts from it into the pool and budget. Stop if a part contains an edge. The example gives expected upper bound 78/5 and integral bound 15. Changing the contacts from 14 to 15 gives inconclusive.

For arbitrary part sizes, the workflow randomizes between the smallest and largest feasible counts from the first part, with mean proportional to its size. Within each part choose uniformly, so all vertices have the same inclusion probability. The product of the two selected counts bounds internal edges. With optional fees, enter two lists of individual contact counts. The workflow minimizes the sum of the cheapest fees plus that product over all splits and returns within-part labels. This is exact for a complete bipartite pool. Otherwise it is an upper bound.
