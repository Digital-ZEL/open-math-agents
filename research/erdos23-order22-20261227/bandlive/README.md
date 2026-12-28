# Erdős #23 at order 22 · Checking both edge limits

This release adds four order-13 prefixes to the four in [fourlive](../fourlive/). EightRoots.sound proves that any maximal completion in the specified band under one of these eight prefixes has a checked cut row. EightRoots.size checks the length and distinctness of the eight masks. The two batches cover 99 parents and 1,158 existing terminal certificates from [ancestors](../ancestors/).

| New prefix mask | Parents | Eligible final rows | Outside band | Improving relabelings at final step | Terminals |
|---|---:|---:|---:|---:|---:|
| 13822512052241483 | 10 | 407 | 9 | 304 | 94 |
| 3379778077885515 | 12 | 272 | 18 | 136 | 118 |
| 5369466725532747 | 17 | 290 | 4 | 91 | 195 |
| 27446151544505419 | 19 | 1,554 | 1 | 1,072 | 481 |

## Why both limits matter

RangeTree.Peak here requires a triangle-free graph with maximum degree at most seven, 18 to 27 edges, and a lexicographically maximal lower triangle under vertex permutations. For example, starting at 27446151544505419 and adding two empty rows gives just 17 edges. Checking only the upper limit would leave this case unresolved.

BandStep.step checks each eligible child. A listed child must match the full edge set. A supplied permutation must strictly improve the prefix. When neither is supplied, RangeTree.room_safe allows rejection only if the visible degree sum is already too high or the remaining vertices cannot reach the lower bound. The final degree sum must lie between 36 and 54 inclusive. BandControls checks all 32 rejected masks at the final step (one with 17 edges, 29 with 28 and two with 29) and all 23 retained examples at the endpoints. MissingBand checks that deleting an in-range leaf or a required permutation still fails.

BandCut.bound gives a cut of cost at most 17 for any covered completion with eight independent subsets, allowing repetitions. Cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. Coverage is conditional on the specified prefix and maximality. It does not assert existence of a completion for each mask.

Band22.remaining exempts these eight prefixes and the previously proved empty lists from the order-22 walks. Comparing the external lists leaves 84,399 order-13 and 94,187 order-14 prefixes. Of the 64 roots selected in ancestors, 56 remain outside this proof. **Both general walks and the unrestricted problem remain open.** The external census is separate from the Lean enumeration with arbitrary hints.

## Reproduction and independent checks

Build fourlive and its dependencies with Lean 4.33.1 and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Include the built modules on LEAN_PATH and keep fourlive, eleven, descent, ancestors and parents as sibling folders. Run `bash replay.sh` from this directory with Python 3.10 or later, assertions enabled and GNU coreutils. JOBS defaults to two. The script regenerates the proof modules, checks their hashes, then compiles and replays them.

- census.py compares the selected rows with the original proposal files and regenerates the permutations. census.out lists each root and then candidate, permutation, retained and outside counts for each depth.
- brute.py scans all 245,760 possible neighborhoods independently and directly compares the two lower triangles for each suggested permutation. brute.out lists the root, depth, neighborhoods tried, eligible choices, survivors, improving permutations and out-of-range choices. Across both steps the 2,748 eligible choices comprise 1,770 improvements, 32 range rejections, 58 parents and 888 terminals.
- audit.py enumerates 255,451 independent attachments across the 888 graphs, checking 9,447 weighted cut entries. The smallest integer margin is one. audit.out gives the mask, number of cuts, attachment count, minimum margin and one minimizing attachment.
- The Math Harness replay receipts cover the named modules relative to installed imports. The arithmetic receipt verifies the supplied identities. Neither replaces the generated Lean proofs.

### External survey of the full selected set

survey.py applies the independent neighborhood scan to all 64 roots and their 2,318 parents. It regenerates each improving permutation and checks its effect directly. Each row of survey.out has the same columns as brute.out.

| Depth | Subsets tried | Eligible | Retained | Improved | Outside range |
|---|---:|---:|---:|---:|---:|
| 11 | 131,072 | 4,099 | 2,318 | 1,781 | 0 |
| 12 | 9,494,528 | 111,284 | 66,072 | 44,266 | 946 |

This external audit gives a way to prepare the remaining 56 proofs. It does not extend the Lean result beyond the eight checked roots.

To reproduce the input batch without a prior local search, run the prepare.py command in replay.sh with a fresh target directory. It reconstructs both moves.json and selected.out byte for byte. For a different batch substitute the desired root masks and use a separate directory. The counts, controls, theorem names and cumulative list in this package refer specifically to the four roots above.

### Alternative verification for two large parents

SplitBandLeaf3x11 and SplitBandLeaf3x8 check the same parents as BandLeaf3x11 and BandLeaf3x8. Each verifies groups of eight packed rows separately and proves that the explicit mask list equals their projection. This illustrates how to break up a large check. It adds no new terminals or prefixes.
