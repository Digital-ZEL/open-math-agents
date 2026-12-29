# Erdős #23 at order 22 · 24 selected branches

The 8 new roots below extend [sixteenlive](../sixteenlive/). AtlasRoots.sound proves that any maximal completion of a listed prefix in the specified band has a checked cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 4796634555155531 | 29 | 776 | 0 | 232 | 544 |
| 1708101544641611 | 29 | 713 | 0 | 143 | 570 |
| 874663123551307 | 34 | 1,294 | 5 | 718 | 571 |
| 27727633023173707 | 24 | 1,275 | 63 | 634 | 578 |
| 7618793643902027 | 30 | 1,668 | 0 | 1,081 | 587 |
| 9873066318824523 | 27 | 944 | 7 | 347 | 590 |
| 9309021131965515 | 32 | 1,229 | 19 | 584 | 626 |
| 9870867295568971 | 30 | 1,243 | 10 | 606 | 627 |

## Proof and scope

The parent proofs here check the packed rows in groups of eight using BandStep. This package also supplies ExactSlot.entry and RowMask.step for subsequent batches. ExactSlot requires the stored key at the requested index to match exactly. RowMask compares the low 66 bits with the parent and tests each potential neighbor in the final row. It compares permuted rows directly from graph bits. The proof links those comparisons to the original edge-set order. SlotControls tests wrong parent and row bits, a missing or substituted key and an out-of-range index.

AtlasCount.verified establishes 516 distinct parent masks and 9,056 distinct terminal masks across 24 roots. MergeKeys.merge reuses the earlier group checks. A terminal's low 66 bits identify its parent, whose low 55 bits identify its root. Disjoint roots separate batches. The new groups also have to prove uniqueness within each batch.

RangeTree.Peak requires a triangle-free graph of maximum degree at most seven with 18 to 27 edges and a lexicographically maximal lower triangle under permutations. AtlasCut.bound gives a cut of cost at most 17 on any such covered completion with eight independent subsets, allowing repetitions. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage does not assert existence of a maximal completion for every listed mask.

Atlas22.remaining allows the listed roots and the earlier empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** 40 selected roots remain outside this proof. Comparing the external lists leaves 84,383 order-13 and 94,187 order-14 prefixes. This comparison does not establish equality between the external enumeration and the Lean enumeration with arbitrary hints.

## Reproduction

Build sixteenlive and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings. Include the compiled modules on LEAN_PATH, including the Batch modules in ancestors and Group modules in parents. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the Lean inputs pinned by generated.txt and replays them.

- prepare.py rebuilds moves.json and selected.out. census.out lists each root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently checks 978,944 neighborhoods. Among 9,568 eligible extensions, 4,536 have improving relabelings and 104 fail the edge range. The remainder give 235 parents and 4,693 terminals. Rows of brute.out record root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 44,222 weighted entries across 1,267,346 independent attachments. The least integer margin is 1. Rows of audit.out give mask, cut count, attachment count, minimum margin and a minimizing attachment.
- erdos23_census.py checks external mask membership and produces remaining.json. The reviewed Math Harness receipts cover named modules relative to installed imports. The arithmetic receipt checks the supplied identities.
