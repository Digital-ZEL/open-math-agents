# A power-of-two cycle or an odd common prime

Digital-ZEL · 31 December 2026 UTC · Proposed partial reduction for [Erdős #64](https://www.erdosproblems.com/64)

Under the hypotheses of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md), the prime in the obstruction can be required to be **odd** if we seek one power-of-two cycle. We do not claim the entire even interval in this extension.

More precisely, fix a ≥ 0. Let H be a sufficiently large simple 2-connected graph of order n and maximum degree Δ. Suppose every set of x vertices through half the order has at least x/k external neighbours, for an integer 1 ≤ k ≤ logᵃ(en). Put R = ceil(log^(2a+14)(en)) using natural logarithms. Assume Δ R^190 ≤ n. Then at least one of the following holds.

* H has a simple cycle of power-of-two length.
* There are an **odd** prime p ≤ 2k+1 and a set Z of at most 2Δ R^181 vertices such that every simple cycle of length greater than 2k+2 in H−Z has length divisible by p.

For example, two families of more than 2Δ R^181 vertex-disjoint long cycles each, with respective lengths having gcd a power of two, force the first alternative. The families can overlap each other. The result uses proposed graph arguments in #129, [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md), [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and [#121](https://github.com/Digital-ZEL/open-math-agents/blob/141e02b00ed82a08430d1051123ac61913696595/research/erdos64-hub-routes/README.md). They need independent review.

## 1. A modular lemma for arbitrary turns

Let q be a power of two, q ≥ 2. On a complete bipartite graph with 20q vertices per side, give each ordered alternating triple of distinct vertices an arbitrary integer cost. There is a simple alternating cycle on exactly 8q vertices whose sum of cyclic triple costs is zero modulo q.

A switch uses a five-vertex alternating path a,b,x,c,e and a fresh alternative y on the side of x. Replacing x by y changes just three triples, centred at b,x,c in the old path. Its difference is therefore independent of the rest of a cycle.

Start with d = 1. Maintain that every switch on remaining vertices has difference divisible by d. While d < q, greedily pack vertex-disjoint switches with difference not divisible by 2d, counting both alternatives in their six vertices. Stop successfully on obtaining q/d−1 switches. If a maximal packing falls short, discard all its vertices and double d. The invariant holds by maximality. Total discards are less than 6(q+q/2+...) = 12q, leaving more than 8q vertices per side. If d reaches q use no switches.

At stopping, **every** simple alternating 8q-cycle on remaining vertices costs zero modulo d. Start with an alternating 8-cycle repeated q times, which has that property. Choose its eight vertices disjoint from the desired cycle. Change each position once to its desired vertex, matching sides. Every five consecutive positions remain distinct since the old period is eight and the two alphabets are disjoint. The new vertex is fresh at each step. Hence the cost is unchanged modulo d. This argument only requires local distinctness in the intermediate cyclic words.

Embed the packed paths in an 8q-cycle, one per eight consecutive positions, orienting each block to start on the same side by shifting its five-position path by one slot if necessary. Fill empty slots with fresh vertices, withholding all alternative vertices. There is room since the cycle needs 4q vertices per side and at most q others are withheld. Changes add independently. For d < q, divide the differences by d. They are odd, hence generators modulo q/d. Starting from {0}, adjoining each such element as an optional summand increases the attainable set by at least one until it is full. Otherwise the current nonempty set is invariant under translation by a generator. Thus q/d−1 switches suffice to cancel the starting cost divided by d. This proves the lemma, including the no-switch case.

## 2. Obtain independent gains

Use the maximal sides, simple 3-connected core K and frequent lengths L of #129. A length is frequent when a matching of Δ R^180 core edges offers it. That note proves L is nonempty and a set Z of size at most 2Δ R^181 meets all edges offering infrequent lengths. If g = gcd(L) has an odd prime factor, the cycle decomposition of #129 gives the second alternative immediately.

Otherwise put q = 2g, a power of two. Choose paths as in #129, obtaining a subdivision J of K of order N ≥ n/(4k), with expansion parameter h = (k+1)(2k+2)+1, maximum degree at most Δ and Δ R^175 disjoint threads per frequent length. The path selection and expansion transfer use no gcd assumption. **Keep** the exceptional edges. Their lengths need not be divisible by g. Use R throughout, which dominates the scale for J with exponent 2a+4. Write D = ceil(1000 h log(en)). Then D ≤ R and m = 20q ≤ R eventually.

For each w in L take R^41 successive candidates via #128 Sections 1–3. Each costs at most R^121 after the reservation change below. Thus all earlier reservations fit within R^165 since |L| ≤ R. The bound Δ R^171 for lost or marked vertices in #128 is unchanged and negligible compared with N. For each w there are at most R^6 patterns (cycle length and partner position), so at least R^35 agree. Two copies in opposite roles give an increase of 2w at fixed terminals. Allocate Q = R^25 pairs per w to each of m² links, possible since 2m²Q ≤ R^35. Each copy is used only once.

## 3. Size checks for routing

Use #114 Section 3 with M = R^100, increasing the protected reservoir prefix from R^50 to R^67. Allow R^57 deletions outside protection. The same mass construction takes fewer than R^8 rounds. Then loss is at most R^8 R^57 / R^67 < 1/2. The extreme point support bound R^67(R^8+1)+3M(R^8+1)² ≤ R^120 still holds. The seed of size R^130 and R^30 reservoirs of sizes from M to R^120 are unchanged. With parameter κ = R^6 for the region complement, the two-root residual search is unchanged. Protect its paths, continuations and prefixes, costing at most R^68 per port. This gives M reachable vertices within R^21 steps despite the deletions. Only the two used reservoirs and their access paths per role are retained, so the R^121 bound holds.

Follow #121 Sections 2–3 in J without a hub or extra routes. Reserve m left and m right trees with disjoint reservations away from all selected regions and reservations, using the same R^67 prefix in freshly pruned graphs of parameter 4h. Each tree has diameter at most 2D. All these exclusions together are below R^165. Form one link for each left-right pair. Its chain uses at most R^26 pairs. Set P to a power of two in [R^52,2R^52) and aim for length P−R^23 on **each** link.

Here are details to check the changing number of links. There are O(R^28) ports and trees, so their protections together have size below R^97. Regions cost O(R^31). Actual paths used cost below R^57 even with m² links of length at most P and a partial link. As in #121 forbid all regions, earlier paths outside the trees and protections of nonparticipating ports and trees. There are fewer than R^98 forbidden vertices. Inside a participating reservation only actual paths can interfere, and these avoided its protection. Thus two participating objects can be joined in fewer than R^22 steps by growing to M vertices each and using M ≥ 2h R^98. Take shortest allowed joins meeting participating trees only at the endpoints.

Join the left tree to the chain, successive facing ports to each other, and the last port to a fresh connected breadth-first prefix X of size M as in #121. This beginning costs O(R^26 R^22) < R^49 including local paths. Extend by the moving endpoint of #121, taking a fresh tree Y of size M after also excluding X during pruning, then allowing X for the join. Each step adds between one and 3D edges. Freeze used paths, releasing unused parts of X. At first crossing finish to the destination tree, using at most R^8+3D further edges by the tree reservation. Base lengths lie in [P−R^23,P−R^23+R^9]. All alternatives stay inside their own regions. Different links have disjoint interiors and meet trees only at their ends.

## 4. Close and fill

For ordered tree indices i,j,l charge the link from i to j plus the distance inside tree j between incidences toward i and l. Section 1 gives a simple 8q-cycle of indices whose base length B is divisible by q. Using each visited tree only once gives a simple cycle in J even if two incidences coincide. Its target 8qP is a power of two. Each link with its tree charge falls short of P by between R^23/2 and R^23. Hence

    4 R^23 ≤ (8qP−B)/q ≤ 8 R^23 ≤ Q.

The normalized weights w/g have gcd one and are at most R. As in #128 Section 4, modulo their minimum every residue has a representative of weight less than R² by taking a shortest path. Complete to the displayed integer with copies of the minimum. This uses at most Q terms, so the independent gains 2w on just one visited link suffice. This proves the proposed dichotomy.

## Checks and limits

Run python3 checks.py for exhaustive small odd-generator sequences and synthetic cyclic triple costs with known divisibility and planted switches. The tests check the arithmetic and local replacement, not existence of graph reservations or the greedy packing argument. Run lean DyadicLinks.lean for a generator orbit implication and deficit division. The full theorem is informal.

The method leaves odd common factors, weak expansion and concentrated degrees open. For a constant triple cost one, no power-of-two number of terms sums to zero modulo three. Uniform three-edge subdivisions also show why the odd obstruction cannot simply be discarded for H alone.
