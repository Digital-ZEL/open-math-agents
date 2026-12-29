# Erdős #23 at order 22 · Sixteen selected branches

The four new roots below extend [twelvelive](../twelvelive/). SixteenRoots.sound proves that any maximal completion of a listed prefix in the specified band has a verified cut row. The terminal certificates already appeared in [ancestors](../ancestors/).

| New root mask | Parents | Eligible final rows | Outside edge range | Final improvements | Terminals |
|---|---:|---:|---:|---:|---:|
| 4814213319427147 | 22 | 835 | 9 | 418 | 408 |
| 293064992556107 | 26 | 871 | 0 | 380 | 491 |
| 14939615899616331 | 28 | 825 | 16 | 291 | 518 |
| 5930226211554379 | 24 | 780 | 3 | 235 | 542 |

## Combining checked groups

SixteenCount.verified establishes 281 distinct parent masks and 4,363 distinct terminal masks. It reuses KeyCount.verified for the earlier tables. FreshGroups checks the 100 new groups against the masks projected from the actual certificate rows.

MergeKeys.merge uses the low 55 bits of each parent to identify its root. When two batches have disjoint root lists, they cannot share a parent. A terminal's low 66 bits identify its parent, so the previous KeyGroups.distinct theorem separates the terminal lists as well. Different parents can have the same root inside a batch. Each batch must still prove parent uniqueness and check each group. MergeControls covers both a shared root and a wrong projection.

## Scope

RangeTree.Peak here requires a triangle-free graph with maximum degree at most seven, 18 through 27 edges, and a lexicographically maximal lower triangle over vertex permutations. At each step BandStep requires exact equality with a listed child, an improving permutation or a failed degree-sum bound. SixteenCut.bound yields a cut of cost at most 17 for any covered completion with eight independent subsets, allowing repetitions. Cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. No existence of maximal completions for individual masks is assumed.

Sixteen22.remaining allows the sixteen roots and the previous empty lists to be skipped. **Both general walks and the unrestricted problem remain open.** There are 48 other selected roots. Comparing with the external lists leaves 84,391 order-13 and 94,187 order-14 prefixes. This comparison does not identify the executable census with the Lean enumeration under arbitrary hints.

## Reproduction

Build twelvelive and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Keep the prior releases as siblings and include compiled modules on LEAN_PATH. Run `bash replay.sh` with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two.

- prepare.py reconstructs moves.json and selected.out. census.py regenerates the proposed swaps. census.out lists the root and two sets of counts for candidates, improvements, retained choices and range rejections.
- brute.py independently enumerates 417,792 neighborhoods. Of 3,490 eligible extensions, 1,403 have improvements, 28 are outside the edge range and the remainder yield 100 parents and 1,959 terminals. brute.out records root, depth, subsets tried, eligible, retained, improved and outside.
- audit.py checks 20,425 weighted cut entries across 527,959 independent attachments. The least integer margin is one. audit.out lists mask, cut count, attachment count, minimum margin and a minimizing attachment.
- generate.py and groups.py regenerate the proof inputs pinned by generated.txt. The Math Harness receipts cover named results relative to installed imports. The arithmetic receipt checks supplied identities.

## Reusable external audit

From this folder run `python3 erdos23_census.py ../ancestors ../parents ../fourlive ../bandlive ../twelvelive .` and compare with remaining.json. The tool checks batch overlap, parent membership and exact graph masks against both proposal inventories. It orders remaining roots by increasing terminal count, breaking ties by mask. Masks are strings to preserve precision. The tool checks membership only. It cannot certify permutations, cut weights, Lean proof status or submission. Run `python3 -B test_erdos23_census.py` for the regression tests.
