# Sparse halves by choosing among the largest blocks

This computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128) extends the [one-fifth theorem](https://github.com/Digital-ZEL/open-math-agents/commit/afc3badc4fc3491a4c3931eab9ed38dbf3450cb8). All legal link sizes remain allowed. No priority claim.

## Theorem

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

Suppose the graph of blocks is triangle-free and every group has size at least 174/175 of its block mean. There is a set of floor(N/2) vertices inducing at most N²/50 edges if either condition holds.

* Every block contains at most 21% of the vertices.
* One block contains between 21% and 50% inclusive, and each other block contains at most 4.5%.

More generally the mass test below suffices. Arbitrary edge deletions preserve the conclusion. The two conditions leave other size distributions open.

## Centering the selections

For each block let t be its smallest group size and r = q − t. Write the sizes as mᵢ = t + hᵢ with Σhᵢ = 13r. Use 52 states obtained by applying the affine maps with multiplier 1,5,8,12 and arbitrary shift to the following doubled vector W. Give 2 to labels 2,5,8,9,11,12, give 1 to label 6 and zero elsewhere. Put Z = W − 1 coordinatewise. Each state has ΣZ = 0 and occurs with its negative. Select amount

    (mᵢ + t Zᵢ) / 2

from group i. Every state selects exactly half the block and respects all capacities. Under uniform states, each label has expected selection mᵢ/2.

The mean internal cost is at most

    3t² + 13tr + (169/16)r² = 3q² + 7qr + (9/16)r².

Indeed the uniform core has unordered cost 3t² in every state. The mixed terms sum in expectation to 13tr by degree four. The excess contributes at most (Σhᵢ)²/16 by Mantel applied to the excess blow-up, with each endpoint given weight 1/2.

For two blocks use t,r and u,v respectively. With independent states and L link edges of maximum degree d the mean link cost is at most

    [Ltu + 13d(tv + ru) + 169rv] / 4.

Only zero first moments of the centered vectors are needed within each block for the internal estimate. Thus a state paired equiprobably with its negative works too.

## Expected saving on a link

Normalize the means by T = Σqᵢ, so they now sum to one. Scale all sizes likewise until the final rounding. Choose a center uniformly among the k largest blocks, breaking size ties in advance. Give it a uniform centered state z. For each neighbor choose a centered state y minimizing zᵀAy for that oriented link matrix A. Break ties so the response to −z is −y. Other blocks take independent uniform states. Every block has zero mean centered state. Since the leaves are independent in the block graph, every link outside the star has independent endpoint states conditional on the choice of center.

For L ones in A let c(z) = max_y |zᵀAy| and let c̄ be its uniform mean. On a star link the expected core cost per unit product is (L−c̄)/4. Off the star it is L/4. Let p be the probability that the link is incident to the center. In each orientation the contribution to the saving relative to 13, using the same p before mixing orientations, is (52−L)/4 + p c̄/4.

For L ≥ 48 the enumeration below gives D = 52L−52c̄ ≤ 1564 in both directions, so this saving is at least (285/52)p by checking p = 0 and 1. For smaller L use the following certificate from the one-fifth theorem.

### Up to 47 edges

Let B be symmetric circulant with first row (76,−32,5,5,8,−32,8,8,−32,8,5,5,−32). It has zero row sums and is invariant under the affine maps above. For every real vector b,

    ‖Bb‖₁ ≤ 312 max_y |yᵀb|.

Indeed take a sign vector attaining the norm by duality. For each sign vector w, Bw is a nonnegative combination of centered states of total coefficient at most 312. The first array in dual.json supplies these combinations for the 98 lexicographically minimal representatives of positive sets of sizes 1 through 6 under affine maps. Constant signs give zero. Negatives and affine maps permute states.

Write Sⱼ for the row indices incident to column j and Rᵢ for the column indices incident to row i. A flag (S,i) consists of any independent set and a distinguished label, possibly outside S. Use lexicographically minimal orbit representatives. The second array in dual.json, scaled by 10⁻⁶, gives two functions α, β on the 50 flag types, then 52 coefficients λ(S,z) for each of eight set representatives, then a₀,a₁,b₀,b₁. Set u(S,i) = Σ_z λ(S,z) zᵢ averaged over the stabilizer of S, and transport equivariantly to other sets. This is well-defined since averaging makes it stabilizer invariant. In particular u(S,·) remains a linear combination of the states with coefficients in [−1,1], since the maps permute states.

The checker verifies for every compatible pair of flags (i ∈ S iff j ∈ R)

    u(S,i) Σ_{k∈R} B[j,k] ≥ α(S,i) + β(R,j),

and Σᵢ α(S,i) ≥ a₁|S| − a₀, with the analogous bound for β and b. For each output coordinate j of BAᵀz, use the coefficients representing u(Sⱼ,·) to minorize the sum of absolute values over z. Summing gives

    312 Σ_z c(z) ≥ Σ_z ‖BAᵀz‖₁
       ≥ Σ_{j,i} u(Sⱼ,i) Σ_{k∈Rᵢ} B[j,k]
       ≥ (a₁+b₁)L − 13(a₀+b₀).

Substitute the resulting affine lower bound for c̄ into the saving inequality for fixed p. The checker verifies both endpoints L = 0 and L = 47 exactly. At 47 the lower bound is 19231165803/2704000000, exceeding 7. At 0 use −12721023377/1248000000. The numerical optimization used to find the certificate is unnecessary for replay.

### At least 48 edges

Each side has degree deficits from four summing to 52−L. Translate one deficit to zero if present and distribute the rest with repetition. Canonicalize degree sequences on each side independently by taking their affine maxima. For each ordered pair of representatives audit.cpp searches independent row masks of the required sizes. Each column prefix must extend to an independent mask of its required size. The mask intersection implements exactly this necessary condition and at depth 13 enforces the complete column constraints. Retain the lexicographically least matrix under the two degree stabilizers. Rejecting a first row reducible by the column stabilizer is already implied by this rule. Thus every orbit contributes once. The score uses 26 opposite pairs on each side and signed byte sums of magnitude at most 52.

|L|Ordered types|Maximum D|D > 1546|D > 1552|
|---|---:|---:|---:|---:|
|48|38,294,005|1556|22|6|
|49|1,261,373|1564|30|21|
|50|29,824|1564|8|4|
|51|443|1544|0|0|
|52|8|1476|0|0|

The high files give D, peak and 13 row masks. Python recomputes every listed exception directly and checks against the histogram. All have peak at least 31. The 31 cases above 1552 violate the previous sufficient score bound only.

## Mass test

For any p in [0,1] let

    G(p) = (174/175)² min{13 − p·12721023377/(4·1248000000),
                           5/4 + p·19231165803/(4·2704000000),
                           (285/52)p}.

These terms use the two endpoints of the affine sparse bound and the dense bound respectively. The minimum is nonnegative. For means Q = t+r, U = u+v, expansion with maximum degree four bounds expected link cost by

    [13−G(p)]QU + (117/4)rv.

Indeed the core saving multiplies tu ≥ (174/175)²QU. All other terms are unchanged because the state at every block has zero centered mean. Since r ≤ Q/175 and v ≤ U/175, total excess over the bracketed terms is at most 117/(16·175²) < 1/4000 by weighted Mantel. Likewise the internal cost is at most 3.0401s for s = Σqᵢ².

Write h for the combined share of the k largest blocks. Put

    R² = max{(13−G(1/k))²/13, 13−G(2/k)}

with only the first term for k = 1. Give a block of share q weight Rq if among the k largest, √13 q otherwise. Each link's bracketed term times QU is bounded by the product of endpoint weights, by considering whether zero, one or two endpoints belong to the k largest. The sum of products is at most a quarter of the square of total weight. Indeed for arbitrary nonnegative weights w, adjacent weighted degrees sum to at most total weight W by triangle-freeness. Summing against edge products gives Σwᵢdᵢ² ≤ WE where E is the edge product sum. Cauchy gives (2E)² ≤ W Σwᵢdᵢ², proving the claim.

It therefore suffices that for some k

    3.0401s + (Rh + √13(1−h))²/4 + 1/4000 ≤ 169/50.

The checker tests all k by moving the radical term to one side, checking the sign before squaring, and comparing exact fractions. This only checks the mass hypothesis. The input graph must separately meet the theorem's structural assumptions.

## Two explicit ranges

For the 21% cap there must be at least five blocks. Take k = 5. Exact substitution gives R² ≤ 13−4·0.4846. Convexity of the square bounds the middle term by 13/4−0.4846h. Let t now denote the fifth largest share. For a top-five share q, (0.21−q)(q−t) ≥ 0 gives q² ≤ (0.21+t)q−0.21t. For others q² ≤ tq. Summing gives s ≤ 0.21h−0.05t, and h ≤ 0.84+t. The first implication in Five.lean finishes.

For the second range take k = 1 and let x be the largest share. Since G(1) ≥ 2.98 the middle term is at most (13−2.98x)²/52. Here s ≤ x²+0.045(1−x), so the second implication in Five.lean finishes. Restoring scale multiplies expected cost by T² and N = 13T.

## Construction and replay

The code maximizes actual reduction from the independent expectation over all eligible centers and seeds. The maximum is at least the weighted average above. Conditional minimization fixes the pair orientation, then the independent states one at a time, charging edges to unfixed neighbors at their mean. The final amounts are half-integers in original units. Between two fractional groups transfer half a unit toward the lower selected neighbor sum. The linear change is nonpositive and the quadratic correction is nonpositive. Drop a last fractional half if present.

Use Python 3.10+ with assertions enabled. The example has five blocks with shares 21%, 21%, 21%, 21% and 16% at the group size boundary and six links of sizes 42 through 47. Links are endpoint indices followed by 13 row masks with bit j indicating column j. The constructor returns selected counts by group, here 113750 of 227500 vertices with 658716599 edges against a limit of 1035125000.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B certificate.py < example.json
    python3 -B adaptive.py < example.json

To repeat the full enumeration use GCC with OpenMP on a 64-bit Linux target in a fresh directory. Thread order can permute the high files.

    mkdir replay
    cp audit.cpp run-all.sh replay/
    (cd replay && bash run-all.sh)
    for f in high*.txt freq*.txt; do diff <(sort "$f") <(sort "replay/$f") || exit 1; done

With Lean 4.33.1 and Mathlib available use the following. Only the pair of final scalar implications is formalized here. The combinatorial proof, exact dual checks, enumeration and constructor are separate.

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Five.olean Five.lean
    leanchecker -v Five
