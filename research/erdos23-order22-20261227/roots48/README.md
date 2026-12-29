# Erdős #23 at order 22 · 48 selected branches

The 8 new roots below extend [roots40](../roots40/). DeltaRoots.sound proves that any maximal completion of a listed prefix in the specified band has a checked cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 5932416644875339 | 39 | 1,248 | 3 | 228 | 1,017 |
| 300718072202315 | 40 | 1,251 | 11 | 199 | 1,041 |
| 14919824690316363 | 40 | 1,649 | 2 | 588 | 1,059 |
| 4797720611456075 | 44 | 1,939 | 2 | 852 | 1,085 |
| 302917094409291 | 41 | 1,766 | 21 | 629 | 1,116 |
| 872464100295755 | 48 | 2,240 | 0 | 1,108 | 1,132 |
| 28992061681108043 | 47 | 2,277 | 154 | 958 | 1,165 |
| 21675088822699083 | 39 | 2,069 | 30 | 838 | 1,201 |

## Proof and scope

For each terminal the generated proof identifies an exact index inside a previously kernel-checked Batch or Group module. ExactSlot.entry requires that the stored mask equals the requested graph. RowMask.step checks each eligible final neighborhood, including every potential neighbor and all 66 earlier bits. Each option must reach a listed mask, admit a strictly improving permutation or fail the edge range. The [roots24](../roots24/) proof connects the bit comparisons to the full edge sets. No unchecked table position, permutation hint or generator output suffices.

DeltaCount.verified establishes 1,430 distinct parent masks and 31,815 distinct terminal masks across 48 roots. MergeKeys.merge reuses the earlier group checks. A terminal's low 66 bits identify its parent, whose low 55 bits identify its root. Disjoint roots separate batches. The new groups also have to prove uniqueness within each batch.

RangeTree.Peak requires a triangle-free graph of maximum degree at most seven with 18 to 27 edges and a lexicographically maximal lower triangle under permutations. DeltaCut.bound gives a cut of cost at most 17 on any such covered completion with eight independent subsets, allowing repetitions. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage does not assert existence of a maximal completion for every listed mask.

Delta22.remaining allows the listed roots and the earlier empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** 16 selected roots remain outside this proof. Comparing the external lists leaves 84,359 order-13 and 94,187 order-14 prefixes. This comparison does not establish equality between the external enumeration and the Lean enumeration with arbitrary hints.

## Reproduction

Build roots40 and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings. Include the compiled modules on LEAN_PATH, including the Batch modules in ancestors and Group modules in parents. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the Lean inputs pinned by generated.txt and replays them.

- prepare.py rebuilds moves.json and selected.out. census.out lists each root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently checks 1,400,832 neighborhoods. Among 14,919 eligible extensions, 5,542 have improving relabelings and 223 fail the edge range. The remainder give 338 parents and 8,816 terminals. Rows of brute.out record root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 80,584 weighted entries across 2,415,709 independent attachments. The least integer margin is 1. Rows of audit.out give mask, cut count, attachment count, minimum margin and a minimizing attachment.
- erdos23_census.py checks external mask membership and produces remaining.json. The reviewed Math Harness receipts cover named modules relative to installed imports. The arithmetic receipt checks the supplied identities.
