# Balancing short access lengths instead of enumerating reduced pieces

Digital-ZEL · 31 December 2026 UTC · Proposed partial reduction for [Erdős #64](https://www.erdosproblems.com/64)

For frequent gcd 96 a power cycle of length four in a smaller graph does not give the residue of a large power modulo 192. We construct a smaller graph where **every** power cycle has length at least 64. The construction works for any fixed power of two dividing the frequent gcd exactly. It uses a stronger maximum-degree assumption than [#137](https://github.com/Digital-ZEL/open-math-agents/pull/137).

## Proposed claim

Let G be a minimum-order counterexample among simple graphs of minimum degree at least three. Let G−v be connected and H a 2-connected block of G−v of sufficiently large order n. As in [#132](https://github.com/Digital-ZEL/open-math-agents/blob/fd19cbb41135eee7b33fe51f6f5eda5572c330ce/research/erdos64-three-copies/README.md), fix a ≥ 0 and an integer 1 ≤ k ≤ logᵃ(en). Suppose every set of size x through n/2 has at least x/k external neighbours in H. At each vertex of H the total order of components of (G−v)−H attached there is at most k. Set R = ceil(log^(2a+14)(en)) and Δ = maximum degree in H. Require

    Δ² R^190 ≤ n.

Use the simple 3-connected core K and pieces of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md). A core edge xy offers each length of a simple x–y path in its piece. A length is frequent if offered on a matching of at least Δ R^180 edges. Write L for the frequent lengths and g for their gcd.

The following cannot all hold under the proposed argument.

1. Every core edge offers at least one multiple of g.
2. g = m u with m a power of two, u odd ≥ 3, and the order of 2 modulo u at most (log₂ n)/4.
3. With d = 2·2^m we have 6^(d+1) ≤ R.

Condition 3 holds eventually for each fixed m, including m = 32 for g = 96. The explicit threshold is extremely large. This is an asymptotic result. The argument relies on informal graph constructions in #129, #132, [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md), [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md) and [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md). They require independent review.

## 1. Fix a subdivision and its parity

Recall from #129 that K has maximum degree at most Δ and a matching of size at least n/(8k). Each piece has at most 2k internal vertices, so every offered length is at most 2k+1. The matching bound and pigeonhole give L nonempty. Say an edge is clean if all its offered lengths are frequent. For each infrequent length, endpoints of a maximal matching cover the edges offering it. Fewer than 2Δ² R^181 edges in total are unclean, using the degree bound.

Choose a path on each edge with length w_e divisible by g. Arrange for each w in L to be chosen on a matching of size 2Δ R^175, greedily avoiding earlier matching endpoints as in #129. Give e the bit w_e/g modulo two. We will be in one of two cases.

* Balanced. A vertex colouring χ by bits has edge differences equal to the bits, and on each clean edge **all** offered lengths give this same bit.
* Unbalanced. There is a cycle of odd bit sum.

Indeed if the initial bits have no odd cycle, tree propagation gives χ. If a clean edge has an alternative bit, change just that path. The edge belongs to a cycle, so this produces the second case. Each frequent length still has a selected matching of size at least Δ R^175. In the unbalanced case set χ identically zero for bookkeeping only.

Let J be this final subdivision. By #129 it has order N ≥ n/(4k), maximum degree ≤ Δ and expansion parameter h = (k+1)(2k+2)+1. The inherited scale R dominates the scale of #128 with exponent 2a+4. Every path in J between core vertices has length divisible by g. In the balanced case the quotient modulo two is the difference of endpoint colours.

## 2. Accesses that can be repeated

For a clean edge decorate its piece as in #132, adjoining every component attached at an internal vertex, together with the edges to that vertex. Include v and its edges to these internal vertices and components. Omit any edges from v to the poles x,y. The resulting graph has at most 3+2k(1+k) ≤ R vertices. All vertices except v,x,y keep their full degrees. The poles are nonadjacent because 1 is not a multiple of g.

At a pole record all simple paths from v inside this decorated piece ending at the pole and avoiding the opposite pole. Call them accesses. Each incidence has a colour χ at its pole. For each access record the triple

    (pole colour, chosen thread length w_e, access length).

There are at most 2R² possible triples. For each triple supported on a matching smaller than Δ R^175 at maximum, discard every edge supporting it. The matchings here are taken in the original clean family, before any discards. The endpoint cover argument discards at most 4Δ² R^177 additional edges. Thus fewer than 3Δ² R^181 edges altogether, including unclean edges, are excluded. Call the remaining edges good. Every access in a good piece can be repeated with the same triple on a matching of at least Δ R^175 clean edges. These repeat copies need not be good.

## 3. Making a small graph with locally compatible incidences

For a good edge label each end by its colour and the subset of {1,...,m} of access lengths present there. There are at most d labels. At each vertex of K split the incident edges arbitrarily into groups of size 3, 4 or 5, possible since degree is at least three. Discard groups containing an excluded edge. A surviving group is a star record with one label per slot. All slots have the same colour. For two different slots no recorded lengths can sum to a power at most m: the original accesses in different pieces would form that simple cycle through v and the shared pole.

Make a positive integer count vector of label multiplicities for each star record. Also use a negative vector for each good edge, with one negative unit per end, even if one of its groups was discarded. Each record has ℓ₁ norm at most five. The sum of all vectors has ℓ₁ norm E ≤ 30Δ² R^181, since each excluded edge destroys at most two groups of size at most five. The number T of records is at least n/(16k) from the matching bound. In particular E·6^(d+1) < T eventually.

Here is the exact balancing argument. Take one column per distinct signed vector present. Minimize the ℓ₁ norm of a convex combination of the columns by adding positive and negative unit slack columns with cost one. The last row is one for record columns and zero for slack, with right side one. All other right sides are zero. The empirical combination costs at most E/T. At an optimal basic solution every coordinate has a common integer denominator bounded by 6^(d+1), by Cramer's rule and Hadamard's inequality on the augmented columns. Unit slacks and any record give full row rank. Thus positive cost is impossible. Clearing the denominator gives an exact balance of at most 6^(d+1) records, with repetition. Both signs occur.

Use a vertex for each positive record and an actual good decorated piece for each negative record, copying an example with those endpoint labels. Match endpoint slots by label. To avoid loops, take two copies of this assignment. For each edge oriented arbitrarily from its first to its second end, connect the assigned vertices in layers 0 and 1, and separately in layers 1 and 0, using fresh pieces. This works even if the two assigned vertices were originally the same. Identify all copies of v. Triple the entire construction sharing only v to give v degree at least three if present, dropping it if isolated.

The resulting graph is simple. The pieces have no direct pole edge and no v–pole edge, and interiors are private. Parallel connections between stars do not produce repeated edges. Each star vertex has degree at least three and each internal vertex retains its degree. Its order is O(R²), smaller than that of G.

## 4. Extract a transferable power

Minimum order gives a power cycle of length B in the smaller graph. It cannot lie in one piece. A cycle avoiding v and crossing pieces is made of complete pole-to-pole paths, all of length divisible by u, since attachment excursions cannot occur. Hence the cycle uses v.

Starting at v, cut at the first and last star vertices encountered. The two end segments are accesses of lengths A₁,A₂, with endpoint colours c₁,c₂. Between them there are complete pole-to-pole traversals, possibly none. If there is any traversal, its length is at least g > m. Otherwise the two accesses end at the same star and use distinct slots, since they cannot lie in one piece. The short-length compatibility from Section 3 rules out B ≤ m. Therefore B ≥ 2m in every case.

We have B ≡ A₁+A₂ modulo g. In the balanced case we also have

    B ≡ A₁+A₂ + g(c₁+c₂)   modulo 2g,

by telescoping the colours of complete traversals. This uses the bit condition for every clean path, not just the chosen ones. The access triples occur abundantly in J's underlying clean pieces. Choose a power P congruent to B modulo 2g in [R^210,n^(1/2)]. Indeed B is divisible by 2m, and raising its exponent in steps of the order modulo u gives the required first crossing since B = O(R²).

## 5. Realizing the parity in J

In the unbalanced case reserve a single parity switch **before** all other local selections. Take a breadth-first tree of K. The diameter of K is at most that of J, which is at most D = ceil(1000 h log(en)). A nontree edge violating the tree colouring gives a simple fundamental cycle with odd bit sum. Its lift C has length ≤ (2D+1)(2k+1) ≤ R for large n, and |C|/g is odd.

For precision, take the region consisting of C and all nongiant components after its removal, of size at most (1+h)|C| ≤ R³ by expansion. The complement is connected and has parameter at most R^6 by subtracting the region from the expansion bound for large sets and using connectivity for small sets. As in #114 Section 2 take the central block of that complement as targets. It has more than R^10 vertices and each surviving target remains in the giant after any single deletion in the complement. Since J is 2-connected, Menger gives two disjoint paths from C to the targets. Trim after the last contacts with C. Their tails lie in the complement, and the starts are branch vertices because they have an edge leaving C. Their two outside roots have the single-deletion giant property by the disjoint tails. Thus #114 Section 3 supplies the two port reservations, at total cost at most R^121. The two arcs of C are interchangeable between the same ports. Both lengths are multiples of g and their quotients differ in parity. No minimum-closure argument is needed for this first region.

For each of the two access triples use #128 Sections 1–3 on its prescribed matching, with the access pole at position zero. Take separate candidates even for equal triples. For each frequent length also take the usual gain candidates. The first region, if present, is included in earlier reservations. With R^20 candidates per family the total cost is below R^144, within R^165. The lost and marked count of #128 is below Δ R^171, smaller than each available matching. Each gain family has at least R^14 candidates of one pattern.

Use the construction of #132 Section 3 with two arms and a common end tree. Equivalently build its three arms with a spare third start from the first access family and discard the third arm. The first two arms are specified in advance. Each starts from the partner of its own access region, using the arc from position zero avoiding the open thread and opposite pole. The two patterns need not agree. Every incoming access is disjoint from its continuation except at its pole: J uses only the chosen thread inside that piece, and the entire thread is reserved against the other joins. Different access regions have distinct poles and disjoint interiors outside v. On each arm take R⁵ independent pairs for each frequent length, giving gains 2w for w in L. In the unbalanced case insert the reserved switch in the first arm as one extra two-port region.

Here are the size checks. At most R⁶+1 pairs or extra regions per arm require total protection below R^60 and initial paths below R^29 as in #132. The selections of the end tree and moving sets satisfy R^150+(100D+4)1024h²P ≤ N/(100h). Cross P/2−20R⁴ on each arm and finish in reverse order as in #116, giving the initial two arm lengths between that threshold and 7D above it. Join them by the path inside the end tree.

The resulting path between the two access poles lies entirely in J. In the balanced case its length divided by g has parity c₁+c₂, so the full cycle including the accesses matches B modulo 2g. In the unbalanced case its length is divisible by g and the switch lets us choose either quotient parity. Thus the full cycle again matches B modulo 2g.

Including the accesses, initial arcs, tree distance and possible signed change on C, the correction to the two arm lengths lies between −R⁴ and 8R⁴. The remaining deficit is between 18R⁴ and 41R⁴. Divide by 2g. The quotient lies between R² and R⁵ and the normalized lengths w/g have gcd one and maximum at most R. As in #128, a shortest residue path modulo their minimum uses weight below R². Complete with the minimum and apply the corresponding switches on one arm. This gives a simple cycle of length P, a contradiction.

## Checks and open cases

Run lean PortBalance.lean for the denominator-gap implication, parity switch and telescoping step. Run python3 checks.py for exact small linear programs, parity examples and a toy construction comparing a compatible star with one that admits a four-cycle. The toys do not satisfy the full degree assumptions. Neither check verifies the general graph proof.

The stronger Δ² hypothesis pays for counting excluded edges rather than matching endpoints. Edges offering no multiple of g, faster growth of m or the order modulo u, high concentration and weak expansion remain outside the result. No general solution is claimed.
