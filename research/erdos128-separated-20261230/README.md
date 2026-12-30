# Sparse halves from two separated collections of blocks

A corollary of the [anchor argument](https://github.com/Digital-ZEL/open-math-agents/commit/efeb23d04dd9bef66963844422a3de2053b4c8bd) for [Erdős 128](https://www.erdosproblems.com/128). This includes three equal blocks for every legal link size when the block graph is triangle-free. The Lean module is reused unchanged. No priority claim.

## Theorem

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

Take two disjoint collections of blocks with no links between the collections. Links within each collection are allowed. Their shares of all N vertices are u and v. Suppose each group has size at least (1−ε) times its block mean, with 0 ≤ ε ≤ 1. If there are 0 ≤ a ≤ u and 0 ≤ b ≤ v with

    a + b = 1/2,    (26 + 65ε²/4)(a²+b²) ≤ 169/50,

then some floor(N/2) vertices induce at most N²/50 edges. No condition on the block graph beyond separation is needed for this statement. The label graph must remain triangle-free.

* Two nonadjacent blocks of share at least 25% each suffice at a 75% minimum group size. Take a = b = 1/4. In particular this holds for three or four equal blocks if the block graph is triangle-free, since at least one pair is nonadjacent.
* For three blocks with triangle-free block graph, suppose the smallest share is at least 20.1% and the largest at most 50%. Any nonadjacent pair has combined share at least half. It can therefore supply a and b between 0.201 and 0.299, so a 95.1% minimum suffices. With uniform groups inside each block the smallest share can be 20%.
* The argument also works for larger networks where each collection consists of several small blocks. The sample with seven blocks in the tests includes links inside both collections.

## Cost of a proportional selection

Put T = N/13, the sum of block means. Select the same fraction of every group within a block, allowing different fractions across blocks. Treat selected amounts as real weights. Each undirected label edge costs the product of the weights at its ends. For any collection of blocks let Q be the sum of selected means. We claim its internal cost, including links within the collection, is at most

    c Q²,    c = 26 + 65ε²/4.

For block i split each selected weight into a common minimum tᵢ and an excess. Write U = Σtᵢ and R = Q−U ≤ εQ. Core cost is at most 26U² by the 26 internal edges and at most 52 label edges per block pair. Indeed any five labels contain an edge of H as verified by test.py, so each row and column of a link has at most four entries. Each excess unit sees at most 4U core weight including its own block. Total excess weight is 13R. The excess-only cost is at most (13R)²/4 by weighted Mantel on the triangle-free label graph. Thus total cost is at most

    26U² + 52UR + 169R²/4 = 26Q² + 65R²/4.

For weighted Mantel let the vertex weights wᵢ sum to W and the edge products sum to E. Neighbor weight sums dᵢ satisfy dᵢ+dⱼ ≤ W across edges. Summing against edge products gives Σwᵢdᵢ² ≤ WE, so (2E)² ≤ W²E by Cauchy.

Take the fraction a/u of every group on the first side and b/v on the second, and zero elsewhere. Both sides must have positive capacity by the numerical hypothesis. Their costs add by separation. The preceding bound gives at most c(a²+b²)T² ≤ N²/50 and total mass N/2.

## Rounding and verification

Transfer mass between two fractional group counts toward the one with the smaller selected neighbor sum, stopping at the first integer boundary. The linear change in cost is nonpositive. If the groups are adjacent the quadratic change is minus the square of the transfer. Drop any last fractional part. The counts are feasible and can be realized by arbitrary vertices in each group.

Anchor.lean reuses the earlier fractional rounding proof. Its anchorHalf theorem checks the scalar transfer and rounding on the expanded graph, conditional on the stated weight, cost and piece bounds. Substitute aT for its parameter a, |a−1/4| for d, and the (a²+b²)T² for s. Each vertex receives the fraction assigned to its block. Lean counts both edge directions. The proportional selection, cost lemma and block argument are written proofs.

## Reproduction

Run Python 3.10+ with assertions enabled. Use the same block and link format as in the anchor paper. Each block is a list of 13 positive integer sizes. Each link contains two distinct zero-based block indices and a list of 13 bit masks, with bit j denoting column j.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B separate.py < example.json

The program tries each singleton first side unless a nonempty list of block indices is supplied as the optional field `side`. It takes every compatible remaining block for the second side. For each candidate it chooses a closest to 1/4 in the feasible interval, minimizing the sum of squares. This is not an exhaustive search over collections. An inconclusive result makes no claim of impossibility.

The three-block example is a path of 52-edge links on 156 vertices after expansion. The two end blocks supply 78 vertices with 416 induced edges after rounding, below the limit of 486. Tests cover all seven triangle-free graphs on three labeled blocks, permutations of three size distributions, an odd total and rejection controls.

With Lean 4.33.1 and Mathlib available run

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Anchor.olean Anchor.lean
    leanchecker -v Anchor
