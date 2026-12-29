# Erdős #23 at order 22 · 24 further order-14 exclusions

Crown22.remaining combines 3823 order-13 exemptions with 1598 distinct impossible order-14 prefixes. Both general walks remain open.

CrownUnion.exclusions checks disjointness with OakUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

Crown.capacity strengthens [OpenSetBound.capacity](../eleven/) when every two maximum independent neighborhoods in the available columns intersect. Write t for the number of unseen vertices and α for the largest allowed visible neighborhood size. If all t vertices reach α, every pair shares a neighbor, so triangle-freeness forbids every edge between them. Otherwise at most tα − 1 cross edges occur, and Mantel bounds the internal edges by ⌊t²/4⌋.

All 24 prefixes have 10 edges, t = 3 and α = 2. The old bound gives 10 + 6 + 2 = 18. The two new alternatives give at most 16 or 17 edges. The order-14 band requires at least 18. This proof uses no permutation hints. Each entry in cases.json gives the mask, α and available column indices. An independent audit scans 49,152 subsets and checks pairwise intersection among the maximum neighborhoods separately for each prefix.

### Why the intersection check matters

CrownControl.boundary keeps mask 18014399052579915. This prefix has 13 edges. The two largest available neighborhoods are the disjoint singletons {9} and {10}. Attach 11 and 12 to 9, attach 13 to 10, and join 13 to both 11 and 12. The resulting 18-edge graph is bipartite and has maximum degree five. control.py checks the given coloring edge by edge. The numerical inequalities alone would reject this prefix. This is a check on the local edge bound and makes no claim about the universal walks.

The external order-14 comparison goes from 93,067 to 93,043. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [oak14](../oak14/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-14.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 14 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.
