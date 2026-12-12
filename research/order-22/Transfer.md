# From a cut to a sparse half on 22 vertices

**Digital-ZEL · Research note · December 12, 2026**

A **cut** splits the vertices of a graph into two colors. Its loss is the number of edges whose endpoints receive the same color. A **sparse half** here means a set of 11 vertices spanning at most nine edges. That is the threshold in [Erdős 128](https://www.erdosproblems.com/128) at order 22, since 22²/50 = 9.68.

## Results established in Lean

| Theorem | Hypotheses beyond triangle-freeness and order 22 | Conclusion |
|---|---|---|
| Rings22.lowVertex | Edge-maximal on the given vertices, maximum degree at most seven, some degree at most three | A cut losing at most 17 edges |
| SparseHalf.transfer | A cut losing at most 17 edges exists | A sparse half exists |
| SparseHalf.nine_to_half | Some nine vertices span at most one edge | A sparse half exists |
| SparseHalf.high_degree | Some vertex has at least nine neighbors in the given set | A sparse half exists |
| sparse_of_low_vertex | The hypotheses of Rings22.lowVertex | A sparse half exists |

The first theorem closes the previously paper-only degree-three case. The second connects a finite subproblem used in the [Erdős 23](https://www.erdosproblems.com/23) research to a different extremal graph question. It works for any graph type and a specified set of 22 vertices. Its hypothesis explicitly requires a cut. No novelty claim is made.

The Lean files count ordered adjacent pairs in the cut, so the input bound is 34. The sparse-half conclusion uses ordinary undirected edges. The degree-three formalization represents the 22 vertices as a subset of a 25-element type and requires any other vertices to be isolated, following the parent problem. The standalone code and checks use Mathlib alone.

## Proof of the transfer

Suppose a triangle-free graph has the stated cut but no sparse half. Write A for its smaller color class and B for its larger one. Let p and q be their internal edge counts, so p + q ≤ 17. Every 11-set contains at least ten edges.

### Lower bounds for larger sets

* **12 vertices require 12 edges.** A set with fewer would still have at least ten edges, and hence a vertex of degree at least two. Deleting it leaves at most nine edges. In the equality case every vertex has degree two, by deletion and the degree sum.
* **13 vertices require 16 edges.** Deleting a vertex of degree at least two first forces at least 14 edges. The degree sum then guarantees a vertex of degree at least three, forcing at least 15. With exactly 15 edges no vertex has degree greater than three, and at least four have degree three. Two of those must be nonadjacent by triangle-freeness. Deleting them removes six edges and leaves only nine on 11 vertices.
* **14 vertices require at least 18 edges.** Even the weaker 15-edge lower bound on 13 vertices guarantees a vertex of degree at least three in the 14-set. Delete it and use the 13-vertex bound. Any larger set contains a 14-set.

Thus B has at most 13 vertices. A split into two groups of 11 would require at least 20 uncut edges.

### The 9–13 split and the direct nine-set criterion

Here q ≥ 16, so p ≤ 1. This part only uses the existence of nine vertices A spanning at most one edge. Call an outside vertex low if it has at most four neighbors in A. Two nonadjacent low vertices together with A would span at most 1 + 4 + 4 = 9 edges. Hence low vertices form a clique and there are at most two. At least 11 outside vertices therefore have five or more neighbors in A. Any two have a common neighbor in A, so triangle-freeness makes them independent. This proves the direct criterion as well. Nine neighbors of a single vertex are an example of such an A.

### The 10–12 split

Here q ≥ 12 and p ≤ 5. Adding any vertex of B to A must produce at least ten edges. Thus each vertex of B has at least five neighbors in A. For an edge inside B the endpoints have disjoint neighborhoods in A. They must each have exactly five neighbors there and the two neighborhoods partition A. Consequently p = 5, q = 12, and every vertex of B has degree two within B.

Choose a vertex b in B and let T be its five neighbors in A. The set T is independent. For each edge of B, the numbers of neighbors of its endpoints in T add to five. Exactly one endpoint has at most two neighbors in T. These endpoints form an independent set L. Counting each of the 12 edges of B at its endpoint in L gives 2|L| = 12. Both neighbors of b in B lie in L and have no neighbors in T. Thus T together with L gives 11 vertices and at most 4 × 2 = 8 edges. This last contradiction proves the transfer.

## How the degree-three case closes

In a maximal triangle-free graph every missing edge has a common neighbor at its endpoints. From a vertex of degree at most three and maximum graph degree at most seven, the two-step reach bound is 1 + 3 × 7 = 22. Equality forces three distinct groups of six independent vertices outside the root and its three neighbors.

Trying both colors for a center gives a bound on how many vertices in each group fail to have three neighbors in each of the other groups. At most two can fail. Fix a balanced vertex. Its two triples of neighbors have no edges between them, and the two complementary triples have at most two edges between them. The proof of Rings22.alignment eliminates the mixed overlap pattern by showing it would require at least three such edges. One of the two center orientations then costs at most 17 in total. LowVertex.lean includes the entire proof, including the reduction from maximality to the three groups.

## What remains open in our Lean work

For the 17-edge cut at order 22, [Rings22.reduce22](cuts/high/Reduction22.lean) leaves the maximum-degree 6–7 case with minimum degree at least four, and the maximum-degree 8–10 case. These are covered by external computations in [the cut search](cuts/). Those computations still require formal coverage proofs.

For the sparse-half target, Rings22.reduceHalf narrows the formal obligation to maximal triangle-free graphs of maximum degree **6, 7 or 8** in which every nine-set spans at least two edges. At maximum degree 6 or 7 the minimum degree must be at least four. At degree eight every vertex outside an independent eight-set must see at least two members of it. The statement Rings22.HalfRemaining is a premise. Neither general Erdős question has been settled here.

## Reproduction

The [standalone Lean modules and replay script](criteria/) include CutToHalf.lean, Low.lean, LowVertex.lean, and Verify.lean. The [degree-six argument](degree-six/) also has a direct proof with external certificates.
