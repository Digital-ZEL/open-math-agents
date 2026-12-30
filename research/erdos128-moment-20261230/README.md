# Sparse halves with all legal link sizes under a block size cap

A computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). The [previous argument](https://github.com/Digital-ZEL/open-math-agents/commit/438d3068a369f4b973204e118aff3684dd74b45f) allowed arbitrary block sizes but excluded some links with 34–47 edges. Here all legal links are allowed under a different size hypothesis. No priority claim.

## Theorem

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

Suppose the graph of blocks is triangle-free, each block contains at most one fifth of the N vertices and every group has size at least 174/175 of its block mean. Then some floor(N/2) vertices induce at most N²/50 edges. This includes any number of equally large blocks from five onward. The conclusion persists under arbitrary edge deletion.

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

Normalize the means by T = Σqᵢ, so they now sum to one. Scale all sizes likewise until the final rounding. Choose a center with probabilities qᵢ. Give it a uniform centered state z. For each neighbor choose a centered state y minimizing zᵀAy for that oriented link matrix A. Break ties so the response to −z is −y. Other blocks take independent uniform states. Every block has zero mean centered state. Since the leaves are independent in the block graph, every link outside the star has independent endpoint states conditional on the choice of center.

For L ones in A let c(z) = max_y |zᵀAy| and let c̄ be its uniform mean. On a star link the expected core cost per unit product is (L−c̄)/4. Off the star it is L/4. For an edge ij write h = qᵢ+qⱼ ≤ 2/5, the probability of lying on the star. We claim a saving of at least (39/8)h relative to 13. It suffices in each orientation to prove

    (52−L)/4 + h c̄/4 ≥ (39/8)h.

Indeed the two possible orientations then give the same lower bound after mixing. By affinity check h = 0 and 2/5. The former is immediate. For L ≥ 48 the enumeration below gives D = 52L−52c̄ ≤ 1564, so even at h = 1 the saving exceeds 39/8. For smaller links use the following rational certificate.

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

Substitute the resulting affine lower bound for c̄ into the saving inequality at h = 2/5. The checker verifies both endpoints L = 0 and L = 47 exactly. At 47 the lower bound is 19231165803/2704000000, exceeding 7. At 0 the bound may be negative but suffices. The numerical optimization used to find the certificate is unnecessary for replay.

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

## Second moment of neighbor mass

Write dᵢ for the sum of neighboring means, s = Σqᵢ² ≤ 1/5, e = Σ_{ij edge} qᵢqⱼ and p = Σ_{ij edge} qᵢqⱼ(qᵢ+qⱼ) = Σqᵢ²dᵢ. Triangle-freeness gives dᵢ+dⱼ ≤ 1 across an edge. Hence Σqᵢdᵢ² ≤ e by summing over edges. Since Σqᵢdᵢ = 2e,

    0 ≤ Σqᵢ(1−2dᵢ)² ≤ 1−4e = δ.

With uᵢ = 1/5−qᵢ and vᵢ = 1−2dᵢ use −uᵢvᵢ ≤ uᵢ² + vᵢ²/4 and uᵢ² ≤ uᵢ/5. Thus

    s−2p = δ/5 − Σqᵢuᵢvᵢ ≤ δ/5 + (1/5−s)/5 + δ/4.

For two blocks of means Q = t+r and U = u+v the expected link cost is at most 13QU + (117/4)rv − (39/8)h tu, by expanding with maximum degree four. Put k = 175. The minima satisfy t ≥ (1−1/k)Q and similarly for u. As e ≤ 1/4 and p ≤ (2/5)e ≤ 1/10, the total error relative to 3s + 13e − (39/8)p is at most

    (7/k + 9/(16k²))/5 + 117/(16k²) + (2/k)(39/8)/10
       = 8461/612500 < 141/10000.

Moment.lean checks that the bounds on s, e and s−2p imply

    3s + 13e − (39/8)p + 141/10000 < 169/50.

Rescaling multiplies cost by T² and N = 13T. This proves the desired expected bound before rounding.

## Construction and replay

The code maximizes actual reduction from the independent expectation over all eligible centers and seeds. The maximum is at least the weighted average above. Conditional minimization fixes the pair orientation, then the independent states one at a time, charging edges to unfixed neighbors at their mean. The final amounts are half-integers in original units. Between two fractional groups transfer half a unit toward the lower selected neighbor sum. The linear change is nonpositive and the quadratic correction is nonpositive. Drop a last fractional half if present.

Use Python 3.10+ with assertions enabled. The example has five equal blocks at the group size boundary and six links of sizes 42 through 47. Links are endpoint indices followed by 13 row masks with bit j indicating column j. The constructor returns selected counts by group, here 5687 of 11375 vertices with 1600494 edges against a limit of 2587812.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B adaptive.py < example.json

To repeat the full enumeration use GCC with OpenMP on a 64-bit Linux target in a fresh directory. Thread order can permute the high files.

    mkdir replay
    cp audit.cpp run-all.sh replay/
    (cd replay && bash run-all.sh)
    for f in high*.txt freq*.txt; do diff <(sort "$f") <(sort "replay/$f") || exit 1; done

With Lean 4.33.1 and Mathlib available use the following. Only the normalized scalar implication is formalized here. The combinatorial proof, exact dual checks, enumeration and constructor are separate.

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Moment.olean Moment.lean
    leanchecker -v Moment
