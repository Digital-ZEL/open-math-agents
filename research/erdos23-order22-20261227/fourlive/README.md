# Erdős #23 at order 22 · Four nonempty branches

FourLive.sound proves that **every maximal completion** of any of the four listed order-13 prefixes in the specified band has a verified cut row. LiveCut.bound gives the resulting cut inequality. This closes the gap between checking individual terminals and proving coverage for these four prefixes. The 270 terminal certificates were already in [ancestors](../ancestors/).

| Eleven-vertex mask | Next rows | Retained parents | Final rows tried | Certified terminals |
|---|---:|---:|---:|---:|
| 14103439438971979 | 8 | 4 | 32 | 21 |
| 7060549389203531 | 16 | 16 | 81 | 78 |
| 19993851230230603 | 36 | 9 | 192 | 82 |
| 5096240184230987 | 14 | 12 | 105 | 89 |

## What the proof covers

RangeTree.Peak requires a triangle-free graph with maximum degree at most seven, 18 to 27 edges and a lexicographically maximal lower triangle over all permutations. For each eligible next row, LiveBranch.step requires either exact equality with a listed edge set or a strictly improving permutation. Such a permutation contradicts maximality. No assumed edge cutoff discards a candidate. Repeating this at depths eleven and twelve reaches a full graph with a checked Quick13 row. This implication does not require existence of a maximal completion for each prefix.

Given a graph on the thirteen vertices and eight independent subsets, possibly repeated, LiveCut.bound gives a cut with total cost at most 17. The cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside.

Live22.remaining allows these four prefixes and the [previous exclusions](../pivotrows/) to be skipped. Comparing the original external lists leaves 84,403 order-13 and 94,187 order-14 prefixes. Of the 64 selected roots in ancestors, 60 remain outside this four-root proof. The external counts are separate from the Lean enumeration with arbitrary hints. **Both general walks and the unrestricted problem remain open.**

## Verification

The census checks 74 initial choices and 410 final choices. Of those, 173 have strict improvements. The other choices give 41 parents and 270 terminals. The independent integer audit checks 3,330 weighted entries over 72,003 independent attachments with minimum margin one. Each audit.out row records mask, cut count, attachment count, minimum margin and a minimizing attachment. Each census.out row records the root followed by candidate, improvement and survivor counts for each of the two depths.

At the first root, the permutation exchanging positions 10 and 11 handles row code 48. MoreControls proves rejection after deleting that witness, using the identity, or removing a retained parent. Controls checks a deleted terminal and a zero packed certificate. Python regenerates the proposed permutations and compares selected.out with the two original proposal files. Lean checks the actual rows and improvements, independently of that search.

Build pivotrows and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Include the built modules on LEAN_PATH. Keep eleven, descent, ancestors and parents as siblings. Run `bash replay.sh` from this directory with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS controls concurrency. The script regenerates proof modules and checks their hashes before compiling and replaying them. The Math Harness receipts cover the named modules relative to installed imports. The separate arithmetic receipt covers only the supplied identities.

## Planning the remaining checks

The external survey in frontier.out records root, parents, terminals, eligible first and last choices, then counts of final candidates with 17, 28, 29, 30 and 31 edges. Across all 64 roots there are four below the band and 942 above it. A future checker should test both ends of the edge range at the last step. This survey supplies no kernel coverage beyond the four proved roots.
