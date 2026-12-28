# Order 22 · Independent neighborhoods and the order-13 census

The order-13 tree recovers all 18,838,128 triangle-free classes with maximum degree at most seven and 18 through 27 edges. After nauty canonical labeling and sorting, the graph6 bytes match both a fresh generation and the ten historical input shards. This is a computational check. The Lean reduction still requires two families of successful walks.

## Bound

Let v be the visible degree sum, t the number of unseen vertices, d an upper bound on degree and L the required minimum degree sum (36 here). A visible vertex is available if its column is still open under the ordering rule in [ten](../ten/) and its visible degree is below d. Let α be the independence number on the available vertices.

Each unseen vertex has an independent set of visible neighbors, all available. Thus at most tα edges cross the partition. Bounding the degrees on the unseen side by d gives the first inequality. Counting crossing edges twice and using Mantel on the unseen vertices gives the second.

    L ≤ v + tα + td
    2L ≤ 2v + 4tα + t²

OpenSetBound.capacity proves both bounds. OpenScreen applies them from depth eleven. OpenSetBound.complete proves representative coverage and OpenSetBound.split reduces the walks to a chosen depth. OpenEnd.remaining uses depth eleven, leaving two vertex additions for order 13 and three for order 14, including the terminal witness checks. It does not identify the computed lists with the theorem's enumeration for a supplied hint function.

| Target | Prior depth 11 | Retained at 11 | Prior depth 12 | Retained at 12 | Retained parents at 11 without retained children |
|---|---:|---:|---:|---:|---:|
| 13 | 88,610 | 87,142 | 1,143,161 | 1,108,346 | 2,735 |
| 14 | 95,038 | 94,641 | 1,169,418 | 1,164,767 | 454 |

At depth twelve the retained count requires both parent and child to pass. Each mask uses bit i(i−1)/2+j for edge i > j. Prefixes need not have completions.

## Reproduction

Use Linux with GNU coreutils, Python 3.10+ with assertions, g++ with 128-bit integers, nauty 2.8.8, Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474 on LEAN_PATH. Build the sibling packages through ten following their instructions. Keep base13 for the historical witness comparison. Run in this folder with several GB of free disk and enough memory for six concurrent Lean workers.

1. Run bash replay.sh. The portable proofs replay with leanchecker. Native Lean compares every depth-eleven mask to ten. The original Finset walk with a constantly false terminal succeeds for 159 and 129 empty parents and fails on one live control per order. Improving permutations use pairs of characters with index i encoded as character code 48+i. The Mathlib filter and Python subset search compare every decision. The kept11 files hold the retained masks.
2. Run bash depth12.sh. Native Lean and C++ independently grow and compare every child mask with multiplicity. A duplicate substitution must fail equality. Python checks the native bound by looking for an independent subset of the required size. The raw and screened output files give order, total, represented parents or retained children respectively, missing parents and SHA-256 of the sorted decimal masks with LF endings.
3. Run bash terminal.sh. For each retained order-13 parent at depth twelve, Terminal.cpp tries every eligible independent final neighborhood and rejects labelings improved by a permutation. Compare the full sorted canonical output to nauty-geng, retaining multiplicities. Both use nauty-labelg for normalization. The expected digest applies to this nauty version and C locale. The historical raw input hashes are in [all-bases](../all-bases/previous13.json). The historical shards are unnecessary for the fresh comparison. If available, run bash archive.sh PATH_TO_PARTS to verify their digests and compare them to the terminal output.
4. The last step also runs locate.py on the original Bare87 rows. Each line of locations.out gives the zero-based row, its depth-eleven, depth-twelve and full masks, then the original vertex for each new position. The 87 distinct terminals come from 64 depth-eleven and 79 depth-twelve prefixes. The script checks every adjacency, rejects a flipped edge, and regenerates the matching terminals from the selected parents. This correspondence is external to Lean.

For the historical bridge also put the original order-22 TwoBooleans dependencies on LEAN_PATH and compile OpenEnd.lean with OpenSplit available. Replay with leanchecker -v OpenEnd. The four review receipts are relative to their imports. The separate counts receipt checks only the stated arithmetic. The native enumerators, graph conversions, nauty output and historical correspondence remain external checks. No resolution of Erdős #23 is claimed.
