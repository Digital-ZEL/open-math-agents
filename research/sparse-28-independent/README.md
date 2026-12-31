# A residual sum of 88 at 123 edges

**Theorem.** Suppose a maximal triangle-free graph G has 28 vertices, 123 edges, maximum degree nine and at least sixteen edges on every fourteen vertices. For each degree-nine vertex v, let R(v) be the number of edges outside its closed neighborhood. Then the maximum of R(x) + R(y) over edges xy with both endpoints of degree nine is exactly **88**.

In particular, if no vertex of degree nine has residual 45, there are two adjacent vertices of degree nine with residual 44 each. This is a computer-assisted reduction for [Erdős 128](https://www.erdosproblems.com/128). It eliminates the marked pair (2,1). The pairs (2,2) and (3,1) remain open under these tests.

**Earlier reductions.** Call the degree-nine vertices full. The other f vertices form D. Their deficits, nine minus degree, sum to six. The weight s(v) of a full vertex is the sum of the deficits on its neighbors. Since those neighbors are independent, R(v) = 123 − 81 + s(v) = 42 + s(v).

Maximize (s(x), s(y)) in lexicographic order over oriented full edges. [PR 144](https://github.com/Digital-ZEL/open-math-agents/pull/144) leaves (2,1), (2,2) and (3,1), and proves that each full vertex has a full neighbor. We exclude (2,1) below. In the second case both weights on any edge are at most two. In the third, every neighbor of a weight-three vertex on a full edge has weight at most one, and all other full edges have both weights at most two. Thus the maximum weight sum is four and is attained, proving the theorem.

## Five cases for the light graph

Assume the maximizing pair is (2,1). The weight-two class J is independent. The other full vertices L have weight zero or one. Put j = |J|, n = |L|, a = number of weight-zero vertices, and m = number of edges on L.

By [PR 146](https://github.com/Digital-ZEL/open-math-agents/pull/146) the five rows below exhaust the possibilities. In the five-point case D has six edges and one vertex d of deficit two, with internal degree u. In the six-point case D has nine edges and all deficits are one. Hence G[D] is respectively K₂,₃ or K₃,₃ by equality in Mantel’s theorem.

| f | u | j | a | t | n | m |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | — | 9 | 1 | 0 | 13 | 21 |
| 5 | 2 | 9 | 0 | 5 | 14 | 22 |
| 5 | 3 | 9 | 1 | 4 | 14 | 23 |
| 6 | — | 8 | 0 | 0 | 14 | 28 |
| 5 | 3 | 8 | 0 | 4 | 15 | 30 |

A column is the neighborhood in L of a vertex of J. With f = 5, the t = 7−u full neighbors of d belong to J, have no other neighbor in D and have independent columns of size eight. Each such column dominates L. Indeed, a missed light vertex cannot see d, and a common neighbor required by maximality must be in L since J is independent. With f = 6 take t = 0. The other j−t columns are independent seven-sets because their owners each have two deficient neighbors.

The number of columns containing v in L must be

    w(v) = 8 + [s(v) = 0] − deg_L(v).

Summing gives 2m + 7j + t = 8n + a. Adjacent light vertices cannot occupy the same column. Consequently each light edge vw has deg_L(v) + deg_L(w) ≥ 16−j.

## Extending a seed without the missing edges

Let H be the induced graph on L and J. Given H alone we know how many edges each of its vertices sends to D. Let U be eleven or twelve vertices of H. Write x for the edges inside U, k = 14−|U| and h for the number of edges from U to D. In particular

    h = ∑ (9 − deg_H(v)) over v in U.

We can finish U to a fourteen-set with at most

    x + floor((k h + c) / f) edges,

where c is six for (f,k) = (5,3) and zero otherwise.

**Two vertices.** Choose one part of D with probability proportional to its size, then a uniform pair within that part. Each point has inclusion probability 2/f and the pair contributes no internal edge.

**Three vertices.** For K₃,₃ take a uniformly chosen part. For K₂,₃ take the whole larger part with probability 2/5. Otherwise take the smaller part and one uniform point of the larger part. Each point has inclusion probability 3/5. The expected number of internal edges in the latter mixture is 6/5.

In each case at least one choice costs no more than the expectation, rounded down. Thus it suffices to exhibit U with

    f x + k h + c < 16 f.

This argument is uniform over every possible assignment of the unknown edges to D. For instance x = 6, h = 14 and k = 3 with f = 5 give the bound 15. The calculation with h = 15 gives 16 and is inconclusive. The workflow in bipartite_extension.py also accepts the individual contact counts when available.

## Covering all light graphs

The catalogue program generates the graphs on L for each row, up to isomorphism. It uses no external graph library. Try every sorted degree list in 0 through 9 with sum 2m. Allow only pairs whose degrees sum to at least 16−j and whose degrees are positive. For every initial segment of vertices the demand is at most the sum, over all vertices, of the smaller of its degree and its allowed neighbors in that segment. This just counts incidences into the segment.

At a partial graph, active vertices have unsatisfied degree. To complete one active vertex, choose all its remaining neighbors among active allowed vertices without a common neighbor with it. There is no edge yet between two active vertices. Reject a shortage, and otherwise branch over the required subsets. Vertices of equal prescribed degree with identical neighborhoods so far can be exchanged. At each choice, take an initial segment within each such class. A swap fixes all previous edges and preserves the allowed-pair relation. Each recursive step removes at least one active vertex.

Retain complete graphs admitting an independent eight-set if t is positive, or a seven-set otherwise. An include-or-skip search checks this by removing neighbors when a point is taken. For duplicate removal, degree and neighbor information selects a bucket. Discard a graph only after explicitly matching every vertex by a bijection that preserves adjacency to all earlier matched vertices. A collision in the bucket key cannot identify two different graphs.

The optional nauty cross-check independently generates triangle-free graphs of the given orders and edge counts with maximum degree at most nine, filters on the edge inequality and independent set, and compares the canonical graph lists. In a separate run, 1,358,903,261 graphs before filtering produced the same 223,099 representatives up to isomorphism.

## Two exhaustive checks of the columns

For each light graph, try every choice of the single weight-zero label when a = 1. Otherwise there is none. Keep the column multiset, with repetitions. Any permitted full graph supplies one such assignment.

**Columns first.** Generate independent sets by adding labels in increasing order, requiring domination for size eight. Omit rows of demand zero. A column contains every row of demand j and meets every edge with endpoint demands summing to j. Select the t eight-sets in nondecreasing list order. For the seven-sets pick any row of positive remaining demand, choose all remaining columns containing it in nondecreasing list order, then repeat with the remaining rows. This permits equal columns. Never let a demand go negative or exceed the number of unfilled columns. The sum at two adjacent vertices cannot exceed that number either.

**Rows first.** Store independent seven-sets and dominating independent eight-sets in separate binary trees, indexed by successive membership bits in a fixed vertex order. Put one pointer at the correct root for each column. At a row take all the bit patterns with the required number of ones that follow available branches. Among identical pointers take the ones first, because columns with identical histories and size are interchangeable. The leaves give exactly the chosen masks.

The replay compares the full sets of records, including every light graph, the optional empty label and the sorted masks. It rejects repetitions within either enumeration. For each assignment it reconstructs H and checks the seed by recounting x and h in Python. The tests need only these necessary conditions on H. There is no assumption that every retained assignment extends to G.

## Counts and limits

| Light edges | Light graphs | Assignments | Add two | Add three |
|---:|---:|---:|---:|---:|
| 21 | 1,662 | 16,908 | 0 | 16,908 |
| 22 | 7,422 | 6,615 | 45 | 6,570 |
| 23 | 22,051 | 150,063 | 642 | 149,421 |
| 28 | 11,085 | 48,362 | 1 | 48,361 |
| 30 | 180,879 | 40,590 | 951 | 39,639 |
| **Total** | **223,099** | **262,538** | **1,639** | **260,899** |

Every assignment has an extension of cost at most fifteen. The last two columns count the first successful seed in the search order. An assignment may have many seeds. The counts refer to assignments up to permutation of equal-size columns, with the light labels of the chosen representative fixed.

The contradiction excludes (2,1). At any maximum-sum full edge the two disjoint neighborhoods account for four units of deficit. The ten vertices outside them carry exactly two units. The eight minimizing degree/residual pairs and the 29 cuts in the earlier results are unchanged. Order 28 and the general conjecture remain open here.

**Verification.** Lean 4.33.1 checks the four arithmetic implications giving an extension, a boundary example, the degree inequality, the five numerical cases and the final arithmetic implication. The graph arguments and the enumeration are external to Lean. See [replay instructions](FORMAT.md) for the full search and sample checks. This is partial research with no prize claim.
