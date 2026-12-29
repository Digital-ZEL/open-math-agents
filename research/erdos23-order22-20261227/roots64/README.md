# Erdős #23 at order 22 · 64 selected branches

The 8 new roots below extend [roots56](../roots56/). FjordRoots.sound proves that any maximal completion of a listed prefix in the specified band has a checked cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 23380294975816779 | 63 | 3,199 | 0 | 1,199 | 2,000 |
| 1338521755354187 | 47 | 3,427 | 9 | 1,405 | 2,013 |
| 1479259243709515 | 49 | 3,994 | 9 | 1,710 | 2,275 |
| 1971840452953163 | 59 | 3,490 | 6 | 1,015 | 2,469 |
| 1285606668174411 | 67 | 4,092 | 1 | 1,299 | 2,792 |
| 19985139484361803 | 70 | 3,738 | 41 | 682 | 3,015 |
| 1760734220420171 | 72 | 5,289 | 6 | 1,573 | 3,710 |
| 354465324500043 | 74 | 5,489 | 6 | 1,717 | 3,766 |

## Proof and scope

For each terminal the generated proof identifies an exact index inside a previously kernel-checked Batch or Group module. ExactSlot.entry requires that the stored mask equals the requested graph. RowMask.step checks each eligible final neighborhood, including every potential neighbor and all 66 earlier bits. Each option must reach a listed mask, admit a strictly improving permutation or fail the edge range. The [roots24](../roots24/) proof connects the bit comparisons to the full edge sets. No unchecked table position, permutation hint or generator output suffices.

FjordCount.verified establishes 2,318 distinct parent masks and 66,072 distinct terminal masks across 64 roots. MergeKeys.merge reuses the earlier group checks. A terminal's low 66 bits identify its parent, whose low 55 bits identify its root. Disjoint roots separate batches. The new groups also have to prove uniqueness within each batch.

RangeTree.Peak requires a triangle-free graph of maximum degree at most seven with 18 to 27 edges and a lexicographically maximal lower triangle under permutations. FjordCut.bound gives a cut of cost at most 17 on any such covered completion with eight independent subsets, allowing repetitions. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage does not assert existence of a maximal completion for every listed mask.

Fjord22.remaining allows the listed roots and the earlier empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** All 64 roots in the external selection now have coverage proofs. The selection is only one part of the order-13 census. Comparing the external lists leaves 84,343 order-13 and 94,187 order-14 prefixes. This comparison does not establish equality between the external enumeration and the Lean enumeration with arbitrary hints.

## Reproduction

Build roots56 and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings. Include the compiled modules on LEAN_PATH, including the Batch modules in ancestors and Group modules in parents. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the Lean inputs pinned by generated.txt and replays them.

- prepare.py rebuilds moves.json and selected.out. census.out lists each root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently checks 2,068,480 neighborhoods. Among 33,554 eligible extensions, 10,935 have improving relabelings and 78 fail the edge range. The remainder give 501 parents and 22,040 terminals. Rows of brute.out record root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 177,795 weighted entries across 6,490,186 independent attachments. The least integer margin is 1. Rows of audit.out give mask, cut count, attachment count, minimum margin and a minimizing attachment.
- erdos23_census.py checks external mask membership and produces remaining.json. The reviewed Math Harness receipts cover named modules relative to installed imports. The arithmetic receipt checks the supplied identities.
