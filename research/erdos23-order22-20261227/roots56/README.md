# Erdős #23 at order 22 · 56 selected branches

The 8 new roots below extend [roots48](../roots48/). EmberRoots.sound proves that any maximal completion of a listed prefix in the specified band has a checked cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 23943249257759819 | 45 | 1,748 | 1 | 486 | 1,261 |
| 10292805922915403 | 43 | 2,300 | 0 | 1,006 | 1,294 |
| 23382493999072331 | 51 | 2,121 | 0 | 681 | 1,440 |
| 14919827877987403 | 52 | 2,111 | 0 | 663 | 1,448 |
| 9169105039328331 | 51 | 2,801 | 1 | 1,273 | 1,527 |
| 18859241691448395 | 41 | 2,720 | 1 | 1,141 | 1,578 |
| 23925519632761931 | 52 | 2,285 | 0 | 582 | 1,703 |
| 19985139450807371 | 52 | 3,550 | 60 | 1,524 | 1,966 |

## Proof and scope

For each terminal the generated proof identifies an exact index inside a previously kernel-checked Batch or Group module. ExactSlot.entry requires that the stored mask equals the requested graph. RowMask.step checks each eligible final neighborhood, including every potential neighbor and all 66 earlier bits. Each option must reach a listed mask, admit a strictly improving permutation or fail the edge range. The [roots24](../roots24/) proof connects the bit comparisons to the full edge sets. No unchecked table position, permutation hint or generator output suffices.

EmberCount.verified establishes 1,817 distinct parent masks and 44,032 distinct terminal masks across 56 roots. MergeKeys.merge reuses the earlier group checks. A terminal's low 66 bits identify its parent, whose low 55 bits identify its root. Disjoint roots separate batches. The new groups also have to prove uniqueness within each batch.

RangeTree.Peak requires a triangle-free graph of maximum degree at most seven with 18 to 27 edges and a lexicographically maximal lower triangle under permutations. EmberCut.bound gives a cut of cost at most 17 on any such covered completion with eight independent subsets, allowing repetitions. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage does not assert existence of a maximal completion for every listed mask.

Ember22.remaining allows the listed roots and the earlier empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** 8 selected roots remain outside this proof. Comparing the external lists leaves 84,351 order-13 and 94,187 order-14 prefixes. This comparison does not establish equality between the external enumeration and the Lean enumeration with arbitrary hints.

## Reproduction

Build roots48 and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings. Include the compiled modules on LEAN_PATH, including the Batch modules in ancestors and Group modules in parents. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the Lean inputs pinned by generated.txt and replays them.

- prepare.py rebuilds moves.json and selected.out. census.out lists each root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently checks 1,601,536 neighborhoods. Among 20,187 eligible extensions, 7,520 have improving relabelings and 63 fail the edge range. The remainder give 387 parents and 12,217 terminals. Rows of brute.out record root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 128,886 weighted entries across 3,480,854 independent attachments. The least integer margin is 1. Rows of audit.out give mask, cut count, attachment count, minimum margin and a minimizing attachment.
- erdos23_census.py checks external mask membership and produces remaining.json. The reviewed Math Harness receipts cover named modules relative to installed imports. The arithmetic receipt checks the supplied identities.
