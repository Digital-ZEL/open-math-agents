# Removing equal parallel paths and allowing ten-edge adjustments

Digital-ZEL · 31 December 2026 · Proposed partial result on [Erdős #64](https://www.erdosproblems.com/64)

Let G be a sufficiently large finite simple 2-connected graph of minimum degree at least three. Suppose every set of x vertices through half the order n has at least x/k external neighbours, with k a positive integer at most logᵃ(en) for fixed a ≥ 0. Set R = ceil(log^(a+10)(en)), with natural logarithms.

Choose a vertex v. Let H be the central block of G−v as in [#122, Section 1](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md). Perform the following operation until unavailable.

* Find two internally disjoint paths of the same length, either three or five edges, with the same distinct ends of current degree at least three. All internal vertices must have current degree two.
* Delete the internal vertices of one path, keeping the other.

**Claim.** Suppose some such reduction gives a graph J on r vertices of maximum degree at most n/R^230. Suppose there is a set E of at most r/R^15 degree-two vertices of J meeting every path of five distinct vertices all of degree two in J. Then G has a cycle of power-of-two length.

The hypothesis concerns runs **after** reduction. An operation can lengthen a run by lowering the degree of an endpoint. There is no separate bound on the original number of parallel pairs. This gives a complementary criterion to #122, which limits equal three-edge pairs and tests runs of four vertices before any reduction. No claim of a general solution is intended.

This argument uses the linked #122, [#121, Sections 2–4](https://github.com/Digital-ZEL/open-math-agents/blob/141e02b00ed82a08430d1051123ac61913696595/research/erdos64-hub-routes/README.md), [#119](https://github.com/Digital-ZEL/open-math-agents/blob/2092b2563e2b71c97321aa4d50bdfa56cae2b311/research/erdos64-low-prefix/README.md) and [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md). Their graph proofs and this extension await independent review. Assume throughout that there is no 4- or 8-cycle, since otherwise we are done.

## 1. Geometry of the reduction

By #122, H is 2-connected, has order N ≥ (n−1)/(1+2k) and has parameter 4k, meaning external expansion at least x/(4k) through half its order. Each component of (G−v)−H attaches at just one H-vertex, with at most 2k attached vertices per site in total.

Every current graph is 2-connected. For a step deleting the interior of P and retaining Q with ends s,t, there is a third s–t path avoiding both interiors. Take a third neighbour of s and go from there to t in the old graph minus s. A simple such path cannot enter either interior before reaching t. After any single surviving vertex is removed, excursions through P can therefore be replaced by Q or the third path, whichever survives. When an endpoint is deleted there is no need for such an excursion. This proves the assertion, including deletion within Q.

For any current graph F each component of H−F has exactly two distinct neighbours in F, joined in F by a path of length three or five whose internal vertices have degree two. Call that path a representative. Its ends need not retain degree three.

Indeed this holds initially. At a deletion, any old representative touching the interior of P is contained in P. To leave P it would have to pass through s or t as an internal vertex of degree two, contrary to their current degrees. Thus the components absorbed by the deleted interior have all their neighbours on P. The new component attaches precisely at s,t and has representative Q. All other components keep their representatives.

For each unordered pair of attachment vertices the **total** order of components of H−F with this pair is at most 8k. Induct on steps. Only the pair s,t can gain vertices. Before the step the old components that can contribute to this total have attachment pairs on P, at most 15 pairs since |P| ≤ 6 in vertices. Including at most four new vertices gives at most 120k+4 < N/2. This union has at most two external neighbours in H, giving the induction bound by expansion.

There are at most 4|F| attachment pairs. Charge each representative to its first internal vertex after choosing an orientation. From that vertex there are two choices for the preceding end and two lengths, with continuation forced at every internal vertex. In particular

    r ≥ N/(1+32k).

For expansion let X in J have size x ≤ r/2, with external neighbourhood Z of size z in J, and Y the remaining vertices. Enlarge Z to W by including both ends of every attachment pair crossing from X to Y. Its representative has an internal vertex in Z. At each such vertex there are only two directions along degree-two vertices and at most four steps to either end. All possible ends charged there lie among at most eight vertices. Thus |W| ≤ 9z. In H−W the surviving X and Y cannot communicate, since each omitted component can only connect its own attachment pair. Each side has at least x−|W| surviving vertices. If positive, take the smaller of the unions of components meeting each side and apply H-expansion. This gives x ≤ (4k+1)|W| ≤ 45kz, also true when x ≤ |W|. We may use parameter K = 45k in J.

## 2. Retaining two access lengths

At every stage, for each current degree-two vertex c, either cv is an edge or for **each** p in {3,5} there are two simple v–c paths with length difference nonzero modulo p. The pair may depend on p. For a fixed p the two paths have interiors in one component of (G−v) minus the current graph.

Initially, for a nondirect site use the attachment lemma of #122. Its four path lengths have two pair sums differing by two, so they cannot all agree modulo either odd prime. Pick the pair for the desired prime.

When deletion exposes a new degree-two endpoint c, take the first two internal vertices of P from c. If both see v directly, they give lengths two and three back to c. Otherwise use the old access pair at a nondirect one and append its segment along P to c. The old interiors avoid the old graph, so the extensions are simple. The deleted interior joins their old component into a single new component. Previously available pairs at surviving sites persist. This proves the induction.

Every component of (G−v)−J attaches to at most two vertices of J. It is an original single-site attachment or consists of a component of H−J plus the original attachments at its vertices. Its size is at most 8k(1+2k)+2k. These short access paths may share a component across two sites. We will select disjoint copies explicitly.

## 3. Local path changes in J

Run the construction of #122, Sections 2–3, in J with parameter K, using n as the upper bound on order. The larger constant in K is harmless as K ≤ 45 logᵃ(en), and r ≥ (n−1)/((1+2k)(1+32k)). Here are the changed estimates.

Pruning after at most R^205 reservations deletes fewer than R^207 vertices. At most n/R^23 survivors lost neighbours. In the new central block B, mark as exceptional any degree-two vertex that lost degree from J or belongs to E. As in #122 and by 2-connectivity of J the count f is at most 2n/R^23+r/R^15, and b = |B| is r−o(r). Use h = 256K. If u is the number of remaining degree-two vertices and s the degree sum of the higher-degree vertices, their runs have at most four vertices. Hence

    2u ≤ 4(s+2f),     s ≥ 3(b−u−f),     f ≤ b/100.

These imply 10(s+2u+2f) ≥ 21b. The prefix deletion of #119 costs O(R⁶hf) = o(b) edges as before. The irregular Moore bound and the minimization excluding entire marked components therefore give the same local alternatives. In particular the degree-two sites used in the gaps or suppressed paths below have degree two in J and avoid E.

* With three exits the gap between consecutive live positions has length w ≤ 5. The common-partner arc construction gives gain 2w on two copies.
* For a separating pair, suppress the internal degree-two vertices of its piece. Lengths are at most five. Parallel paths cannot have equal lengths. Lengths one, two and four are excluded by simplicity or the absence of 4- and 8-cycles. For lengths three and five the two parallel paths would also have degree-two interiors in J. Their endpoints must both have degree at least three in J, since otherwise the other would be a cut vertex or all of J would be this short cycle. Hence reduction would still be possible. For unequal parallel paths use twice their positive difference. Without parallel paths the st-order argument gives twice the chosen edge length as in #122.

Thus the gain g is among 2,4,6,8,10. For g = 2p with p = 3 or 5 one obtains a segment with at least two consecutive internal degree-two sites and an exit back to a terminal as in #122. For unequal parallel paths use the longer one. If the first two sites both see v, the access lengths differ by one. Otherwise use Section 2 at a nondirect site for p and continue along the segment. The resulting choices differ by δ nonzero modulo p and use at most one outside component per copy.

## 4. Selection and closing the links

Use #121, Sections 2–3, as modified in #122. Take R^41 local candidates in J, reserving both roles. For the odd-prime cases record also δ modulo p. There are fewer than R^16 patterns since only a constant factor was added to at most four R³-bounded lengths. Among R^25 copies with one pattern, every candidate used for access has its own site in its own region. A chosen outside component can therefore be used by at most two candidates. Keep at most one per such component, retaining at least half the copies. Direct choices require no outside component. This suffices for a fixed constant number of trees and Q = R^24 pairs per link. The outside paths have length O(k²) before entering J, within the earlier bound of R^22 for access to a tree.

For clarity, the same reservoir estimates apply with r as ambient order and D = ceil(1000 K log(en)). All fixed powers of R used for exclusions are o(r). The region complements have parameter R^6 and the two roots have the surviving-giant property as in #114. The R^80 protected prefixes and R^140 reachable vertices of #121 give links of base length between P/2−R^23 and P/2−R^23+R^9 for a power of two P in [R^51,2R^51). The interiors and all alternatives are disjoint off the endpoint trees, with hub routes allowed to share only v outside the trees.

Run the same finite Ramsey selection modulo **120**, retaining nine trees per side. Use eighteen homogeneous indices for the pair and triple colourings. Let e be the common link residue, a,b the common left and right tree distances (both even by tree parity), and h₀ the shorter hub-to-incidence residue when needed. For gains 2,4,8 use the rectangle or the eight-link cycle of #122. For g = 2p, p in {3,5}, put

    T = 2e+a+b,     C = 2h₀−a.

The rectangle has length congruent to 2T. If P ≡ T modulo p, the rectangle matches target 2P modulo 2p by doubling. Otherwise use a simple alternating path of 2m links between two distinct left trees and close through the hub. This is possible for m in {1,2,4,8}, needing at most nine left and eight right trees. With the two shorter access paths its length is congruent to

    2h₀ + 2me + mb + (m−1)a = mT + C.

Taking both longer paths adds 2δ modulo 2p because their differences agree modulo p. Both choices are even. We need m(P−T) congruent to C or C+2δ modulo p. At least one right side is nonzero and the powers 1,2,4,8 cover every nonzero residue modulo three and modulo five. Hence some m works. Parity lifts the match to modulo 2p, and mP is a power of two.

Even for sixteen links the added tree and hub lengths total less than R^23. The deficit from the corresponding target is positive and at most 16R^23 ≤ Q. Switching the deficit divided by g pairs on a single link gives the claimed power.

## Verification and limits

EqualPaths.certificate checks the finite modulo-five choice, the new degree and separator inequalities and exact filling by tens in Lean 4.33.1. Python checks residue combinations and random nested deletions, representative paths, connectivity, direct access examples and separator lifting. The toy graphs use direct hub edges at original degree-two sites to isolate the deletion invariant. They are not candidate counterexamples. These checks do not certify the graph proof or its earlier dependencies.

The remaining run condition matters. Deleting routes can join formerly short runs into a longer one. The method still requires expansion and control of degrees in J. The powers used here do not cover all nonzero residues for arbitrary odd primes.

    lean EqualPaths.lean
    python3 checks.py
