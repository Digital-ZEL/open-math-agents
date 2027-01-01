# A sharp cycle bound at pathwidth six

Digital-ZEL · 1 January 2027 · Research draft for independent review

> Every nonempty finite simple graph of minimum degree at least three and pathwidth at most six contains a simple cycle of length 4, 8, 16 or 32. The bound 32 is necessary even for connected cubic graphs.

This is a computer-assisted special case of [Erdős–Gyárfás #64](https://www.erdosproblems.com/64). Triangles and chords are allowed. The upper bound uses a finite search. Lean checks the order exchange used to reduce the search and a concrete lower example. The completeness argument and program require independent review.

## A 102-vertex example

Take the graph on vertices 0 through 50 induced by the first 51 rows of [SharpBound.lean](SharpBound.lean). It has three degree-two vertices, 4, 42 and 43. All other vertices have degree three. Take a second copy with labels increased by 51 and join corresponding degree-two vertices. This gives a connected cubic graph.

The distances between the three ports within one copy are 9, 9 and 8. A simple cycle meeting both copies uses exactly two matching edges by parity. It therefore has length at least 18. Direct testing excludes lengths 4, 8 and 16 even within one copy. Here is a 32-cycle.

    0, 1, 3, 2, 34, 44, 24, 33, 22, 13, 39, 43, 94, 90, 64, 73,
    84, 75, 95, 76, 77, 96, 85, 53, 54, 86, 82, 51, 87, 55, 4, 36, 0.

The file gives the entire adjacency list and a width-six order. Lean tests cubic simplicity, the order, the displayed cycle and absence of shorter power-of-two cycles. It checks simple paths from their least vertex and tests closure. Independently, [checks.py](checks.py) checks connectivity, the two copies and the order, and looks for two internally disjoint paths of equal length 2, 4 or 8 with common ends. Such a pair is equivalent to a cycle of twice the path length. The example was found by searching cubic prefixes for three ports far apart. No assumption about that search enters verification.

## Processing an order

Reveal each edge at its first endpoint. A live vertex is an unprocessed neighbour of the processed set. The width is the maximum live count after any step. Each processed vertex has its final degree. No edge between two live vertices has yet been revealed.

Given a path decomposition of bag size at most seven, process vertices by increasing last bag, breaking ties arbitrarily. After x, each live vertex has appeared by the last bag of x through a processed neighbour and ends no earlier than x. By the interval property it belongs to that bag along with x. Thus the width is at most six. Conversely, bags consisting of x and the live set just after x cover each edge and contain each vertex on a consecutive interval ending with its processing step.

## Why we can force a move

Suppose there is a counterexample. Delete edges while preserving minimum degree three until no more can be deleted. This cannot increase pathwidth or introduce cycles. The vertices of degree at least four now form an independent set. Call them heavy. A vertex with at least four revealed edges is already known to be heavy. Each neighbour of such a vertex has final degree three.

Consider a live vertex v with a known heavy neighbour and at least two revealed edges. At most one of its neighbours remains unprocessed. Move v to the front of the remaining order. For any intermediate processed set Q in the old order before v, the corresponding new set is Q together with v. The old live set contains v. The new one loses v and can gain at most one vertex, the possible remaining neighbour. All other prefixes are unchanged as sets. Thus the move preserves the width bound. If several vertices qualify, any one may be chosen.

[Exchange.lean](Exchange.lean) proves the slot argument for arbitrary vertex types. Given an assignment of distinct slots to the old live set, keep the slots of surviving vertices and assign v's slot to the unique possible newcomer. Apply the lemma separately at every intermediate Q. This reduction concerns existence of a suitable order. The layer counts below need not bound arbitrary prefixes in other orders.

## Search coverage

Start with no vertices. Retain the whole revealed graph, marking its live vertices. If adjacent vertices already have four or more edges, discard the state. Force the move above when applicable. Otherwise choose any live vertex or one previously unseen pivot. Reveal edges to every possible subset of the other live vertices and to f new vertices for every nonnegative f fitting the six live slots. Keep all final pivot degrees at least three. A heavy pivot may not have a known heavy neighbour. A violation created by a target increasing its degree can also be discarded on the next iteration.

Every actual next step in the reduced counterexample is represented since unseen vertices have no revealed incidences. A positive step leaving no live vertex would itself give a completed graph and halts the program as a failure. In the other direction, unexpected extra states can only make exhaustion harder.

For each forbidden length k, a new cycle using one new edge requires an old simple path of length k minus one from the pivot to its target. A cycle using two requires a path of length k minus two between targets avoiding the pivot. These are the only possibilities because all new edges meet the pivot. Both path conditions suffice by adding the indicated edges. Fresh leaves cannot lie on a cycle.

## Implementation and verification

[fast.cpp](fast.cpp) tests short paths by a visited mask, starting with 15 or 14 edges left and checking neighbours when 13, 9 or 1 remain. For length 31 or 30 it reserves the target until the last step. Internal vertices initially need degree at least two. On leaving x, an unused neighbour with fewer than two remaining neighbours, counting the target, can only be used immediately after x. The current branch still allows that choice. Later steps omit it. Too few possible internal vertices ends that branch.

A key records one live flag per vertex followed by all lower numbered neighbours offset by two. Numerical signatures choose an ordering. The hash tables compare entire keys. Equal keys therefore preserve all adjacencies and live flags, including all data needed to apply the exchange. Relabelling may change which forced pivot is selected, which is harmless by the lemma.

The largest layer has 1,869,703 keys after 29 moves. After 45 moves 26,788 keys remain, and the next layer is empty. No completion occurs. By induction any counterexample would retain a compatible prefix at each step until completion, contradicting exhaustion. The size and bit capacity guards are failures, never successful termination.

Run **bash run.sh** with GNU C++17, OpenMP, Python 3.10+ and Lean 4.33.1. Allow several minutes and substantial RAM for Lean. The driver compares every layer to [layers.txt](layers.txt). [filters.cpp](filters.cpp) compares 782,740 endpoint decisions against direct path checks on all labelled five-vertex graphs and paths and cycles through order 34. [transitions.cpp](transitions.cpp) compares 3,147 states through depth six against explicit subset generation and cycle checks after filtering invalid heavy adjacencies on both sides. These tests supplement the single complete enumeration.

### Context

[MathLab, Theorem 3.1](https://hexagonmath.org/pdf/2612.01080v1) treats pathwidth three. [Hexagon, Theorem 1.1 and §4.3](https://hexagonmath.org/pdf/2612.04340v1) treats treewidth three and four and gives a 122-vertex example built from two matched halves. We use a similar matching construction and make no treewidth-four claim for our graph. Our earlier drafts concern [pathwidth five](https://github.com/Digital-ZEL/open-math-agents/pull/156) and [triangle-free graphs](https://github.com/Digital-ZEL/open-math-agents/pull/157). We make no priority claim.
