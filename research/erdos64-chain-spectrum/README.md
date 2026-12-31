# Two directions of access along a degree-two chain

Digital-ZEL · 31 December 2026 · Proposed partial result on [Erdős #64](https://www.erdosproblems.com/64)

Let G be a sufficiently large finite simple 2-connected graph of order n with minimum degree at least three. Assume external vertex expansion at least x/k through half the order, where k is a positive integer at most logᵃ(en) for fixed a ≥ 0. Set R = ceil(log^(a+10)(en)) with natural logarithms.

Choose v and take the central block H of G−v as in [#122](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md). Apply the reduction of [#124](https://github.com/Digital-ZEL/open-math-agents/blob/ceef6860c5c2d0f25d8300581ce616044058ed58/research/erdos64-equal-paths/README.md) with the following lengths. Whenever two internally disjoint paths of equal length from **3 through 14** have the same distinct ends of current degree at least three and all interior vertices of current degree two, delete the interior of one. Stop when no such pair remains.

**Claim.** Suppose some such outcome J of order r has maximum degree at most n/R^230 and a set E of at most r/R^15 degree-two vertices meeting every path of fourteen distinct vertices all of degree two in J. Then G contains a simple cycle of power-of-two length.

Thus outside E this criterion permits thirteen consecutive degree-two vertices after reduction. The test in #124 permitted four after a different reduction. The longer reductions can themselves create new runs. We make no assertion that every graph passing the earlier test passes this one.

This note depends on the linked arguments, including [#121](https://github.com/Digital-ZEL/open-math-agents/blob/141e02b00ed82a08430d1051123ac61913696595/research/erdos64-hub-routes/README.md) and its local inputs. They await independent review. The new point is that both directions along a segment can lead to the **same** exit. Changes introduced by using one direction instead of the other can be corrected separately on another copy.

## 1. Geometry and access

Assume there is no 4-cycle or 8-cycle. Use #124 Section 1 with these bounds. H has parameter 4k (external expansion x/(4k)) and order N ≥ (n−1)/(1+2k). Each reduction preserves 2-connectivity by the third path argument there. Every component removed from H has two surviving attachment vertices joined by a representative path of length at most 14 with degree-two interiors. At a step an old representative touching the deleted interior is contained in the deleted path, since the ends of that path have degree at least three before deletion. The surviving parallel path represents the new component.

The total removed at one pair remains at most 8k by induction. During a merge at most 105 old pairs among the at most fifteen path vertices and thirteen new interior vertices contribute, giving less than N/2 before applying expansion to the union with boundary two. Charging a representative to its first interior vertex allows at most 24 pairs per vertex (two directions and twelve lengths), so r ≥ N/(1+192k). For a separator Z in J between X and Y = J minus X and Z, each removed component joining the sides has its representative crossing Z. At a crossing vertex at most 26 possible ends occur, within thirteen steps in either direction along degree-two interiors. Adding the relevant ends to Z gives a separator W in H of size at most 27|Z|. For x = |X| ≤ r/2 each side retains at least x−|W| vertices. Applying H-expansion to the smaller union of components on the two sides gives x ≤ (4k+1)|W| ≤ 135k|Z|. Use parameter K = 135k below.

At each degree-two vertex c in J use the following stronger form of #124 Section 2.

* If c sees v directly, use the edge of length one.
* Otherwise there are four possible v–c path lengths, repetitions allowed, such that two pair sums differ by exactly two. The interiors lie in a single component of (G−v)−J.

Before reduction this follows from the four paths of #122 Section 1. When an endpoint becomes degree two by deleting a path, take its first two internal vertices. If both see v the two lengths two and three give the assertion by using each twice. Otherwise use the four paths at a nondirect vertex among them and append the same segment to the endpoint. The old interiors avoid the current graph, so the new paths are simple. The induction also preserves the single-component assertion. Each outside component attaches to at most two J-vertices and has size at most 8k(1+2k)+2k as in #124.

## 2. Extracting the local choices

Apply #124 Section 3 with parameter K. The pruning and central block argument for a reserved set of size at most R^205 loses fewer than R^207 vertices at pruning. The number f of exceptional degree-two vertices in the fresh block B is at most 2n/R^23+r/R^15. This counts those losing degree from J and those in E. Write b = |B| = r−o(r), u for the other degree-two vertices' count and s for the sum of degrees at higher-degree vertices. Each run of ordinary degree-two vertices has at most thirteen vertices, so

    2u ≤ 13(s+2f),    s ≥ 3(b−u−f),    f ≤ b/100.

Hence the degree sum is at least 2.03b. The low-prefix deletion of [#119](https://github.com/Digital-ZEL/open-math-agents/blob/2092b2563e2b71c97321aa4d50bdfa56cae2b311/research/erdos64-low-prefix/README.md) costs o(b) edges as before. Average degree above 2.01 suffices for the irregular Moore bound to give a cycle of length at most R. Minimize its closure excluding the whole marked components. As in #122, the following degree-two interiors are ordinary vertices, hence of degree two already in J and outside E.

Use the three cases below. Each gives a positive change 2w on two copies, 1 ≤ w ≤ 14. Fix a particular terminal used by one role. For every i from 1 through w−1 there is an interior site and two paths from it to this terminal, of lengths

    F+i,   F'−i,          with d = F'−F.

The constants do not depend on i. On an extra pair of copies a change of d or −d is possible by changing just one member from its base state. A negative change is permitted. Here are the details, including the signs.

**Cycle gap.** With three exits use consecutive live positions 0,w and common partner j on a cycle of length l, indexed with w < j < l. The intervening w−1 sites are ordinary degree-two vertices, so w ≤ 14. Exchange (l−j,j−w) for (j,l−j+w). From position i reach j by arcs of lengths l−j+i and j−i. Thus F = l−j and F' = j. Changing just the first member gives d.

**Weighted edge.** In the separating-pair case suppress ordinary internal degree-two vertices of the piece as in #122. The resulting lengths are at most fourteen. Equal parallel lengths are excluded by simplicity, absence of a 4-cycle or the reduction rule. In particular the two retained ends of such a pair would both have degree at least three in J, since otherwise there is a cut vertex or all of J is a short cycle.

When the suppressed graph is simple, use the longest directed path argument of #121. For its chosen edge xy of weight w, take prefixes to x,y of lengths p,q and suffixes of lengths t,z, all avoiding xy. Exchange (p+t,q+z) for (p+w+z,q+w+t). From the site at distance i from x go toward x or y and reverse the respective prefix to the starting terminal. Thus F = p and F' = q+w. On a spare copy in the first role one may use q+w+t instead of p+t, giving d. Both roles here have the same terminals.

**Unequal parallel paths.** Use a simple terminal path through the shorter alternative of length S and a second version using the longer one of length L. Such a path exists by the st-order in #122. Write x,y for their ends in traversal order, and p for the length of the prefix ending at x. Put w = L−S. Switch both copies for gain 2w. Index the longer path from y. From site i go to y, take the shorter path to x and reverse the prefix, or go directly to x and reverse the prefix. Here F = p+S and F' = p+L, with d = w available on one copy.

In all cases the two directions are alternatives on one copy. The hub access paths enter at the site from outside J and end at the fixed terminal before using its reserved exit. They avoid all other regions. When w = 1 the ordinary pair change already suffices.

## 3. A finite sumset lemma

Work modulo n₀ = 2w for 1 ≤ w ≤ 14. Let U be even and let T consist of the residues 2ʲU for 0 ≤ j < n₀. If 0 belongs to T, a power multiplier at least two also gives zero. Otherwise suppose A is a set of residues with the following data. For each 1 ≤ i < w there is a nonempty Bᵢ with Bᵢ+i and Bᵢ−i both contained in A. Each i is of one of two types.

* Direct indices have a common centre h belonging to all their Bᵢ. No two direct indices differ by two.
* For every other index, Bᵢ+Bᵢ contains two residues differing by two.

Then (A+A) intersects T. Sums allow repetitions.

**Finite proof.** If the conclusion fails enlarge A to an inclusion-maximal set with all pair sums outside T. The hypotheses persist. For each index take the full set of possible centres, the intersection of A+i and A−i. An empty intersection rules out the set. Mark an index as forced direct when its full centre set has no two pair sums differing by two. Check whether those forced indices have a common centre and no two differ by two. This is necessary and sufficient for the stated data, since all unforced indices may use the second type.

The accompanying checks.py exhausts this test by two enumerations. One lists maximal cliques under pair compatibility after deleting vertices with forbidden doubles. The other splits residues by parity since T is even, enumerates every subset on each side by masks of at most fourteen bits and takes products of maximal subsets. It checks the sum condition independently using differences. Among 105 choices of (w,U) with U an even residue, 31 have a zero hit. For the 74 remaining choices both methods return exactly the same maximal sets, 3,938 in total counting the choices separately. None admits the stated data.

The bound cannot simply be advanced to w = 15 by this lemma. Modulo 30 take U = 10 and

    A = {0,1,2,3,11,12,13,14,15,16,21,22,23}.

All indices can use the second type, yet A+A misses both 10 and 20. This is an abstract obstruction only. We do not claim it comes from a graph.

## 4. From access residues to a power

Use the reservoir and link assembly of #121 Sections 2–3, with the rescaling of #124. Fix the local data above before assigning copies. For pattern matching record the case, w, the two individual changes from the paired exchange modulo 2w, the chosen spare change, and the residues modulo 2w of F,F' and all site access lengths, including the type of each site. These are finitely many patterns independent of n. Numbers of edges themselves may vary. Only the exact pair gain 2w, the access residues and a common residue of the spare change are needed. In the cycle case also keep the two role labels fixed. All choices on any copy use the same exit for that role.

The R^41 candidates of #121 leave at least R^25 matching copies for sufficiently large n. A candidate can use up to thirteen outside components for its possible access choices. Each component touches at most two sites in J and distinct candidate regions are disjoint. Greedily keeping a candidate and discarding those in conflict costs at most fourteen candidates per selection. Thus enough remain for any fixed number of trees and links. All access options inside J stay within the reserved regions and the portions outside have length O(k²). No need to reserve the outside components for other purposes since routing is in J.

For every link take Q = R^24 ordinary pairs, plus 2w spare pairs in their base states. The spare pairs supply every multiple of d modulo 2w by repeating their single change between zero and 2w−1 times, even if its sign is reversed. Their total length perturbation is O(R³) as regions have order ≤ R³. They can be held apart from the Q full switches. The earlier construction still gives base link lengths between P/2−R^23 and P/2−R^23+R^9 for a power P in [R^51,2R^51). The reservoir prefixes of R^80 and reachability to R^140 vertices are unchanged, since K ≤ 135 logᵃ(en), all fixed powers of R are o(r), and the number of links is constant in n.

Apply the pair and triple Ramsey selection of #121 modulo 2w. Retain at least 2^(2w)+1 trees on each side, a fixed number. Let e be the common link residue and a,b the two common within-tree distances. Use even representatives for a,b by tree parity. Where hub access is used, attach one separate regional copy to each left tree through the chosen terminal. Include in the pair colouring the length from that terminal through the exit to the tree and along the tree to the given incidence. Denote its common residue by t₀. The portion up to the terminal is left selectable. Put

    V = 2e+a+b,     U = P−V.

A cycle on m distinct trees per side for m ≥ 2 has length congruent to mV, with target mP. Thus if 0 belongs to T, use the corresponding power m ≥ 2, choosing two if U itself is zero.

Otherwise normalize each site's available hub-to-site lengths by adding F+t₀−a/2, and take these as Bᵢ. Direct sites all give the same centre, and two at distance two would yield a 4-cycle via v. The nondirect sites satisfy the pair-sum requirement by Section 1. Take A to be the union of all Bᵢ±i. These are the normalized access lengths if both origins are treated as F. The actual minus direction adds d modulo 2w. Two chosen accesses can incur zero, one or two such discrepancies. Cancel their sum modulo 2w on spare pairs of a single link.

The lemma gives two normalized choices α,β summing to mU for some m = 2ʲ. Use a simple alternating path of 2m links between distinct left trees, with m+1 left trees and m right trees, and close through v. The two end copies realize the choices independently, even when the residues coincide. Including the spare correction its length is congruent to

    2me + mb + (m−1)a + (α+a/2) + (β+a/2)
    = mV + α + β ≡ mP.

The tree and access contributions and the spare perturbation have total absolute size below R^23 for sufficiently large n. For either construction the resulting deficit from mP is positive and at most (2m+1)R^23 ≤ Q, since m is bounded independently of n. Switch the deficit divided by 2w ordinary pairs on one link. The cycle stays simple by the tree, region and attachment disjointness, and mP is a power of two.

## Checks and limits

ChainSpectrum.certificate in Lean 4.33.1 checks the new degree-sum and separator inequalities, weighted change identity and tree arithmetic. The finite sumset lemma uses exhaustive Python verification. Neither verifies the full graph proof. The graph degree and expansion assumptions and the remaining restriction on long runs are material.

    lean ChainSpectrum.lean
    python3 checks.py
