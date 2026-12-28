# Order 22 • Ten vertices and the next extensions

The remaining order-13 and order-14 searches concern triangle-free bases with at least 18 edges. The respective degree caps are seven and six. The new checks start at depth ten, so all parent masks from [nine](../nine/) can be reused unchanged. Every count here concerns a search prefix. A surviving prefix need not have a valid completion.

| Target order | Prior screen at 10 | Degree and crossing bounds | After the unseen-edge test | Parents with a surviving child at 11 | Children at 11 |
|---|---:|---:|---:|---:|---:|
| 13 | 10,132 | 9,636 | 9,423 | 9,264 | 88,610 |
| 14 | 10,757 | 10,646 | 10,646 | 10,517 | 95,038 |

## Proof idea

Use the largest lower triangle in row order, reading columns from zero upward. If row r starts with zeros through column j, with j < r, no vertex from r onward can be adjacent to j. Swapping a later such neighbor into position r would preserve the earlier rows and improve row r by column j at the latest. This is FixedColumns.fixed.

Let t be the number of unseen vertices, d a valid degree bound, v the visible degree sum, and L the required final degree sum. Here L = 36. The earlier star theorem bounds d by the first missing neighbor of zero minus one. The checker falls back to the original cap if it lacks this evidence.

For each visible vertex x with visible degree b, budget at most min(t, d − b) edges to the unseen vertices, or zero for a closed column. Write U for the sum. The visible side of the final degree sum is at most v + U. The unseen side is at most td. Counting crossings twice and applying Mantel to the unseen vertices gives a second test. Spare.capacity proves both necessary inequalities.

    L ≤ v + U + td
    2L ≤ 2v + 4U + t²

If there is an unseen edge, each visible vertex must miss at least one of its endpoints. Recompute the budget with t − 1 in place of t and call the result W. If there is no unseen edge, all added edges cross the cut. Fork.capacity proves the resulting disjunction.

    L ≤ v + 2U    or    2L ≤ 2v + 4W + t²

Fork.complete gives representative coverage. ForkEnd.remaining is conditional on successful walks below every retained depth-ten prefix, with three vertex additions for order 13 and four for order 14. The theorem uses graph-dependent permutation suggestions and permits a separate supplier for each prefix. Neither family of walks is proved here.

## Reproduction

Use Lean 4.33.1 with the same pinned Mathlib as two-trees, Python 3.10 or later with assertions, nauty 2.8.8 and a C++17 compiler. Build the sibling two-trees, frontier, adaptive, star, trim and nine directories in order. Keep generated imports and the two tail output files from nine. Set GENG if nauty-geng is outside PATH.

Run bash replay.sh for depth ten. Set JOBS to a positive integer to change concurrency. Each Lean process can use several GB. The script replays the portable proofs, proposes improving permutations, partitions parents, grows every independent neighborhood in Lean, and compares every mask against a separate nauty census. The baseline outputs must preserve parents, include the previous empty groups and match the entire sorted child list. The two additional filters run in Lean on round-tripped child masks. Independent Python checks verify every decision, including deliberate classification flips. The remaining text files encode bit i(i−1)/2+j for edge i > j. The counts receipt verifies only the supplied arithmetic.

Run bash check11.sh for the separate external depth-eleven comparison. ahead.py maximizes rows from a nauty census of all triangle-free graphs on eleven vertices. extend.cpp independently grows all independent neighborhoods of the saved ten-vertex parents and checks for an improving relabeling by searching row ties. crosscheck.py compares every child including multiplicity, rejects a duplicate replacement and checks every parent with no surviving extension. The two methods agree on 159 and 129 such parents respectively. Files with extension .actual are generated locally.

The historical ForkEnd bridge additionally needs the pinned order-22 imports for TwoBooleans. With ForkSplit and the historical dependencies on LEAN_PATH, compile ForkEnd.lean and replay it with leanchecker. The portable script excludes this historical bridge. All reviewed statements are relative to their imports. The finite executions, graph encoding and nauty census remain outside the kernel proofs.

The eleven13.txt and eleven14.txt files contain the agreed surviving depth-eleven masks. The dead13.txt and dead14.txt files contain depth-ten parent masks with no surviving child in that external computation. Each text file holds one decimal mask per line. For resumption, verify the projected parent by taking the low 45 bits of each child.
