# Covering a tree with subtrees at different depths

Build [two-trees](../two-trees/) first with Lean 4.33.1 and the pinned Mathlib. Keep the Mathlib search path and run bash replay.sh here.

Frontier.join proves that two checks imply the full recursive check. First, stop traverses from the root, halting on a stored pair of depth and edge set. Any terminal path that misses all stored nodes makes coverage fail. Second, for every stored node at depth k up to n, verify its walk for n − k more steps with the original screen and terminal predicate. Extra or overlapping nodes are allowed. No disjointness or count assertion is needed. Use the resulting root proof in WalkLeaves.checked with a sound alternative checker. This leaves both large computations open.

The five-vertex example stores six depth-three nodes and expands the seventh into eight depth-four nodes. Output fields are the two stored counts, coverage flag, number of failing stored subtrees and direct root verdict. The four trials use the complete frontier, a missing node, a spoiled witness, then both defects. In the last trial all stored parts pass while the root fails. The false coverage flag prevents accepting that incomplete computation.

FrontierReview.json records the Math Harness replay against the local imports. The example runs separately.
