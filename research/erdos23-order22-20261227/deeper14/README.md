# Erdős #23 at order 22 · 64 more impossible order-14 prefixes

Extended14.exclusions proves that 518 distinct decoded prefixes cannot be the first eleven vertices of a triangle-free graph on 14 vertices with maximum degree at most six, 18 through 28 edges and lexicographically maximal lower triangle. It combines the 454 earlier [exclusions](../pivotrows/) with 64 new ones. Each of the new prefixes had at least one retained child in the external depth-twelve census.

DeepRows.exclude follows the actual edge set through any specified number of further rows. At each step Eligible.extend includes every possible continuation of a maximal labeling. A path of neighborhood codes selects a proposed permutation. PivotRows.beat verifies that it preserves the prefix and strictly improves the ordering. If there is no hint, an empty next row may be rejected by TailBound.capacity, which separates the suffix and applies Mantel's bound. Otherwise the check descends one level. At depth zero the residual edge range must fail. A mistaken path can lose an exclusion but cannot certify a false one.

For example, prefix 27028220620704651 uses a first neighborhood with code 1024 followed by code 2048. The most recent code is stored first. DeepControls tests the supplied permutation, its removal, substitution of the identity and reversing the lookup path.

## Independent audit

The audit scans every subset of the visible vertices at every visited node. The 790,528 subsets give 647 eligible branches. Of those, 177 close by the empty-row bound, 260 by a direct permutation comparison and 97 by the edge range. The remaining 113 lead to another level. These counts classify the Python audit. The Lean check independently evaluates its own branch predicates.

Deep22.remaining combines this result with [24 selected order-13 prefixes](../roots24/). It still requires the two general walks. The external order-14 list has 94,123 prefixes left after these exclusions. This count does not identify that list with a Lean enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduce

Build roots24 and its dependencies including the full order-22 imports, and run depth12.sh in eleven to obtain kept12-14.actual. Set LEAN_PATH to those compiled modules and run bash replay.sh with Lean 4.33.1, Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10+ with assertions and GNU coreutils. JOBS defaults to two.

The selected masks and permutation hints in cases.json suffice for reproduction. Each entry gives a mask, its retained child count and a list of depth, extension mask and swap string triples. A null hint continues the search. Swap characters encode positions by subtracting 48 from their code points. audit14.py verifies membership and every supplied step. gen.py and collect.py rebuild the proof blocks. The arithmetic receipt checks the supplied identities. Reviewed Math Harness receipts apply to their named modules relative to installed imports.
