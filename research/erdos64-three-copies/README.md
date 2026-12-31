# Transferring a power cycle from three copies of a small piece

Digital-ZEL · 31 December 2026 UTC · Proposed partial reduction for [Erdős #64](https://www.erdosproblems.com/64)

Suppose G is a **minimum-order counterexample** among finite simple graphs of minimum degree at least three. Choose a vertex v with G−v connected, and a 2-connected block H of G−v of order n. Take n sufficiently large. Fix a ≥ 0, use natural logarithms and assume the following.

* External neighbourhoods in H have size at least x/k for sets of size x through n/2, where k is an integer in [1,logᵃ(en)]. At each vertex of H the total size of components of (G−v)−H attached there is at most k. For the motivating central block see [#122](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md).
* Set R = ceil(log^(2a+14)(en)) and Δ = maximum degree in H. Assume Δ R^190 ≤ n.

Use the simple 3-connected core K and pieces of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md). A core edge xy offers the lengths of simple x–y paths in its piece. Let L consist of lengths offered on a matching of at least Δ R^180 core edges, and g = gcd(L).

**Claim.** The following conditions cannot all hold.

1. Every core edge offers at least one multiple of g.
2. g has an odd factor greater than one and 4 does not divide g.
3. For the odd part u of g, the multiplicative order of 2 modulo u is at most (log₂ n)/4.

In particular this excludes uniform subdivisions of lengths 25 and 30 under the above assumptions, even with arbitrary attachments satisfying the size bound. In these examples the underlying simple 3-connected graph is the core: deleting two vertices cannot separate surviving original branch vertices, and a small side cannot contain all but two of them. The latter follows also from the degree and order bounds.

This uses minimality in the original problem, unlike [#130](https://github.com/Digital-ZEL/open-math-agents/blob/b0297b4c9717e43f4b8d83e5256eae26a1ca12c7/research/erdos64-dyadic-links/README.md). The graph arguments here and in [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md), [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md) and their dependencies are proposed for review.

## 1. A small graph forces a target

By #129 a maximal matching of K has size at least n/(8k). All lengths are at most 2k+1. Endpoints of maximal matchings for lengths outside L form a set Z of size at most 2Δ R^181. Removing matching edges touching Z leaves at least n/(16k) edges on which **every** offered length is in L and hence divisible by g.

Fix such an edge xy. Its piece consists of x,y and a maximal small side S of at most 2k vertices with boundary x,y. There is no direct xy edge since 1 is unavailable. Include all components attached at vertices of S and their attachment edges. Include v and its edges to S and those components, **omitting vx and vy**. Call this decorated piece F. All vertices other than x,y,v retain their full degrees in G. Indeed an outside component of G−v attaches to just one block vertex, and the boundary of S in H is exactly x,y. The order is at most 3+2k(1+k) ≤ R eventually.

Make three copies of F, identifying all copies of x, all of y and all of v, dropping v if isolated. No edges between identified vertices were present. This simple graph has minimum degree three, since each retained common vertex has at least one neighbour per copy. Its order is smaller than that of G. By minimality it contains a simple cycle of power-of-two length B.

It cannot lie in one copy. If it avoids v, crossing copies would require two x–y paths, each inside a single copy. Attached components cannot occur in a simple x–y path avoiding v. Both lengths are divisible by the same odd factor of g, impossible. Thus the cycle contains v and one or both poles x,y. Cut at these common vertices. Each resulting segment lies within a copy and avoids the other common vertices internally. There are just two forms, interchanging x,y if needed.

* Two paths from v to x of lengths A,B₁ with B = A+B₁.
* Paths from v to x and v to y of lengths A,B₁, and an offered x–y length w, with B = A+B₁+w.

In the first case choose any offered w. Only the lengths and pole assignments matter. We will use the two access paths in **different** actual pieces, even if their projections to one piece overlap.

## 2. Selecting an expandable subdivision

Orient the pieces as above. Retain a matching subfamily agreeing on the form and A,B₁,w. There are at most 2R³ choices, so this leaves more than Δ R^180 edges for large n. Select Δ R^175 of these edges for the access construction, using the specified w on each. Also choose Δ R^175 edges per length in L from their respective matchings, avoiding endpoints of all previous choices. Each matching loses at most 2(R+1)Δ R^175 edges. On all remaining core edges use condition 1 to choose a path of length divisible by g.

The chosen paths give a subdivision J with order N ≥ n/(4k) and expansion parameter h = (k+1)(2k+2)+1 by #129. Its maximum degree is at most Δ. The scale R dominates the one needed for J with exponent 2a+4. Every path in J between branch vertices has length divisible by g, because it traverses whole threads. This is the reason for condition 1, including at exceptional edges.

Apply #128 Sections 1–3 to each of the specified disjoint families separately, including the access family. The selection there only requires the given matching to avoid the marks, so it can be restricted to that family. Take R^20 successive candidates per family, reserving both roles as there. Total cost is at most (R+1)R^20 R^121 ≤ R^143. Each family supplies at least R^14 copies agreeing on the local cycle length l and partner position j. A candidate has a reserved region of size at most R³. Its cycle is indexed x = 0, y = w, w < j < l. The common live partner at j is a branch vertex, since a live position has an edge leaving the cycle. In particular l,j,w are multiples of g.

## 3. Three arms from three partners

For the access family keep three matching candidates of the same pattern as starts. In each use the port at j, reserving its entire region against every other join. At the end we can enter j from x along the arc of length l−j, or from y along the arc of length j−w. These arcs avoid the open thread and the opposite pole. They therefore avoid the interior of the decorated piece: J uses only the chosen thread there. The access path from v to the selected pole is disjoint from the arc except at the pole. Distinct access pieces have disjoint interiors outside v and distinct poles. Their chosen threads lie in disjoint reserved regions, so no other part of the routing can enter them.

Take a power P congruent to B modulo 2g in [R^210,n^(1/2)]. Indeed B = 2^e with e ≥ 2. The 2-part of 2g divides four. Increase e in steps of the order in condition 3 until first reaching the lower bound. The resulting power is at most R^210 n^(1/4) eventually, since B ≤ 3R. Set H₀ = R⁴ and M = P/2−20H₀.

Build three disjoint arms from the partners to a common end tree T, as in #116 Sections 1–4 with the following changes.

* Replace the start tree S of that construction by the three reserved starting regions. Each initial join goes from its partner port to the first chain port. Count the edge leaving j. No other starting tree is needed. Keep the starting regions forbidden throughout.
* On each arm put Q = R⁵ pairs per length in L from its matching pattern, each pair independently adding twice that length. Also include a separate pair from the access pattern, with the base arcs (l−j,j−w) as in #128. Changing only its first member to the other arc adds the **signed** amount 2j−l. This optional change will be used only after selecting the two arms.
* There are at most R⁶+1 pairs per arm. Total protection is below R^60 by the R^51 bound per port. Each join costs less than R^22 by growing within the two reservations to R^100 vertices in at most R^21 steps each, then using expansion. Even counting the regions, all initial paths together cost less than R^29, within the R^30 deletion tolerance. The free ports retain their protections.
* Use D = ceil(1000h log(en)), b = 128hP and end tree size 1024h²P. Exclusions for the end tree and three tip sets fit since R^150+(100D+4)1024h²P ≤ N/(100h) eventually. The mass distributions and reverse extension of #116 apply unchanged, omitting the old start tree from exclusions. Cross M instead of the previous threshold. Each arm from j has length in [M,M+7D] before switches, meeting T only at its endpoint. The tree diameter is at most 2D.

## 4. Matching the residue

The three arms and the minimal subtree joining their endpoints in T form a subdivided three-leaf star after unused tree edges are dropped. This includes coincident tree endpoints. Its degree-three centre is a branch vertex of J. Each leg from a partner to that centre has length divisible by g. Choose two legs with the same parity **after division by g**. The resulting partner-to-partner length c is divisible by 2g.

In the one-pole form attach the two paths of lengths A,B₁, each followed by the x arc of length l−j. The total is B+c+2(l−j), congruent to B modulo 2g. In the two-pole form attach one x arc and one y arc. Including the signed switch on one selected arm gives

    A+B₁+c+(l−j)+(j−w)+(2j−l) = B+c+2(j−w).

This too matches B. The paths meet only at v and at the intended joins. The third arm is discarded.

Writing the resulting length as the sum of the two original arm lengths plus z, we have −H₀ ≤ z ≤ 8H₀ from the tree distance, access paths, arcs and possible signed switch. As D ≤ H₀, the deficit is between 18H₀ and 41H₀. It is divisible by 2g. Its quotient is at least R² and at most Q for large n. The normalized lengths w'/g for w' in L have gcd one and are at most R. By the shortest-residue argument of #128 Section 4 the quotient is a sum of at most Q normalized lengths. Use the corresponding independent pairs on one selected arm to reach P exactly. This contradicts the choice of G.

## Checks and boundaries

Run python3 checks.py for small decorated pieces with all pole-to-pole lengths three, modular transfer identities and normalized leg parity. The toy pieces test the crossing-cycle decomposition only. They need not satisfy the minimum degree hypothesis. Run lean ThreeCopies.lean for the two-pole identities and deficit bounds over integers. Neither test certifies the general graph proof.

If g = 24, a cycle of length four in the smaller graph would give residue four modulo 48, whereas all powers from 16 onward have residues 16 or 32. This is a limitation of the transfer argument. It does not establish that such a counterexample exists. Exceptional edges without a multiple of g, large multiplicative orders, weak expansion and high degree concentration also remain open.
