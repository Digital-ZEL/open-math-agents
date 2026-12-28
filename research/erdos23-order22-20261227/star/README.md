# Maximum degree from a canonical prefix

Consider a simple triangle-free graph in the labeling that maximizes the row-by-row lower triangle, reading columns from zero upward. If some vertex has degree d, vertex zero must be adjacent to vertices 1 through d. To see this, move the vertex and d of its neighbors to these positions. At the earliest missing neighbor the rearranged row wins in column zero. All earlier rows are identical because the neighbors form an independent set. Star.forced formalizes this argument.

If row i is missing the edge to zero, the maximum degree is at most i − 1. Star.valid then checks the upper bound n(i − 1) on the total degree sum, tightens the per-vertex cap and uses the remaining vertices to bound attainable volume. Star.complete proves this retains a representative of every graph in the input band. The caller must supply zero as the center. Star.split permits separate suppliers for every prefix at a chosen depth.

## Empirical checks

| Depth | Ordinary adaptive prefixes | With degree screening at order 13 | With degree screening at order 14 |
|---|---:|---:|---:|
| 6 | 38 | 23 | 23 |
| 7 | 107 | 85 | 85 |
| 8 | 410 (Python enumeration) | 375 | 374 |

The target bands have minimum degree sum 36 and maximum sums 54 and 56 respectively, with maximum degrees seven and six. A maximum degree of two cannot suffice in either band. All six- and seven-vertex triangle-free classes with maximum degree at least three survive at these depths. Counts and mask comparisons are evaluations separate from the proof of completeness. A retained prefix need not admit a completion.

Build the neighboring two-trees, frontier and adaptive directories in that order as directed in their README files. Use Lean 4.33.1, pinned Mathlib, Python 3.10 or later with assertions, and nauty-geng and nauty-labelg on PATH. Run bash replay.sh in this directory. Set GENG and LABELG for alternate executable paths. The Python generator proposes permutations through depth seven. Trials7 checks the unchanged adaptive search and removes one hint to get 108 prefixes. StarTrials applies the new screen. The orbit check compares sorted multisets of nauty canonical graph6 strings and rejects replacing a class with a duplicate. The supplied lists are small test fixtures. They do not provide the remaining subtree proofs.

## Eighth vertex

build8.py extends each depth-seven representative by one independent neighborhood. It searches for the first lexicographically improving permutation, abandoning a partial assignment as soon as an earlier row loses. It encodes the suggested swaps in a string for a Lean hash table. Trials8 reuses the depth-seven hints and verifies the new candidates through the same Star.screen. A corrupt suggestion cannot justify an invalid pruning step. The two target lists differ precisely by the star with seven leaves, which exceeds the order-14 cap. audit8.py checks the ordinary list against the full census and both screened lists against their independently filtered censuses.

## Project-specific theorem

StarEnd.remaining combines the two depth-seven families of walks with the historical order-22 imports. At order 13 there are six further vertex additions and at order 14 there are seven. The depth-eight experiment performs one addition in each family. The two families of full walks are assumptions. No complete proof of H1 or the unrestricted conjecture is asserted.

The portable replay omits StarEnd because it needs the historical project dependencies of TwoBooleans. For that theorem build the order-22 imports described in two-trees first, add the current compiled directory to LEAN_PATH, then run lean -DautoImplicit=false -o StarEnd.olean StarEnd.lean and leanchecker -v StarEnd. Each Math Harness review is relative to the stated local imports.
