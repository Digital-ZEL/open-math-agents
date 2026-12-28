# Erdős 23 at order 22 • Nine-vertex prefixes

## A bound from a single empty row

Rows describe the lower triangle, with the first vertex numbered zero. In the lexicographically largest labeling, suppose row r contains no edges to preceding vertices. No later vertex can have a neighbor before r. Swapping that vertex into position r would keep all preceding rows unchanged and improve row r.

Consequently the vertices beginning at r form a separate subgraph. Write t = n − r for its size and e for the edges strictly before r. The whole graph can reach 18 edges only if

    e + floor(t² / 4) ≥ 18.

For the bound, take a vertex of maximum degree d in the separate subgraph. Its d neighbors have degree at most t − d by triangle-freeness. The other vertices have degree at most d. The sum of degrees is at most 2d(t − d), hence at most t² / 2. The implementation uses the equivalent integer inequality on volume. Boundary9 checks that a 14-edge initial graph with four vertices remaining passes a target of 18 and fails a target of 19.

## Results of the executions

| Target base | Prior rule at depth 9 | With the new bound | No surviving tenth vertex | Still to investigate |
|---|---:|---:|---:|---:|
| 13 vertices | 1,759 | 1,456 | 32 | 1,424 |
| 14 vertices | 1,752 | 1,662 | 24 | 1,638 |

These are prefix counts. The two sides use different caps. The remaining prefixes can include branches that terminate later. Each saved output records the depth-eight parent count, then the number and sorted masks of depth-nine children. Masks use bit i(i−1)/2+j for i > j. Layer9.exactImage proves the parent-by-parent multiset has precisely the desired membership relation. The independent comparison also checks multiplicity.

TailBound.capacity and TailBound.complete justify the screen. TailBound.split supports independent suppliers. TailEnd.remaining is conditional on full walks from every retained depth-nine prefix. This leaves four more vertex additions for the 13-vertex side and five for the 14-vertex side. EmptyStep.discharge proves the general implication from an all-false one-step walk. The case lists and walk outcomes are executable tests. The named Lean theorems do not assert the numerical census or settle either family of walks.

## Reproduction

Use Lean 4.33.1 and the pinned Mathlib from two-trees. Build the sibling two-trees, frontier, adaptive, star and trim packages in order. Leave the generated files in place, including star/eight.txt. Use Python 3.10 or later with assertions enabled and nauty-geng 2.8.8 on PATH or set GENG. Run bash replay.sh here, followed by bash check10.sh. The first script runs four Lean evaluations concurrently. Allow several GB per process. The project-specific TailEnd additionally requires the historical TwoBooleans dependencies on LEAN_PATH. Build TailEnd.lean and run leanchecker -v TailEnd there. Each review checks the named statement relative to local imports.

build9.py proposes improving permutations from the previous level. Lean checks them on each input. audit.py uses a separate nauty census, selecting maximum possible rows recursively, branching on tied neighborhoods and merging identical neighbors. It checks the full list of 1,897 classes, then all four output multisets, and rejects a duplicate replacement. counts.json checks the supplied arithmetic only.

next.py independently generates ten-vertex representatives and identifies depth-nine parents with no retained child. stop10.py proposes refinements only for those parents. Probe10 checks the masks and grows every proposed parent using the verified screen. The terminal predicate always returns false, so a true walk means there are no surviving children. The last two tests use live parents and must return false. The generated hints agree with the earlier hints through depth nine.
