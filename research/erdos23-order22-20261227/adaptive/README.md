# Graph-dependent symmetry pruning at depth six

Build the sibling two-trees and frontier packages first, keeping the pinned Mathlib path. Use Lean 4.33.1, Python 3.10 or newer with assertions enabled and bash replay.sh.

Adaptive.transfer allows a different list of suggested permutations for each prefix. The original screen checks prefix preservation and compares rows before pruning. Every node surviving the mathematical all-permutations specification survives these suggestions. The proof uses allTests only as a specification. No list of all permutations on 13 or 14 vertices is built by the experiments.

Adaptive.six proves the Ready condition given a successful walk from every retained depth-six prefix. Each prefix may use a separate proposal function. Instantiate with order 13, a = 8, upper degree sum 54 or order 14, a = 7, upper degree sum 56. For the historical project bridge use the corresponding TwoBooleans.packed13 or packed14 with its soundness theorem, then apply TwoTrees.remaining. Both sets of subtree obligations remain open.

The executable runs found 38 prefixes for each target. The masks use bit i(i−1)/2+j for an edge with i > j, starting at zero. Each rejection suggestion consists of swaps realizing one improving permutation. The generator compares bits in row order. An earlier column-order generator left an extra prefix, caught by the exact set comparison. The independent verify6.py enumerates all triangle-free edge masks and classifies them by full permutation orbits. The final Lean trial removes one hint at order 14, retaining 39 nodes. The trial outputs are evaluations, separate from the two kernel-checked implications.

The hint table stops at six. For longer searches extend the proposer at later levels while preserving its values through six. Each supplied permutation is checked on its actual input. Avoid materializing factorial-size lists.
