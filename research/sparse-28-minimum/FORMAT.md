# Replaying the minimum-44 calculation

All labels and bit indices start at zero. The programs read the files next to them. No solver library, downloaded data or network connection is needed for the main replay.

## Commands

Use Python 3.10 or later. For compiled runs set CXX to a C++17 compiler supporting the GCC bit intrinsics. The default is g++. Set JOBS to a positive integer to control concurrent weighted searches. The default is two. The optional nauty cross-check uses GENG, defaulting to nauty-geng.

| Command | What it checks |
|---|---|
| `python3 -B -m unittest discover` | A second partition construction, small exhaustive checks of support-fill, damaged records and cutoff behavior |
| `python3 -B replay.py` | Integer cuts, light graphs, medium extensions, saved word counts, example and all 412 saved graphs with witnesses |
| `python3 -B replay.py large` | Also regenerates the subcubic catalogues, assigns supports on cycles and paths, and recomputes the matching case in two ways |
| `python3 -B replay.py large --nauty` | Also compares both generated catalogues to independent streams from nauty 2.8.8 |
| `JOBS=4 python3 -B replay.py full` | Also runs all 58 weighted cases twice and compares every recorded counter by case and traversal |

Use `python3 -B certify.py > Checked.lean` and `lean Checked.lean` for the full Lean run. For smaller batches use --start and --stop with a half-open index interval in 0 through 412. Four consecutive batches of 103 cover the supplied records. Each includes Minimum.lean. The generated file can also go to `lean --stdin`. The checks use Lean 4.33.1.

## How counts.json is organized

The cuts field lists (deficient order, deficient edges, full edges) for each value of t. The isolated field counts the stages of isolated.py. Its medium masks are multisets, with no permutations of the medium rows counted separately.

The weighted and reversed fields are keyed by three strings of digits separated by two hyphens. Each string lists the point deficits in one of P, Q and W respectively. An empty final string is significant. Compile weighted.cpp with -DAUDIT for the reversed run. Each process takes one key. It prints C, the key and the integers recorded here. An R line would be a maximal graph and fails the replay.

| Zero-based position | Meaning |
|---:|---|
| 0–1 | Numbers of normalized groups on the two sides |
| 2 | Group pairs after the combined excess check |
| 3 | Pairs with point capacities available for outside rows |
| 4 | Pairs passing marked degrees and edge weight checks |
| 5–6 | Pairs passing the outside and crossing bounds, then the internal point charges |
| 7 | Pairs with at least one candidate and every outstanding group demand reachable |
| 8 | Pairs also passing the total reach bound |
| 9 | Visits after the last outside row is placed |
| 10–11 | Lists passing the internal edge floor, then the remaining partner counts |
| 12–13 | Filled graphs and maximal graphs |
| 14 | Number h of outside full vertices |
| 15 onward | Visits at depths zero through h, with the final count equal to position 9 |

An internal degree at a point refers to D. In weighted.cpp, remP stores the unfilled degrees there and demand the unfilled full degrees in H. The recursion always selects a next row from a mandatory pool and retains the chosen value for possible repetition. The two builds share mathematical tests and completion code. They change the group normalization and the initial order of masks.

## Larger deficient sets

The large field includes the generator counters (order, attempts, classes before the minimum degree filter, emitted classes) and SHA-256 of the concatenated graph6 stream with LF endings. The C++ generator needs only its generate argument. Its compare mode expects the order-16 stream followed by the order-17 stream from the following commands.

```bash
nauty-geng -t -d2 -D3 16 22
nauty-geng -t -d2 -D3 17 25
```

The cycle_search keys 0, 1, 2, 3 represent the cycle decompositions in the proof, in order 12, 8+4, 6+6 and 4+4+4. Key 17 represents the paths with the separate edge. After the key each C line records the graph count, availability of independent sets of the required sizes, coverage of the points by the pool, the optional disjoint pair test at order 16, complete assignments before the last saturation test, maximal assignments and calls by depth.

A cycles.cpp R line gives the catalogue index, case key, bit mask of double points and all supports in H order. A matching.cpp V line gives the ten supports in consecutive matched pairs and the forced double points. The matching_search rows record depth, complete row attempts, passes of the order and overlap tests, passes of the point availability tests and survivors after all tests at that depth. The completion counters count matrices, compatible deficit placements, recursive calls, degree completions and maximal graphs. independent_counts gives the histogram of maximal completion counts from support-fill.

In terminal.json each entry consists of the adjacency masks inside D, the support masks of H and a sorted selection of fourteen labels. Deficient labels come first, then the full vertices in support order. Distinct full vertices are adjacent exactly for disjoint masks. The Python checker tests symmetry, degrees, maximality, no triangles, total edges, minimum residual and the half. Lean verifies the supplied graphs and halves in these same labels. Python generates the correspondence between records and Lean declarations.

## Reusing the solver

The Math Harness workflow support-fill accepts a positive degree, a nonempty list of positive deficits and a nonempty list of full supports. The total order is the sum of the list lengths, at most 64. Both induced subgraphs are unknown. Each support lists the distinct deficient neighbors of one full vertex.

The solver keeps required and possible edges. Degree saturation blocks optional pairs, degree necessity forces them, a common neighbor forbids an edge, and the absence of a possible common neighbor forces an edge. A nonedge with a unique possible witness forces both links to that witness. At a fixed point choose a vertex with the fewest possible remaining neighborhoods and branch over all of them. Each labeled completion has a unique choice at that step.

Use count_all to request the exact number of labeled completions, and max_nodes to bound recursion. Status completed means a checked graph is available. A null count gives no exact total, even when a witness was already found. Excluded certifies this particular cut is impossible. Inconclusive means the node limit was reached before finding a witness or excluding the input. No sparse-half conclusion follows just from completion.

The supplied fill.json has two labeled completions. In an installed Math Harness run

```bash
python3 -B scripts/harness.py workflow support-fill --input examples/erdos128-fill.json
```

In the stand-alone directory use

```bash
python3 -B -c 'import json, support_fill as f; print(f.support_fill(**json.load(open("fill.json"))))'
```
