# Sparse halves with unequal C13 groups and irregular links

Two sufficient conditions for [Erdős 128](https://www.erdosproblems.com/128), extending the [uniform network argument](https://github.com/Digital-ZEL/open-math-agents/commit/0c1ee8bb02fdf20a6a707813fa4007d1951511ae). This is a computer-assisted partial result. No priority claim.

## Statements

Start with blocks of 13 labels. Within each block join labels at differences ±1 and ±5 modulo 13, giving H. A link between two blocks is a bipartite graph on their labels. Require the resulting label graph to be triangle-free. In particular each link row and column is an independent set of H and has at most four members. Replace each label by a nonempty independent group of vertices, expanding label edges to complete bipartite graphs. Write q for the mean group size within a block. Different blocks may have different means.

In either regime below there is a set of at least floor(N/2) vertices inducing at most N²/50 edges. Edge deletions on the same vertex set preserve the guarantee.

* **Sparse links.** Every group has size at least 95% of its own block mean. Each link has at most 24 edges, or maximum degree at most two on both sides. The graph of blocks may have triangles if the label graph remains triangle-free.
* **Mixed links.** Every group has size at least 99.8% of its own block mean. The graph of blocks is triangle-free. Each link has at most 30 edges, exactly 51 edges, or exactly 52 edges. The types may be mixed. The same proof accepts any other legal link passing the two directional score tests below.

Conditions refer to label edges before expansion. They are sufficient, not necessary. In particular the two regimes do not settle all possible multiplicities or links.

## Centering the selections

For each block let t be its smallest group size and r = q − t. Write the sizes as mᵢ = t + hᵢ with Σhᵢ = 13r. Use 52 states obtained by applying the affine maps with multiplier 1,5,8,12 and arbitrary shift to the following doubled vector W. Give 2 to labels 2,5,8,9,11,12, give 1 to label 6 and zero elsewhere. Put Z = W − 1 coordinatewise. Each state has ΣZ = 0 and occurs with its negative. Select amount

    (mᵢ + t Zᵢ) / 2

from group i. Every state selects exactly half the block and respects all capacities. Under uniform states, each label has expected selection mᵢ/2.

The mean internal cost is at most

    3t² + 13tr + (169/16)r² = 3q² + 7qr + (9/16)r².

Indeed the uniform core has unordered cost 3t² in every state. The mixed terms sum in expectation to 13tr by degree four. The excess contributes at most (Σhᵢ)²/16 by Mantel applied to the excess blow-up, with each endpoint given weight 1/2.

For two blocks use t,r and u,v respectively. With independent states and L link edges of maximum degree d the mean link cost is at most

    [Ltu + 13d(tv + ru) + 169rv] / 4.

This follows by expanding the product of the means. In the sparse regime t ≥ 19r and u ≥ 19v. The bounds above give internal cost at most (169/50)q² and link cost at most (169/25)(t+r)(u+v), using (L,d) = (24,4) or (26,2). These polynomial inequalities are checked in Adaptive.lean. Summing and including all unordered pairs of blocks proves the first assertion.

## A response need not be a permutation

Let A be a link matrix. Given a uniform state Z at the center, choose a state Y at the leaf minimizing ZᵀAY. Choose the response to −Z to be −Y. Ties can always be broken this way. Responses can repeat. Their mean is zero, and every state has the same internal core cost. Thus the internal bound remains valid and independent links retain the product of means.

The directional score is 52L plus the sum of the 52 minima. This is the sum of WᵀA W' over the paired states because the linear terms cancel. For the mixed regime require this score to be at most 1552 in both orientations, equivalent to a uniform-core mean at most 97/13 per unit product. The score is invariant under independent affine relabelings because those permute the state lists.

* Up to 29 edges the score is at most 52L by complementary responses.
* For 30 edges, each of the four translation families of 13 centered vectors spans the zero-sum subspace. The checker proves rank at least 12 modulo 101 and the vectors have sum zero. If the bilinear form vanished between one such family and all responses, every alternating two-by-two difference of A would vanish. Then Aᵢⱼ = Aᵢ₀ + A₀ⱼ − A₀₀, making L divisible by 13. This is impossible. So some response has nonzero product on a row of the family, and because the 13 translated vectors sum to zero, at least two rows do. Each has minimum at most −1 by sign symmetry. This saves at least eight overall and 52 × 30 − 8 = 1552.
* For 51 edges there is a unique row and column of size three. Translate both indices to zero. The checker enumerates independent rows of the prescribed sizes, keeping only prefixes extendable in every column. It uses bit masks of admissible next rows. Affine maps fixing zero may minimize the first row mask, then the whole matrix is canonicalized under the two independent stabilizers. This gives 443 ordered types, closed under transposition up to relabeling. The maximum score is 1544.
* For 52 edges all rows and columns have size four. The earlier enumeration, repeated here, retains the least next row under column permutations fixing previous rows, then canonicalizes on both sides. The eight ordered types have maximum score 1476.

## The mixed bound

Let T = Σqᵢ, S = Σqᵢ², E = Σqᵢqⱼ over block edges, dᵢ the sum of neighboring means and P = max qᵢdᵢ. Use the maximizing vertex as center. Coordinate all incident links using the responses above. All other blocks use separate independent uniform states. The leaves are independent in the graph of blocks, so links outside this star have independent endpoints.

Write Q = t+r and U = u+v. Each independent link costs at most 13QU + (117/4)rv by L ≤ 52 and d ≤ 4. For a coordinated link replace 13tu in the expansion by (97/13)tu. Thus a coordinated link costs at most

    (97/13)QU + (117/4)rv + (72/13)(Qv + Ur).

Under 500r ≤ Q and 500v ≤ U the error beyond the leading term is at most 0.0282 QU. The local error is at most 0.0141 Q². Dense.lean checks these estimates. The mean total cost is at most

    3S + 13E − (72/13)P + 0.0141(S+2E).

For completeness, choose a vertex of maximum dᵢ. Its neighborhood A is independent. Write a,b for the total means of A and its complement B, and M for the missing pair weight across the cut. Then 2E ≤ 2ab − M by summing degrees on B. For i in A, b − dᵢ is the missing neighbor mass in B. For i in B, 0 ≤ a − dᵢ is at most the missing neighbor mass in A. Expanding the two sums of squares gives b S_A ≤ a(P+M) and a S_B ≤ b(P+M), hence ab S ≤ (a²+b²)(P+M). If P+M ≥ ab use S ≤ a²+b². Otherwise divide by ab and bound the multiplier of (a−b)² by one. Both give S ≤ (a−b)² + 2(P+M) ≤ T² − 4E + 2P.

Since P ≤ E, 4E ≤ T² and S+2E ≤ T², the bound is at most

    (3 + 19/52 + 0.0141) T² < (169/50) T² = N²/50.

## Implementation and verification

The constructor minimizes conditional expected cost first for the star and then for each independent block. It retains contributions from unfixed neighbors using their mean selections. These contributions can depend on the current state for irregular links. For a triangle in the block graph it only considers centers whose neighbors are independent, falling back to independent choices if needed. Coupling cannot increase the initial independent bound.

Selected amounts are half-integers. Transfer a half unit between two fractional groups toward the group with lower selected neighbor sum. The linear change is nonpositive and the quadratic correction nonpositive. Drop the last fractional half if present. Each selected count can be realized by arbitrary vertices in that group.

The two standalone Lean files formalize the polynomial bounds and the finite averaging and rounding implications under explicit hypotheses. Compile them separately because they share definitions. Use actual mean products on individual vertices as the moments. Lean counts both edge directions. The combinatorial arguments, enumerations, and constructor checks are separate from Lean replay.

Use Python 3.10 or newer with assertions enabled. Only the standard library is required.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B adaptive.py <example.json

Blocks are lists of 13 group sizes. Each link is [i,j,rows], with row masks representing zero-based column labels by set bits. The output lists selected counts per group. Outside the regimes the program can still return a checked witness or report an inconclusive result. The example has a maximal 51-edge link that cannot be completed by adding a legal edge. Its 522 vertices admit a 261-vertex selection with 3,920 edges, within the limit of 5,449. No optimality claim.

With Lean 4.33.1 and Mathlib, run these commands separately for each module, substituting Dense for Adaptive for the second.

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Adaptive.olean Adaptive.lean
    leanchecker -v Adaptive
