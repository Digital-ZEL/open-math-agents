# Order 22 · Two final extensions under 64 selected prefixes

This release follows the 64 distinct depth-eleven prefixes of the 87 graphs in [eleven](../eleven/). The [parents](../parents/) release examined only 79 of their depth-twelve children. Here we follow every surviving depth-twelve child in the computation.

| Depth | Selected graphs | Previously checked terminals | New terminals |
|---|---:|---:|---:|
| 11 | 64 | | |
| 12 | 2,318 | | |
| 13 | 66,072 | 3,045 | 63,027 |

**Cut bound.** For any of the listed 13-vertex graphs, take eight independent subsets, allowing repetitions. There is a cut with the following total at most 17. Count each monochromatic edge once. For each independent set, add the smaller of the number of its vertices inside the cut and one plus the number outside. Cut64.bound allows any relabeling of the graph. It uses the same graph-cost conventions as GraphLift13.

**Scope.** Mass64.verified establishes the length, distinct masks and validity of the table. The census determining which masks belong to the selected branches was run separately. The general reduction Finish64.remaining still requires a successful two-step check below every enumerated depth-eleven prefix for order 13 and a three-step walk for order 14. These selected checks are not an unconditional proof of Erdős #23.

## Proof structure

Eligible.extend restricts a new vertex to an independent subset of the earlier vertices whose columns are still open and whose visible degrees are below the cap. The size of that subset cannot exceed the same cap. Every canonical path survives. Paired64.reach therefore needs to check only the restricted extensions at the last two steps. A validated terminal can be accepted before testing its labeling.

Compact64 decodes each new row from a natural number. The low 78 bits are the lower triangle with bit i(i−1)/2+j for i > j. The next 169 bits encode the entire matrix in row order. Two eight-bit fields give the cut and maximal-set counts. Cut entries use 13 bits for the mask and 32 bits for the weight. Maximal sets each use 13 bits. All fields are read least significant first. The generator checks the field bounds. Each of 329 generated batch proofs uses kernel reduction to check the graph equality and Quick13.good.

Bounds64 separates consecutive blocks by numeric intervals and separates the older records by their low 66 bits. The 28 range proofs check increasing order and the parent predicate. Mass64 combines the results. Index64 only trusts an index position after checking the complete adjacency matrix against a verified entry. Controls64 checks the serialized table against the compiled one and changes an upper entry of every matrix while retaining its lower-triangle key. The altered matrices must fail.

## Executable evidence

Native Lean and C++ agree on all terminal masks. The Python audit visits 18,733,395 independent attachments and uses 616,695 weighted cut entries across the 66,072 graphs. The least integer margin is one on 3,105 graphs. Each of the 64 prefixes has at least one such example. The individual margins use the unnormalized integer definition from parents. The counts receipt only checks sums of subtotals and partition identities.

Run64 uses the exact terminal lists and verifies two-step coverage with improving permutations supplied as hints. It also checks the projected parents, recovers each target and checks a live terminal for each root. Use64 executes the two-step test with the serialized certificate data and an empty fallback cut proposal. An external witness generator or a permutation hint never supplies a proof by itself.

The columns of summary.out are the root mask, intermediate count, terminal count, previously checked terminal count, cut entry count, independent attachment count and number of graphs with minimum margin one. The first three columns constitute runs.out. The smallest group has 21 terminals and the largest has 3,766.

## Reproduce

Use Lean 4.33.1, Python 3.10+ with assertions, GNU coreutils, Bash and g++ supporting C++17. Keep sibling directories from this branch. Run scripts from this directory. On a large-memory host the batch proofs can run concurrently. Reduce JOBS and WALKS if memory is limited.

1. Complete the standalone replays in aligned and parents. Run bash census.sh to check the sibling inputs, build the native programs from eleven, regenerate the extensions and compare the exact margins and per-prefix summary. The archived extra.out contains integer proposals from base13/full.cpp on the new terminals. Run bash independent.sh after census.sh to regenerate and audit proposals from the same graph6 inputs. Floating point choices may vary. The released proofs use the saved integers. The optional select64.py takes eleven/locations.out, aligned/children.out and the earlier full kept12-13.actual as arguments to reproduce the starting lists.
2. Run bash replay.sh for the standalone proof chain. prepare.sh regenerates all Batch and Range source files and verifies them against generated.txt. Only deterministic source generators, their data and the hashes are shipped for these repeated modules. This step checks each module with leanchecker. The reviewed replay receipts for individual named results are relative to their imported modules.
3. For the remaining bridge use the historical project with Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Build through Dispatch79, including Base9, GraphLift13 and OpenEnd. Put the dependencies on LEAN_PATH. After steps 1 and 2 run bash bridge.sh. It checks the project proofs, the same-key negative tests, the two-step target lists and the certificate-based walks.
4. Optional Math Harness probes require the installed weighted-cut workflow. Set H to the harness root and run python3 probes.py after census.sh. Compare probes.actual with probes.json. Each minimum-margin certificate must pass, and the single replacement cut with mask one and weight one must fail.
