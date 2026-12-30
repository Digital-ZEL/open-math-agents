# Sparse halves in forests of densely linked C13 blocks

A computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). No priority claim.

## Theorem

Let H have vertices modulo 13 and edges of difference ±1 or ±5. Start with a finite forest. Put a copy of H at each node. For each forest edge, join the corresponding copies by any 4-regular bipartite graph for which the union is triangle-free. Replace each label at node u by an independent set of size tᵤ, where each node chooses its own positive integer. Replace edges by complete bipartite graphs between the corresponding groups.

Every resulting graph and every spanning subgraph on the same N vertices has a set of at least floor(N/2) vertices spanning at most N²/50 edges. The forest condition rules out triangles using three blocks. The empty case is immediate.

## Proof

On one copy of H, give weight 1 to labels 2,5,8,9,11,12 and weight 1/2 to label 6. Give zero to the rest. Apply each of the 52 affine permutations with multiplier 1,5,8,12 and arbitrary shift. Each state has mass 13/2 and unordered edge cost 3. The program stores twice the weights as W.

For a link, a triangle is absent precisely when every row and column of its adjacency matrix is an independent four-set of H. There are 39 such sets. Enumerate rows in label order, rejecting column prefixes that do not extend to any such set. Among columns related by a permutation fixing all previously chosen row masks, retain the smallest possible image of the current mask. This preserves the lexicographically least member of every column orbit. The 159 representatives reduce to eight types under independent affine relabelings of rows and columns, keeping the two sides ordered. The checker repeats the enumeration and requires exact agreement with the list in perms.json.

For each type the file gives a bijection π on the 52 states. For row masks r, the checker verifies

    sum over k and linked labels i,j of W[k][i] W[π(k)][j] ≤ 1556.

This is an integer certificate. No optimality of the bijection is needed. Relabeling either block permutes the states, so the certificate transports to every link. Reversing a link uses the inverse bijection.

Root each tree. Use the same uniform seed k from 0 through 51 at every root and propagate along the unique paths using the link bijections. Every block sees all 52 states exactly once. The mean link cost is at most 1556/(4 × 52) = 389/52 before multiplying by the two multiplicities. A single seed fixes every block, even with branching. No independence assumption is needed.

Let T be the sum of the multiplicities, so N = 13T, and let B be the sum of tᵤ tᵥ over forest edges. Bipartition the forest. The product of the two part sums bounds B from above, hence B ≤ T²/4. The mean unordered cost is at most

    3 Σ tᵤ² + (389/52) B
    ≤ 3 T² + (389/52 − 6) B
    ≤ (701/208) T² < (169/50) T² = N²/50.

The first inequality uses Σ tᵤ² + 2B ≤ T². Choose the least-cost seed. To round, transfer mass between fractional vertices toward the one with lower weighted neighbor sum until a weight hits zero or one. The linear cost change is nonpositive and the quadratic change is zero or negative. Drop the final fractional weight if one remains. Deleting edges cannot increase the cost of the selected set.

SparseHalf.meanHalf in Average.lean proves the finite averaging and rounding implication for a nonempty finite family, given the box, mass, edge moment and total budget hypotheses. Take cost i j to be the actual mean product over seeds. Lean sums directed edges, twice the unordered cost. Enumeration, bijection checks and the forest estimate are separate from Lean.

## Comparison with the previous criterion

For two copies with unit multiplicities, each link contains 52 edges. The [earlier sparse-cut criterion](https://github.com/Digital-ZEL/open-math-agents/commit/7b4607c1dc6074fc798a14797f287a56cd560c31) allows at most six for that partition. Seven of the eight types also defeat every alternative partition, even after uniform expansion of both copies by the same factor.

First, enumerating all endomorphisms of H gives exactly the 52 affine automorphisms. For a map from a pair into H, normalize the first restriction to the identity and check the 52 choices for the other. Only one link type admits a map. A uniform expansion preserves each obstruction by taking one representative per label.

Second, write f(i) for the smallest edge boundary of an i-set in H. A cut taking i and j vertices from the copies has boundary at least f(i)+f(j)+4|i−j| by regularity. The checker enumerates all subsets and sizes, obtaining at least s(26−s)/9 for s=i+j. For a uniform expansion of factor t choose one representative independently per group. The sampled side size S has mean μ=s/t for a cut of size s in the expansion, and variance at most μ(26−μ)/26 by Cauchy-Schwarz. The expected sampled boundary equals the actual boundary divided by t². Consequently every cut in the expansion has boundary at least (25/234)s(N−s), strictly above (2/25)s(N−s) for a proper nonempty cut.

Finally, suppose the older test uses labeled blocks of sizes aᵢ and a remainder of size b. Let X count edges between blocks, Y edges from blocks to remainder and Z edges within the remainder. The old charge must be at most 2N². Regularity gives Y+2Z=8tb. Therefore

    2 Σ aᵢ² + 100X + 50Y + 25Z
    ≥ 2 Σ aᵢ² + 25(2X+Y) + 100tb
    ≥ 2N(N−b) + 100tb.

Here 2X+Y sums the block boundaries. Since N=26t, this exceeds 2N² if b>0. With b=0 and multiple nonempty blocks the strict cut inequality applies. The only remaining possibility is a single block, already ruled out for seven types.

## Reproduction

Use Python 3.10 or newer with assertions enabled. Only the standard library is needed.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B forest.py <example.json
    python3 -B optimum.py

Input sizes are the node multiplicities. Each link is [u,v,rows] with zero-based node indices and 13 integer masks, where bit j of row i indicates an edge from label i at u to label j at v. The constructor builds the full graph. Its output subset also works after any edge deletions. Cycles and invalid masks are rejected. Vertices are numbered by node, then label, then clone.

The 26-vertex example has 104 edges. The constructor selects 13 vertices spanning ten edges. A separate exhaustive check covers all 10,400,600 subsets of size 13, skipping further contributions once the current best cannot improve. It confirms the optimum of ten for this example.

For Lean 4.33.1 and Mathlib in a clean directory, run

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Average.olean Average.lean
    leanchecker -v Average
