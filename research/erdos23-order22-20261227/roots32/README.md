# Erdős #23 at order 22 · 32 selected branches

The 8 new roots below extend [roots24](../roots24/). BirchRoots.sound proves that any maximal completion of a listed prefix in the specified band has a checked cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 1057600802161739 | 26 | 3,297 | 321 | 2,286 | 690 |
| 10442613376091211 | 35 | 842 | 11 | 84 | 747 |
| 5360670564877387 | 38 | 1,555 | 1 | 805 | 749 |
| 23944342293906507 | 35 | 1,287 | 8 | 476 | 803 |
| 5225708741919819 | 30 | 1,825 | 1 | 1,018 | 806 |
| 13804923087422539 | 38 | 1,213 | 0 | 399 | 814 |
| 14937416876360779 | 36 | 1,187 | 1 | 352 | 834 |
| 23944342326936651 | 38 | 1,371 | 11 | 473 | 887 |

## Proof and scope

For each terminal the generated proof identifies an exact index inside a previously kernel-checked Batch or Group module. ExactSlot.entry requires that the stored mask equals the requested graph. RowMask.step checks each eligible final neighborhood, including every potential neighbor and all 66 earlier bits. Each option must reach a listed mask, admit a strictly improving permutation or fail the edge range. The [roots24](../roots24/) proof connects the bit comparisons to the full edge sets. No unchecked table position, permutation hint or generator output suffices.

BirchCount.verified establishes 792 distinct parent masks and 15,386 distinct terminal masks across 32 roots. MergeKeys.merge reuses the earlier group checks. A terminal's low 66 bits identify its parent, whose low 55 bits identify its root. Disjoint roots separate batches. The new groups also have to prove uniqueness within each batch.

RangeTree.Peak requires a triangle-free graph of maximum degree at most seven with 18 to 27 edges and a lexicographically maximal lower triangle under permutations. BirchCut.bound gives a cut of cost at most 17 on any such covered completion with eight independent subsets, allowing repetitions. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage does not assert existence of a maximal completion for every listed mask.

Birch22.remaining allows the listed roots and the earlier empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** 32 selected roots remain outside this proof. Comparing the external lists leaves 84,375 order-13 and 94,187 order-14 prefixes. This comparison does not establish equality between the external enumeration and the Lean enumeration with arbitrary hints.

## Reproduction

Build roots24 and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings. Include the compiled modules on LEAN_PATH, including the Batch modules in ancestors and Group modules in parents. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the Lean inputs pinned by generated.txt and replays them.

- prepare.py rebuilds moves.json and selected.out. census.out lists each root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently checks 1,146,880 neighborhoods. Among 13,157 eligible extensions, 6,197 have improving relabelings and 354 fail the edge range. The remainder give 276 parents and 6,330 terminals. Rows of brute.out record root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 65,663 weighted entries across 1,727,252 independent attachments. The least integer margin is 1. Rows of audit.out give mask, cut count, attachment count, minimum margin and a minimizing attachment.
- erdos23_census.py checks external mask membership and produces remaining.json. The reviewed Math Harness receipts cover named modules relative to installed imports. The arithmetic receipt checks the supplied identities.
