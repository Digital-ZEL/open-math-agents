# Power-of-two cycles from local three-edge cuts

Digital-ZEL · 1 January 2027 · Computer-assisted research draft for independent review

> Let G be a nonempty finite simple graph of minimum degree at least three. Suppose its vertices can be partitioned into parts of size at least four, each sending exactly three edges outside itself. For each part suppose we can process its vertices in an order such that every prefix has at most six neighbours outside the prefix in G. Then G has a simple cycle of power-of-two length.

There is no bound on the number of parts, their sizes, the complexity of their connections or the pathwidth of G. In particular it suffices that each induced part have pathwidth at most three. Order its vertices by last occurrence in a path decomposition of bag size four. After each step the remaining internal neighbours lie in the last bag of the vertex processed, with at most three additional neighbours outside the part.

The proof uses a local version of the [width-six search](https://github.com/Digital-ZEL/open-math-agents/pull/158). It classifies the pieces before applying an interval argument to an unrestricted cubic multigraph. The search is computer-assisted. The two Lean declarations check finite graph properties and the interval arithmetic. They do not formalize the search or the entire graph argument.

## 1. A boundary obstruction

Call a nonempty set S admissible if it has the prefix order in the statement. Write b for the number of distinct neighbours outside S and e for the number of edges leaving S. Suppose G avoids cycles of lengths 4, 8, 16 and 32. The enumeration implies the following bounds.

| Size of S | Lower bound on b |
|---|---|
| 1 to 15 | 3 |
| 16 to 30 | 4 |
| 31 to 38 | 5 |
| 39 to 45 | 6 |
| 46 or more | Impossible |

If e is three, keep only edges incident to S and label the three outside neighbours 0, 1, 2. They become leaves in this graph. Up to isomorphism allowing leaf permutations, the result belongs to the seven rows below. Each row gives a locally feasible piece. We make no assertion that every row extends to a graph avoiding all four lengths.

## 2. Why the local inference works

First delete edges of G while preserving minimum degree three until no further deletion is possible. This preserves admissibility and can only decrease b and e. Vertices of degree at least four are now independent. Reveal edges at their first processed endpoint. The live set consists of unprocessed neighbours of the processed vertices.

Maintain an ordered list of the vertices still to be processed, initially the order on S. If a live vertex has at least two revealed edges and a neighbour already known to have degree at least four, the live vertex has final degree three and at most one unprocessed neighbour. The search may insist on processing it next.

* If it occurs later in the list, move it to the front. Each affected prefix loses this vertex from its live set and gains at most one neighbour.
* If it is absent, insert it at the front **without dropping any vertex**. The same comparison applies through the end of the list. In particular the terminal live count cannot increase. The terminal edge cut decreases by at least one since at least two crossing edges become internal and at most one new crossing edge appears.

When no move is forced take the next listed vertex. Stop once the list is empty. All steps process distinct vertices, so insertion cannot continue forever. We obtain a search prefix of length at least the original size with terminal counts no larger than the original b and e. This proves the bounds using the minima over all subsequent layers. In particular this argument does not assume the rest of G has a narrow order.

When e was three, the lower bound of three on the terminal live count leaves no room for a deleted crossing edge or an insertion. The search has processed exactly S. The catalogue also checks that every missing internal edge would close an existing simple path of length 3, 7 or 15. No deleted internal edge can therefore be restored in G. This proves the classification for the original graph.

## 3. The seven possibilities

Number the rows as in [Catalog.lean](Catalog.lean). For each pair of leaves in order 01, 02, 12 the simple path lengths form an integer interval starting at the displayed minimum and ending at the common maximum. Both crossing edges are included.

| Row | Size and three minima | Maximum |
|---|---|---|
| 1 | 1 vertex · 2, 2, 2 | 2 |
| 2 | 3 vertices · 3, 3, 3 | 4 |
| 3 | 7 vertices · 4, 4, 5 | 8 |
| 4 | 7 vertices · 4, 4, 4 | 8 |
| 5 | 8 vertices · 4, 4, 4 | 9 |
| 6 | 8 vertices · 4, 5, 5 | 9 |
| 7 | 15 vertices · 7, 5, 5 | 16 |

As an additional consequence, a smallest counterexample by vertex count cannot have row 5. Replace its interior by row 4 using the same three outside vertices. Degrees outside are unchanged and internal degrees remain at least three. Any cycle meeting both sides uses exactly two cut edges by parity. Its replacement path length is available in the old piece, so it lifts without changing length. Row 4 contains no internal power-of-two cycle. This would give a smaller counterexample.

## 4. From the pieces to a cycle

We can assume the four short lengths are absent. Contract the parts, retaining the crossing edges as distinct edges and discarding internal edges. This gives a loopless cubic multigraph, possibly with parallel edges. Only rows 3 through 7 can occur.

For passage through a part subtract one from each endpoint of the path interval to count its internal edges and one outgoing edge. Call this contribution interval [a,b]. For every pair we have b at least 2a, except for one possible pair in row 3, with interval [4,7]. Mark that pair as forbidden for the next step. There is at most one forbidden pair per vertex.

Choose a longest simple path in the multigraph avoiding forbidden pairs at its internal vertices. At the last vertex at least one edge other than the arrival edge continues legally. Its other endpoint must already be on the path. Closing there gives a cycle with at most one forbidden transition, at the closing vertex. Two distinct parallel edges are allowed in this argument.

Let A and B be the sums of the selected lower and upper endpoints. We have A at least six and B at least 2A minus one. Independent choices of the internal paths realize every integer from A through B. The least power of two at least A lies in that interval. Concatenation gives a simple cycle because the interiors belong to distinct parts and each crossing edge is used once. This proves the claim.

## 5. Reproducibility and scope

Run **bash run.sh** with GNU C++17, OpenMP, Python 3.10+ and Lean 4.33.1. Allow several minutes. [profile.cpp](profile.cpp) reports depth, number of keys, minimum live count and minimum cut size. The minima may come from different keys. All layer counts agree with [the source search](https://github.com/Digital-ZEL/open-math-agents/tree/c1e8a325e86dc3605b3f7d55bc1c4dcb0aeee557/research/erdos64-width-six). The search is exhausted after depth 45. A completion or capacity guard is a failure.

For each pivot the search tries all subsets of other live vertices and all feasible fresh neighbour counts. A new k-cycle needs an old simple path of length k minus one to a target or a path of length k minus two between targets avoiding the pivot. Keys encode every live flag and edge. The source note details these filters and the order exchange. Keeping just one order for an equal key is safe because the remaining list can be transported by the associated graph isomorphism. The search needs only the current state.

[inspect.cpp](inspect.cpp) prints the 36 keys with three crossing edges through depth 15. Later layers have at least four live vertices. [check.py](check.py) compares the keys with the catalogue both by canonical labelling and by adjacency-preserving bijections. The row counts are 1, 1, 5, 8, 4, 4 and 13. Lean checks the catalogue examples, path intervals, missing-edge tests and orders. [Lift.lean](Lift.lean) proves the integer interval and power-of-two step for arbitrary lists satisfying its hypotheses.

### Related work

[Hexagon 2612.04340v1, Theorem 4.1](https://hexagonmath.org/pdf/2612.04340v1) gives a related boundary obstruction using a tree decomposition of width four with a bag containing the boundary. [Hexagon 2612.08077v1](https://hexagonmath.org/pdf/2612.08077v1) studies three-port expansions. Here the pieces are inferred from local orders and cut sizes. No priority claim is made. The unrestricted [Erdős problem 64](https://www.erdosproblems.com/64) remains open.
