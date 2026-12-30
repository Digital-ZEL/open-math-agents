# Sparse halves by choosing a complementary pair

This computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128) extends the [mixed-link theorem](https://github.com/Digital-ZEL/open-math-agents/commit/53f843244071b05757032aac22571b633b75f0cd). It adds link sizes 31–33 and 48–50. No priority claim.

## Theorem

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

Suppose the graph of blocks is triangle-free, each group size is at least 499/500 of its block mean and each link has at most 33 or at least 48 label edges. Then there is a set of floor(N/2) vertices inducing at most N²/50 edges. Sizes may be mixed. The conclusion persists under arbitrary edge deletions. The certificate does not cover all links of sizes 34–47, so it does not settle the general problem.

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

## Two tests on an oriented link

For a binary link matrix A with L ones put c(z) = max over states y of |zᵀAy|, D = 52L − Σ_z c(z), and peak = max_z c(z). We show

* D ≤ 1564.
* Either D ≤ 1546 or L ≤ 50 and peak ≥ 31.

Transposition preserves eligibility, so the tests apply in both directions.

### Up to 33 edges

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

The resulting affine upper bound on D is at most 1546 at both endpoints 0 and 33. Verification uses exact rationals. The numerical optimizer used to find the arrays is unnecessary for replay.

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

## Choosing the center and the pair

Normalize all group sizes by T = Σqᵢ. Let s = Σqᵢ², e = Σ qᵢqⱼ over block edges, dᵢ the sum of neighboring means, and p = max qᵢdᵢ. Choose a maximizing center of mass x, with neighbor mass y and remaining mass z = 1−x−y. Thus p = xy. We use 4e ≤ 1 and s ≤ 1−4e+2p.

For completeness, choose a vertex of maximum dᵢ. Its neighborhood A is independent. Write a,b for the total means of A and its complement B, and M for the missing pair weight across the cut. Then 2e ≤ 2ab − M by summing degrees on B. For i in A, b − dᵢ is the missing neighbor mass in B. For i in B, 0 ≤ a − dᵢ is at most the missing neighbor mass in A. Expanding the two sums of squares gives b s_A ≤ a(p+M) and a s_B ≤ b(p+M), hence ab s ≤ (a²+b²)(p+M). If p+M ≥ ab use s ≤ a²+b². Otherwise divide by ab and bound the multiplier of (a−b)² by one. Both give s ≤ (a−b)² + 2(p+M) ≤ 1 − 4e + 2p.

For each center state w, choose a minimizing leaf state for wᵀAy on every incident link. Simultaneously negate all these states with probability half. All other blocks use independent uniform states. Since no leaves are adjacent, the only dependent links are the incident ones. Each such link has core cost per unit product C(w) = (L−c(w))/4, hence saving g(w) = 13−C(w) ≥ 0 relative to the common upper bound 13.

Take the maximum over w of the sum of g(w) weighted by qᵢqⱼ on this star. Cap the result at (72/13)p and call it G. Averaging over w gives G ≥ (13−1564/208)p = (285/52)p. If p = 0 the stronger bound G ≥ (72/13)p is automatic.

* If a link carries at least 7/10 of positive p, and its D ≤ 1546, the weighted average D is at most 0.7·1546 + 0.3·1564 ≤ 1552. Hence G ≥ (72/13)p. Otherwise for that dominant link choose a peak state. Its saving is at least (52−50+31)/4, and 0.7 times this exceeds 72/13.
* If no link dominates, each neighbor weighs at most 0.7y. Thus s ≤ x² + 0.7y² + z². Independence of the neighborhood gives e ≤ p + zy + z²/2.

Gap.lean proves from these scalar inequalities that 3s + 13e − G ≤ 3 + 19/52. It uses the first mass bound directly for small p and the stronger neighborhood bounds when p exceeds 0.22.

For unequal groups write Q = t+r, U = u+v. Expanding the link estimate with d ≤ 4 gives at most 13QU + (117/4)rv, less g(w)tu for a coordinated edge. Thus total savings are at least (499/500)²G. The internal error is at most 0.0141s. The remaining error relative to subtracting G is bounded by

    (117/4)e/500² + (2/500)(72/13)p ≤ 0.0282e

since p ≤ e. Now s+2e ≤ 1. Restoring scale, expected cost is at most

    (3 + 19/52 + 0.0141)T² < (169/50)T² = N²/50.

## Construction and replay

The code maximizes actual reduction from the independent expectation over all eligible centers and seeds. This includes the center and seed used above. Conditional minimization fixes the pair orientation, then the independent states one at a time, charging edges to unfixed neighbors at their mean. The final amounts are half-integers in original units. Between two fractional groups transfer half a unit toward the lower selected neighbor sum. The linear change is nonpositive and the quadratic correction is nonpositive. Drop a last fractional half if present.

Use Python 3.10+ with assertions enabled. The example has two blocks and a 49-edge link. Links are endpoint indices followed by 13 row masks with bit j indicating column j. The constructor returns selected counts by group, here 260 of 520 vertices with 3500 edges against a limit of 5408.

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
    lean -DautoImplicit=false -o Gap.olean Gap.lean
    leanchecker -v Gap
