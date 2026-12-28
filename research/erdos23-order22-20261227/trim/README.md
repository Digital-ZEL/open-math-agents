# Termination after two empty rows

In a lexicographically maximal labeling, read the lower triangle in row order. Suppose rows r and r+1 are both empty. Every edge must then have both endpoints strictly before r.

If a later vertex had an earlier neighbor below r, swapping the later vertex into row r would improve that empty row while preserving all earlier rows. Otherwise any later edge has both endpoints at least r. Move the endpoints into rows r and r+1. Row r still has to be empty by maximality, so row r+1 would improve. Blank.terminate proves this statement. No degree hypothesis is needed for that lemma.

Trim.live rejects such a prefix only when the degree sum is still below the lower threshold. Once the lower threshold is met, adding isolated vertices can be valid. Trim.complete proves that a representative of every admissible graph survives this rule together with the degree check in [star](../star/).

## Observed prefix counts

| Depth | Degree check, order 13 | Both checks, order 13 | Degree check, order 14 | Both checks, order 14 |
|---|---:|---:|---:|---:|
| 6 | 23 | 22 | 23 | 22 |
| 7 | 85 | 80 | 85 | 80 |
| 8 | 375 | 352 | 374 | 351 |

These are counts of canonical prefixes in executable trials. They do not count solvable subtrees. For these depths audit_trim.py compares the full output multisets against an independent nauty census filtered by maximum degree at least three, the relevant degree cap, and at most one isolated vertex. It checks that each result is a strict subset of the previous screen and rejects a duplicate substituted for a missing class.

Dead.lean tests the depth-seven prefix with edges from vertex zero to vertices one, two and three only. It uses the earlier Star.screen and targeted permutation suggestions, with a terminal predicate that always rejects. Both subtree walks return true because no terminal leaves survive. Adding edge (7,6) passes without the permutation hint and fails with the hint. The general termination theorem explains why the new screen can discard this prefix immediately.

## Reproduction and scope

Build the sibling star package and its dependencies first. Run bash replay.sh here using Lean 4.33.1, the same pinned Mathlib, Python 3.10 or later with assertions and nauty 2.8.8. Keep the sibling paths intact. The audit uses the saved star.out and eight.out and requires nauty-geng and nauty-labelg, optionally set through GENG and LABELG.

TrimEnd.remaining uses the same historical order-22 imports as StarEnd.remaining. It is separate from the portable replay. With TwoBooleans and TrimSplit available on LEAN_PATH, build TrimEnd.lean and replay it with leanchecker. It requires every retained depth-seven prefix to admit a successful walk with a witness supplier. Six more vertex additions are needed on the order-13 side and seven on the order-14 side. The evidence here does not prove either family of walks.

Threshold.lean checks the boundary using a complete bipartite graph with parts of sizes three and six followed by two isolated vertices. Its degree sum is 36. Trim.live accepts at 36 and rejects at 38.
