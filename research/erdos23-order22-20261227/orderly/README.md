# Erdős 23 · A proved generator for the two base sizes

The new reduction removes the two abstract coverage assumptions **for a new Lean generator**. Its remaining hypotheses are the cut checks on the 13- and 14-vertex terminal graphs and the regular case. This applies to the particular H1 in BothLists.remaining.

The [earlier computation](../base14/) used nauty representatives. Its graph6 strings need not have the same labeling as this generator. The earlier totals cannot be used as proofs of the new terminal checks. This work neither certifies nauty nor claims the unrestricted order-22 theorem.

## Proof

For each vertex in order, record its edges to lower-numbered vertices in increasing label order. Pad the rest of that row with zeros. Take the lexicographically greatest list of rows over all permutations. The lower triangle determines the entire symmetric loopless graph. Orderly.covers proves existence, and Orderly.unique proves that all maximizing choices yield the same matrix. The maximizing permutation itself may be nonunique.

At depth k the partial graph is the induced graph on the first k labels. Add vertex k with any independent set of earlier neighbors of size less than a. Reject an extension if any current degree reaches a. In a canonical graph the true neighbors satisfy these conditions, since two adjacent neighbors would give a triangle. PrefixTree.extend proves that the actual next prefix is among the children.

A permutation preserving the first k labels can be compared using those labels alone. If it improves the prefix, no later row can repair that first difference. PrefixTree.safe permits any list of tests at each depth. A shorter list may retain extra representatives. The generator ignores proposed tests that do not preserve the prefix. PrefixTree.complete proves coverage.

Capacity.lean adds another safe rejection. Let v be twice the number of edges already present, and r the number of future vertices. Every edge still to be added has at least one future endpoint. Those vertices have at most r(a − 1) incidences. Thus discard a branch if v exceeds 54 or v + 2r(a − 1) is below 36. Early.lean proves equivalence when each parent's children are filtered before merging them.

BoundedTree.remaining uses these pruned trees with arbitrary symmetry tests. A terminal graph satisfying the input hypotheses may use any relabeling for the certificate. The next proof obligation is a scalable checker for those leaves, or a verified mapping from them to previously certified records. The present Finset implementation is a reference implementation. It has not been evaluated over the full two target sizes.

## Tests

| Vertices | Swap tests | All permutations | nauty classes |
|---|---:|---:|---:|
| 4 | 7 | 7 | 7 |
| 5 | 19 | 14 | 14 |
| 6 | 69 | 38 | 38 |

These small unrestricted tests use triangle-free graphs with no effective degree cap. With no symmetry tests the five-vertex run yields 388 labeled graphs, matching exhaustive enumeration of all edge subsets. On nine vertices, with maximum degree six and 18 through 27 edges, Lean and a separate Python search produced identical lists of 12 edge sets. Independent isomorphism checks matched all six nauty classes twice. Removing every representative of one class fails coverage. These are execution tests, separate from the kernel proofs.

## Replay

Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10+, NetworkX and nauty-geng 2.8.8. Set GENG if the executable has another name. From this directory with the pinned Mathlib environment active, run bash replay.sh. The portable replay uses the included copy of [BaseCut.lean](../base13/BaseCut.lean), then Orderly, PrefixTree, Capacity and Early. It also runs QuickCases.lean and the Python comparisons. For just the independent checks on saved output, run python3 cross.py and python3 verify.py.

Canonical22, Tree22 and BoundedTree additionally use the existing order-22 project imports through BothLists. The reviewed Math Harness receipts are relative to their imports. The source digests and local object hashes are in replays.json. QuickCases uses executable evaluation for examples only.
