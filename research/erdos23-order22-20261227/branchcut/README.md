# Erdős 23 · Checking weighted cuts by branching

BranchCut.fixed proves that the Boolean checker accepts a given family of cuts and weights exactly when that same certificate satisfies the maximal independent set inequality used in Routed13 and Routed14. Here largest means maximal under inclusion. BranchCut.sound gives the bound on all independent sets, and BranchCut.exactTest gives the equivalence for existence of weights. These proofs apply to any finite Boolean adjacency matrix.

The checker computes the fixed cost of the cuts once. In a set U of possible vertices, the fee for U bounds the fee for every subset by monotonicity. If that bound passes, the entire branch passes. Otherwise choose a vertex x with a neighbor in U. An independent subset either omits x or avoids every neighbor of x. Check both smaller sets. If there is no such x, U itself is independent and its failed inequality is decisive. Each split removes at least one vertex in either child, so n steps suffice. All arithmetic uses natural numbers.

## Replay

Use Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10+ and NetworkX. In that environment run bash replay.sh. BaseCut and MaxCert are included dependencies. The three reviewed receipts check individual modules relative to their imports. The script also rebuilds and replays the dependencies.

The saved stage-two samples in first.w and t14.w contain graph6 keys followed by the stage and pairs of cut masks and positive weights. Vertex zero uses the low bit. The Python driver validates the graph domain and creates Lean input. Each output triple gives the number tested, the number accepted, and the number accepted after replacing each certificate by a unit weight on the empty cut. Expected triples are (87, 87, 0) and (9, 9, 0). The empty cut loses every edge and each input has at least 18 edges.

The independent exhaustive.py reader decodes graph6 directly and checks all independent subsets. For orders 13 and 14 respectively it checked 19,392 and 2,998 inequalities. The minimum weighted margin in ordinary edge units was one for each group. Lean counts ordered pairs and doubles both sides.

The saved examples are execution tests. The kernel proofs cover the checker logic. Neither graph6 parsing nor the full collection of terminal graphs is certified here. The [orderly reduction](../orderly/) still requires both leaf checks and the regular case. A failed weight test alone does not rule out the exceptional table route.
