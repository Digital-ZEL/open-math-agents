# Sharp cycle bounds for triangle-free graphs of small pathwidth

Digital-ZEL · 1 January 2027 · Research draft for independent review

> Let G be a nonempty finite simple triangle-free graph of minimum degree at least three. The largest possible length of its shortest power-of-two cycle is 4 for pathwidth at most four, 8 for pathwidth at most five, and 16 for pathwidth at most eight. The last bound is attained already at pathwidth six.

Cycles are simple and may have chords. This computer-assisted result concerns a restricted case of [Erdős–Gyárfás #64](https://www.erdosproblems.com/64). Two programs check the upper bounds. Lean checks two explicit examples. The exhaustive searches still require independent review.

## Why the thresholds are exact

At pathwidth three the complete bipartite graph K(3,3) suffices. Use one bag per vertex of the second part together with all three vertices of the first part. At width five use the Petersen graph, with an outer pentagon 0 through 4, spokes i to i+5, and inner edges joining labels two apart modulo five. It has no 4-cycle and does have an 8-cycle. An order of width five is 0, 1, 2, 3, 5, 8, 4, 6, 7, 9.

For width six take two copies of the graph on vertices 0 through 24 in [SharpSix.lean](SharpSix.lean). In each copy vertex 13 has degree two and every other vertex has degree three. Join the two copies by the edge from 13 to 38, shifting the second copy by 25. The resulting connected cubic graph has no triangle, 4-cycle or 8-cycle. One 16-cycle runs through

    0, 24, 3, 18, 8, 19, 16, 6, 20, 5, 14, 17, 13, 2, 4, 1, 0.

The displayed graph and its order are checked directly. The bridge cannot lie on a cycle. We found the half by keeping promising cubic prefixes with few missing incidences. That heuristic plays no role in verification. The width-five upper bound forces this graph to have pathwidth exactly six.

## From bags to a finite search

Process vertices in order. Reveal each edge when processing its first endpoint. The live vertices are unprocessed vertices with a processed neighbour. The width is the largest live count after a step. Each processed vertex has its final degree. Live vertices are independent in the revealed graph.

Order vertices by increasing last bag of a path decomposition, breaking ties arbitrarily. Just after processing x every live vertex has appeared by the last bag of x through a processed neighbour and ends no earlier than x. By the interval property that bag contains x and every live vertex. Thus width is at most the pathwidth bound. Conversely use bags consisting of x and the live set just after x. These cover each edge at its first endpoint and each vertex occurs consecutively up to its own step.

## The finite assertion

With processed degrees at least three, width at most w, and no revealed triangle or power-of-two cycle up to B, the following are the last possible positive depths. No such positive prefix ends with zero live vertices. A complete order must therefore reveal a required cycle by completion or one step beyond the listed depth, whichever comes first.

| w | B and last depth | Final keys A / B |
|---|---|---|
| 3 | 4 at depth 1 | 1 / 1 |
| 4 | 4 at depth 2 | 1 / 1 |
| 5 | 8 at depth 9 | 4 / 3 |
| 6 | 16 at depth 18 | 1 / 1 |
| 7 | 16 at depth 19 | 407 / 269 |
| 8 | 16 at depth 24 | 683 / 389 |

The width-eight endpoint in [TriangleEight.lean](TriangleEight.lean) has 24 processed vertices and eight live vertices. It shows why the last depth cannot be shortened. Its unprocessed vertices need not have degree three.

For width four there is also a short direct argument. After the first step the pivot has three or four live neighbours. No two can be joined or share another neighbour. A fresh pivot could use at most one of them and at most one fresh neighbour. A live pivot needs two new neighbours, possible only when the first pivot had three. This leaves two pairs of live vertices attached to opposite ends of an edge. No live pair can be joined without a triangle or square. A fresh pivot can use at most one from each pair, and a live pivot has room for just one new neighbour. Neither can reach degree three.

## Coverage of a step

Start with the empty graph. Choose one live pivot or introduce an unseen pivot. Keep the other live vertices. Add edges from the pivot to an arbitrary subset of those vertices and to f new vertices, for every nonnegative f allowed by the new live count. Require final pivot degree at least three, including all larger degrees. New vertices have degree one. This covers every order by induction since unseen vertices have no previously revealed edge.

Every newly forbidden cycle uses one or two new edges at the pivot. For a prohibited length k, one edge requires an old simple path of length k minus one to the target. Two edges require an old simple path of length k minus two between the targets avoiding the pivot. Both implications reverse by adjoining the new edges. Fresh leaves cannot participate. For k equal to three, the two-edge case is impossible because live vertices are independent.

## Reproduction and checks

Program A, [girth.cpp](girth.cpp), removes reachable endpoints by depth-first search with a visited mask. It starts the remaining length at B minus one or B minus two and tests neighbours at remaining length B minus k plus one. Program B, [audit.cpp](audit.cpp), lists paths from live vertices and records incompatible pairs for each eligible pivot. It tests lengths directly.

A keeps full rows encoded by a live flag and earlier neighbour indices offset by two. B stores vertex and live counts followed by the full edge list with live vertices first. Both reorder vertices using numerical signatures but compare entire keys. Equal keys preserve the graph and live set, which determine all future transitions. Unequal keys can describe isomorphic states, explaining the differing counts. No hash collision can discard a distinct labelled state.

Run **bash run.sh** with GNU C++17, OpenMP, Python 3.10+ and Lean 4.33.1. The driver requires exhaustion and the listed last depths. A completion, capacity limit, or size guard is a failure. The filter test compares 468,972 endpoint decisions with direct path enumeration on all labelled five-vertex graphs and on paths and cycles of orders six through eighteen. Python checks the examples and counts 720 undirected 16-cycles in the cubic graph. The two Lean receipts cover the stated finite predicates only.

### Related work

[MathLab, Theorem 3.1](https://hexagonmath.org/pdf/2612.01080v1) treats pathwidth three. [Hexagon, Theorem 1.1 and §2](https://hexagonmath.org/pdf/2612.04340v1) treats treewidth three and four and describes boundary methods. Our [earlier pathwidth-five draft](https://github.com/Digital-ZEL/open-math-agents/pull/156) allows triangles. Here the extra exclusion changes the sharp bound at five. We make no priority claim.
