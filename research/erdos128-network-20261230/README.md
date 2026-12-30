# Sparse halves for triangle-free networks of C13 blocks

This extends the [forest result](https://github.com/Digital-ZEL/open-math-agents/commit/54a1510f87921fc19aac19ce23388cfb2d6bd02c) to every triangle-free graph of blocks, including odd cycles and complete bipartite graphs. It is a partial result for [Erdős 128](https://www.erdosproblems.com/128). No priority claim.

## Theorem

Take any finite simple triangle-free graph F. At each vertex i place a copy of H, the graph on labels modulo 13 with differences ±1 and ±5. Along each edge of F put a 4-regular bipartite link between the two copies, requiring each row and column to be independent in H. Replace every label in copy i by an independent set of size tᵢ, a positive integer common within that copy. Expand each edge to all pairs between its two groups. This graph is triangle-free, since the three possible distributions of a triangle among blocks are excluded by H, the link condition and F respectively.

For the resulting graph on N vertices, and every spanning subgraph, there is a set of at least floor(N/2) vertices spanning at most N²/50 edges. If F is empty the conclusion is immediate. The proof below also gives fractional mass exactly N/2. The theorem does not pass to arbitrary induced subgraphs by restriction.

## The link certificates

On H take weight 1 at labels 2,5,8,9,11,12 and weight 1/2 at 6. Apply the 52 affine permutations with multipliers 1,5,8,12 and arbitrary shifts. These 52 states each give mass 13/2 and unordered edge cost 3, and each label has mean weight 1/2. In code W is twice the weight.

Each allowed link has 52 edges. With independent uniform states at its ends, the expected cost is 13. The earlier certificate supplies a permutation of states at the second endpoint relative to the first, with mean cost at most 1556/208 = 389/52. For each of eight types, test.py sums the products of the doubled weights on all link edges over all 52 paired states and checks the total is at most 1556. Relabeling either copy permutes the states. Reversing a link inverts the pairing.

The enumeration uses all 39 independent four-sets as rows. Reject any partial column that cannot extend to such a set. At each step keep only rows minimal under column permutations fixing the previous rows. The lexicographically first matrix of each column orbit survives. The checker finds 159 column representatives and reduces them to eight types under independent affine relabelings of the two sides. It verifies the transported certificates directly.

## One coordinated star

Put T = Σ tᵢ, S = Σ tᵢ², E = Σ tᵢ tⱼ over unordered edges of F and dᵢ = Σ tⱼ over neighbors of i. Thus N = 13T. Let P = max tᵢ dᵢ. Choose a center attaining P. Use one uniform state at the center and propagate along its incident links by the checked permutations. Give every vertex outside this star a separate independent uniform state.

The leaves are independent in F. Every edge outside the star therefore has at least one endpoint with an independent state, even when F contains cycles. Each star edge saves at least 13 − 389/52 = 287/52 per unit of multiplicity product. Expected unordered cost is at most

    3S + 13E − (287/52)P.

## Weighted inequality

We prove S ≤ T² − 4E + 2P. Choose a vertex of maximum dᵢ, which may differ from the star center. Let A be its neighborhood, B the complement, and a,b their total multiplicities. Write M for the sum of tᵢ tⱼ over missing A–B pairs. As A is independent, the weight across the cut is ab − M. Summing tᵢ dᵢ over B gives at most ab because dᵢ ≤ a. Consequently 2E ≤ 2ab − M, and 4E ≤ T².

Write S_A and S_B for the respective sums of squares. For i in A, b − dᵢ is the missing neighbor mass in B. Thus

    b S_A = Σ_A tᵢ(tᵢ dᵢ) + Σ_A tᵢ²(b − dᵢ) ≤ a(P+M).

For i in B, 0 ≤ a − dᵢ is at most the missing neighbor mass in A. The same expansion yields a S_B ≤ b(P+M). Multiply the first inequality by a and the second by b, then add to get ab S ≤ (a²+b²)(P+M).

If P+M ≥ ab, use S ≤ a²+b² ≤ (a−b)² + 2(P+M). Otherwise ab is positive. Divide the product bound by ab and use (P+M)/ab < 1 on the (a−b)² term to obtain the same estimate. Using 2E ≤ 2ab − M now gives the claimed inequality. Finally P ≤ E, so

    3S + 13E − (287/52)P
    ≤ 3T² + E + (25/52)P
    ≤ (701/208)T² < (169/50)T² = N²/50.

## Construction and formal scope

Choose a star state minimizing the sum of incident costs, then assign the other blocks successively to minimize the cost on newly fixed links. A link with only one endpoint fixed still has expected cost 13 before scaling, by 4-regularity and fixed state mass. Thus each step preserves or lowers conditional expected cost. There are only 52 choices per step. Round by transferring weight between two fractional vertices toward the smaller weighted neighbor sum until one becomes integral. The linear change is nonpositive and the quadratic correction nonpositive. Drop a final fractional vertex. Deleting edges preserves the guarantee.

SparseHalf.starHalf in Star.lean proves the scalar budget inequality, finite averaging and rounding implication under explicit hypotheses. Its edge cost is directed, twice the unordered cost. Use the actual mean product on each ordered pair as the moment bound. The combinatorial derivation of the hypotheses, enumeration of links and Python constructor are separate from the Lean replay.

## Reproduction

Use Python 3.10 or newer with assertions enabled. Only the standard library is needed.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B sweep.py
    python3 -B network.py <example.json

Input sizes are node multiplicities. A link is [i,j,rows], with 13 integer masks whose bit k indicates adjacency to column k. Indices start at zero. Output numbering orders vertices by node, label, then clone. The constructor builds the full graph, so large multiplicities increase memory use.

In the five-cycle example none of the 52 seeds returns to itself under the supplied permutations. The star construction selects 32 of 65 vertices spanning 45 edges, within the integer limit of 84. The K3,3 example selects 39 of 78 spanning 96 edges, within 121. These are feasible witnesses. No optimality claim. The scalar regression covers every labeled triangle-free graph on one through six vertices with node multiplicities one or two.

Use Lean 4.33.1 and Mathlib in a clean directory for the formal implication.

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Star.olean Star.lean
    leanchecker -v Star
