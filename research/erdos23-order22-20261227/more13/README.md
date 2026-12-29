# Erdős #23 at order 22 · 512 additional order-13 exclusions

More13.exclusions proves that 3,247 distinct order-13 prefixes admit no maximal completion in the stated band. It combines 2,735 [earlier exclusions](../pivotrows/) with 512 more. Every new prefix had at least one retained child in the external depth-twelve computation. The [recursive checker](../deeper14/) explores up to two more rows, tests proposed improving permutations on the actual edge sets and checks the empty-row bound or the edge range.

CompletePrefixes.coverage proves that adding the [64 selected roots](../roots64/) gives 3,311 distinct decoded prefixes. Any maximal completion of one of these prefixes in the band has a valid cut row. The order-13 band requires a triangle-free graph of maximum degree at most seven with 18 through 27 edges. The lower triangle must be lexicographically maximal over vertex permutations.

Both22.remaining uses this list and the [1,478 order-14 exclusions](../horizon14/). It requires successful general walks on both sides. Subtracting from the external depth-eleven lists leaves 83,831 order-13 and 93,163 order-14 prefixes. These figures are an external comparison. The proof does not establish that these lists coincide with the Lean enumeration for arbitrary hints. The unrestricted problem remains open.

## Independent audit

audit13.py scans 6,316,032 subsets across the 512 new roots and 1,286 further nodes. It finds 10,409 eligible rows. An empty-row bound rejects 1,798, a direct permutation comparison rejects 2,495 and the edge range rejects 4,830. The remaining 1,286 lead to another level. The audit counts only impossible prefixes when computing its remaining field. The 64 roots with coverage proofs are accounted for separately above. The arithmetic receipt checks the supplied identities.

## Reproduction

Build horizon14 and its dependencies, including wide14, roots64 and all order-22 imports. Run depth12.sh in eleven to produce kept12-13.actual. Include the compiled modules on LEAN_PATH and run bash replay.sh with Lean 4.33.1, Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10+ with assertions and GNU coreutils. JOBS defaults to two.

cases.json contains the masks and permutation hints in the [deeper14 format](../deeper14/). gen.py and collect.py reproduce the proof blocks pinned by generated.txt. collect.py combines pairs of exclusion proofs in a balanced tree. Reviewed Math Harness receipts apply to named modules relative to installed imports.
