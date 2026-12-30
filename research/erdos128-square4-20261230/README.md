# Sparse halves from a largest block and its neighbors

A partial result for [Erdős 128](https://www.erdosproblems.com/128). The [previous largest-block result](https://github.com/Digital-ZEL/open-math-agents/commit/3ad5fda253ab2336db861a86d156dc7e0f5b709b) left four equal blocks open in its mass test. The argument here uses a single block and weighted Mantel. No link enumeration is needed in the new range. No priority claim.

## Theorem

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

Assume a largest block has an independent set of neighbors in the graph of blocks. In particular this holds if the graph of blocks is triangle-free. Let a be the largest block's share of the N vertices. Suppose all groups have size at least (1−ε) times their own block mean, with 0 ≤ ε ≤ 1. Then there is a set of floor(N/2) vertices inducing at most N²/50 edges whenever

    (26 + 65ε²/4) [1/8 + 2(a−1/4)²] ≤ 169/50.

This covers every legal link size and remains true under arbitrary edge deletion. Some sufficient ranges are below. The endpoints are inclusive.

|Largest block share|Minimum group size as a fraction of block mean|
|---|---:|
|20% to 30%|100%|
|20.1% to 29.9%|95.1%|
|21% to 29%|85.1%|
|22% to 28%|80%|
|24% to 26%|75.3%|
|25%|75%|

In particular, four equal blocks with a triangle-free block graph satisfy the last row. In that case two nonadjacent blocks already form a half. Combining the second row with the previous theorem for shares at most 21% raises the cap to 29.9% under the previous 174/175 minimum and triangle-free block graph. For equal groups within each block the combined cap is 30%.

## Cost of a proportional selection

Put T = N/13, the sum of block means. Select the same fraction of every group within a block, allowing different fractions across blocks. Treat selected amounts as real weights. Each undirected label edge costs the product of the weights at its ends. For any collection of blocks let Q be the sum of selected means. We claim its internal cost, including links within the collection, is at most

    c Q²,    c = 26 + 65ε²/4.

For block i split each selected weight into a common minimum tᵢ and an excess. Write U = Σtᵢ and R = Q−U ≤ εQ. Core cost is at most 26U² by the 26 internal edges and at most 52 label edges per block pair. Indeed any five labels contain an edge of H as verified by test.py, so each row and column of a link has at most four entries. Each excess unit sees at most 4U core weight including its own block. Total excess weight is 13R. The excess-only cost is at most (13R)²/4 by weighted Mantel on the triangle-free label graph. Thus total cost is at most

    26U² + 52UR + 169R²/4 = 26Q² + 65R²/4.

For weighted Mantel let the vertex weights wᵢ sum to W and the edge products sum to E. Neighbor weight sums dᵢ satisfy dᵢ+dⱼ ≤ W across edges. Summing against edge products gives Σwᵢdᵢ² ≤ WE, so (2E)² ≤ W²E by Cauchy.

## Choosing the half

Fix the largest block as anchor. Write b for the share in its neighboring blocks.

* If b < 1/2, take the anchor in full and fill the remainder proportionally from all other nonneighbors. This is feasible since a ≤ 30% by the hypothesis and the total nonneighbor share including the anchor exceeds half. There are no links between these two pieces. Their selected means are aT and (1/2−a)T.
* If b ≥ 1/2, take fraction 1/(2b) of every neighboring block. These blocks have no links to one another. Divide their selected means by T and call the resulting shares uᵢ. They sum to 1/2 with maximum m ≤ a. If m ≤ 1/4 then Σuᵢ² ≤ 1/8. Otherwise Σuᵢ² ≤ m²+(1/2−m)² ≤ a²+(1/2−a)² by monotonicity above 1/4.

Thus in both cases the cost is at most c T² [1/8 + 2(a−1/4)²] ≤ N²/50. For odd N the fractional mass is still exactly N/2.

## Rounding and verification

Transfer mass between two fractional group counts toward the one with the smaller selected neighbor sum, stopping at the first integer boundary. The linear change in cost is nonpositive. If the groups are adjacent the quadratic change is minus the square of the transfer. Drop any last fractional part. The counts are feasible and can be realized by arbitrary vertices in each group.

Anchor.lean reuses the earlier fractional rounding proof. Its anchorHalf theorem checks the scalar transfer and rounding on the expanded graph, conditional on the stated weight, cost and piece bounds. Substitute aT for its parameter a, |a−1/4| for d, and the sum of squared selected means of the pieces for s. Each vertex receives the fraction assigned to its block. Lean counts both edge directions. The proportional selection, cost lemma and block argument are written proofs.

Run Python 3.10+ with assertions enabled. The input uses lists of 13 positive integer group sizes. Each nonempty link gives its two distinct zero-based block indices and 13 row masks with bit j denoting column j. Supply each link once. The constructor checks the label graph and uses the first largest block. Outside the sufficient range a directly checked witness may still succeed.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B anchor.py < example.json

The four-cycle example uses 52 label edges per link. It selects 104 of 208 vertices with 780 induced edges against an integer limit of 865. Tests include four distributions on each of the 41 labeled triangle-free block graphs of order four, cycle links of sizes 34–52, odd totals and invalid inputs.

With Lean 4.33.1 and Mathlib available run

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Anchor.olean Anchor.lean
    leanchecker -v Anchor
