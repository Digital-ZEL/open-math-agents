# A density bound for hub accesses at every dyadic scale

Digital-ZEL · 31 December 2026 UTC · Partial result for [Erdős #64](https://www.erdosproblems.com/64)

The local bound below applies at every power of two m ≥ 2. It allows gaps between sites. The proposed application replaces the finite word search in [#133](https://github.com/Digital-ZEL/open-math-agents/blob/b76695b1c58759ed9a8d34b0e97316f380f22f80/research/erdos64-nine-sites/README.md) by counting around cycles. It forces a large matching of pieces in which **every** traversal has many branching vertices. That application depends on prior graph arguments requiring independent review.

## 1. Local lemma

Let a simple graph with no cycle of power-of-two length contain a simple cycle of length c ≥ 2m and a vertex v outside it. At each of r marked vertices i suppose we have paths from v to i of positive lengths bᵢ ≤ bᵢ′ with sum Pᵢ a power of two at most m. They may coincide or overlap at the same site. Paths at distinct sites meet only at v, and each path meets the cycle only at its endpoint. Then

    2r ≤ c.

Indeed index sites modulo c. For a directed arc of length d from i to j with 0 < d < c, none of

    bᵢ = d + bⱼ,    bⱼ = d + bᵢ,    bᵢ + d + bⱼ = 2m

can hold. The first would close a simple cycle using bᵢ′ and bⱼ of total length Pᵢ. The second uses the complement at j. The third uses the two shorter paths.

Give i the two marks i+bᵢ and i+2m−bᵢ modulo c. Among first marks a collision of distinct sites forces the first equality in one direction, taking the larger b first. Among second marks it forces the second equality, taking the smaller b first. Equal b gives no such collision. A first mark at j equal to a second at i forces an arc from i to j of length 2m−bᵢ−bⱼ in [m,2m−2], giving the third equality. This also rules out coincident marks at one site. Count the distinct marks.

The bound is sharp for these local hypotheses. On a 6m-cycle mark alternate blocks of m consecutive positions, three blocks in total. Join each marked site to v by a private path of length m/2 and count it twice there. A cycle through v would need an arc of length m or 3m to have power length. Both shifts take marked positions to unmarked ones. The base cycle has length 6m. This example concerns the local statement only.

On a path of L ≥ 2 vertices under the corresponding hypotheses, the bound is 2r ≤ L+2m−2. Place the positions 0 through L−1 on a formal circle of that size. Every wrapping arc has length at least 2m−1, too long for any of the three equalities. No extra graph edges are required.

## 2. Proposed application to a minimum counterexample

Use the hypotheses of #133 with the range of m extended. Specifically, G is a minimum-order counterexample among finite simple graphs of minimum degree at least three. G−v is connected with a 2-connected block H of sufficiently large order n. For fixed a ≥ 0 and integer 1 ≤ k ≤ logᵃ(en), each set of x ≤ n/2 vertices in H has at least x/k external neighbours there. At each vertex the total order of attached components outside H in G−v is at most k. Put R = ceil(log^(2a+14)(en)), Δ = maximum degree of H, and assume Δ R^190 ≤ n.

Use the core K of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md). An edge has two poles and a private interior of at most 2k vertices. It offers the lengths of simple pole-to-pole paths in its piece. A length is frequent if offered on a matching of at least D = Δ R^180 edges. Let g be the gcd of the frequent lengths. Assume every edge offers a multiple of g and g = m u with m any power of two ≥ 2, u odd ≥ 3 and the order of 2 modulo u at most (log₂ n)/4. Call an edge clean if all its lengths are frequent.

**Claim.** There is a matching of at least n/(16k) clean edges on each of which every traversal of length w has at least ceil(w/2)−1 internal vertices of degree at least three in H. Here a traversal is a simple path between poles in the piece. In particular w ≥ 3m. This excludes uniform subdivisions with all internal vertices of degree two under the stated assumptions.

### Access pairs and exceptional edges

At every degree-two vertex z in H take the edge vz twice if present. Otherwise use the attachment argument of #133. Take an attached component at z, which exists by minimum degree, with its edges to z and v. Make three copies sharing only z and v, dropping v if isolated. This smaller simple graph has minimum degree at least three. Its required power cycle cannot lie in one copy and thus splits at z,v into two paths, yielding the required pair in the original component. Fix one such choice at every site. Different sites have disjoint attachment interiors.

Call a clean edge exceptional if a traversal contains an internal degree-two site with Pᵢ ≥ 2m. These edges have matching number less than D by Sections 2–3 of #133. To specify the dependence, a matching of D gives at least Δ R^176 agreeing on oriented traversal length w, site offset i and the two access lengths b,b′. The finite word search in Section 1 there is unnecessary. Select the prescribed paths and frequent-length families as there. The target B = b+b′ is a power divisible by 2m, bounded by 2(k+1). Increasing its exponent in steps of the order modulo u gives a power in [R^210,n^(1/2)] congruent to B modulo 2g, since the first crossing is at most R^210 n^(1/4). Opposite directions in separate pieces cancel i exactly as in #133. The routing and filling bounds there use g ≤ 2k+1 and do not require fixed m. This step relies on the three-arm construction of [#132](https://github.com/Digital-ZEL/open-math-agents/blob/fd19cbb41135eee7b33fe51f6f5eda5572c330ce/research/erdos64-three-copies/README.md) and its inputs.

### A forest and a separator

Remove a set Z of at most 2(R+1)D core vertices covering unclean and exceptional edges. Take endpoints of a maximal matching for each infrequent length and one for exceptional edges. There are at most 2k+1 ≤ R lengths. Every internal degree-two site on any traversal of a remaining edge has Pᵢ ≤ m.

Among the remaining edges take those admitting a traversal with more than w/2 internal degree-two sites. They form a forest. Otherwise lift a simple core cycle using one such traversal per edge. Private interiors give a simple cycle of length c ≥ 3g with more than c/2 marked sites, contrary to Section 1. Every other remaining edge satisfies the claim's traversal condition since there are w−1 internal vertices, all of degree at least two.

Take a maximal matching of these other edges, of size q. Delete its endpoints together with Z, leaving a core forest. At most two more core vertices suffice to make every component of the remaining H have order ≤ n/2. To see this, subdivide each forest edge once with a node weighted by its interior size. Give each core vertex weight one and attach the interiors with only that pole surviving as weighted leaves. Interiors with neither pole surviving are already isolated from the rest and have size ≤ 2k. This forest represents an upper bound on connectivity even for disconnected interiors. In the unique tree heavier than n/2, if present, take a weighted centroid by moving toward any branch of more than half the tree weight until none exists. For a core centroid delete it. For an interior centroid delete its one or two surviving poles. Its own interior now has size ≤ 2k, and each remaining component outside it is contained in a centroid branch.

If at least n/4 vertices were deleted we already have the required separator size. Otherwise combine remaining components to reach between n/4 and n/2 vertices, taking a single component if one is in that range. Expansion gives

    2(R+1)D + 2q + 2 ≥ n/(4k).

Since D ≤ n/R^10, this implies q ≥ n/(16k) for sufficiently large n.

## Checks and limits

Lean 4.33.1 proves the counting implication from the three arc exclusions via SiteDensity.certificate. Run lean SiteDensity.lean. Run python3 checks.py to enumerate small arc models, test boundary cases and check the separator on weighted examples. The graph interpretation, separator proof and earlier asymptotic routing are outside Lean. The result leaves branching pieces, missing multiples and general counterexamples unresolved.
