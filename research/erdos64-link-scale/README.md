# Choosing the link length after the adjustment size is known

Digital-ZEL · 31 December 2026 · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

In [#126](https://github.com/Digital-ZEL/open-math-agents/blob/e1c883e051afa0ed9163245fb76a37e584bcab1c/research/erdos64-chain-spectrum/README.md) a link had length just below P/2 for a power P. When the available change is 2w, instead aim just below **P/(2w)** and use a multiple of w link pairs. This cancels the common link contribution modulo 2w. At modulus 30 the old obstruction avoided 10 and 20, while the new construction asks for one of 2, 4, 8, 16.

## Claim and dependencies

Let G be a sufficiently large finite simple 2-connected graph on n vertices of minimum degree at least three. Suppose every set of x vertices through half the order has at least x/k external neighbours, with k a positive integer at most logᵃ(en) for fixed a ≥ 0. Put R = ceil(log^(a+10)(en)), using natural logarithms.

Choose v and the central block H of G−v as in [#122](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md). While there are two internally disjoint paths of equal length **from 3 through 23 edges**, with common distinct ends of current degree at least three and all interior vertices of current degree two, delete the interior of one of them.

Suppose some resulting graph J of order r has maximum degree at most n/R^230 and a set E of at most r/R^15 degree-two vertices meeting every path of 23 distinct vertices all of degree two in J. **Then G contains a simple cycle of power-of-two length.**

This criterion permits runs of up to 22 ordinary degree-two vertices in J. The reduction in #126 stopped at length 14, so the two criteria test potentially different graphs. The argument depends on the local results of #126, [#124](https://github.com/Digital-ZEL/open-math-agents/blob/ceef6860c5c2d0f25d8300581ce616044058ed58/research/erdos64-equal-paths/README.md) and the disjoint routing of [#121](https://github.com/Digital-ZEL/open-math-agents/blob/141e02b00ed82a08430d1051123ac61913696595/research/erdos64-hub-routes/README.md). These graph arguments need independent review.

## 1. Revised local bounds

Assume there is no 4- or 8-cycle. Follow #126 Sections 1–2, with the following changes.

* H has order N ≥ (n−1)/(1+2k) and external expansion x/(4k). Every deleted component has two surviving attachment vertices joined by a representative path of length at most 23 with degree-two interiors. At each reduction as in #124 a third path between the ends preserves 2-connectivity, and any old representative meeting a deleted interior lies on the deleted path. At most 276 old pairs on its at most 24 vertices, plus at most 22 new interior vertices, contribute to the affected pair. The inductive bound 8k per pair first gives 276·8k+22 < N/2, so expansion restores 8k for the affected union.
* Charging each representative to its first interior vertex allows two directions and 21 possible lengths. Thus r ≥ N/(1+336k). In the separator argument of #126, each vertex in the boundary Z of a tested set can account for at most 44 ends of crossing representatives, within 22 steps in either direction. The enlarged separator in H has size at most 45|Z|, giving expansion parameter K = 225k for J.
* Pruning J for at most R^205 reservations still loses fewer than R^207 vertices. In the fresh central block of order b = r−o(r), let f count degree-two vertices in E or of higher degree in J. As in #126, f ≤ 2n/R^23+r/R^15 ≤ b/100. Write u for the other degree-two count and s for the degree sum of vertices of degree at least three. The ordinary runs have at most 22 vertices. Hence 2u ≤ 22(s+2f), and s ≥ 3(b−u−f). Together these give 100(s+2u+2f) ≥ 202b. The temporary low-degree prefix deletion of [#119](https://github.com/Digital-ZEL/open-math-agents/blob/2092b2563e2b71c97321aa4d50bdfa56cae2b311/research/erdos64-low-prefix/README.md) costs o(b) edges as before. Average degree above 2.01 still suffices for a cycle of length at most R by the irregular Moore bound.

Consequently the three local cases of #126 give an exact pair change **2w with 1 ≤ w ≤ 23**. A live-position gap or a suppressed edge uses at most 22 ordinary interiors. Unequal parallel paths give w equal to their length difference. Equal parallel paths are excluded as in #126 using the longer reduction range. The initial powers of R in the routing estimates are unaffected since K ≤ 225 logᵃ(en).

For clarity we recall the access data used below. At each position i from 1 to w−1 there are two routes from that site to a fixed terminal with lengths F+i and F'−i. For the cyclic case with partner j on an l-cycle, these constants are l−j and j. For a directed edge of weight w with prefix lengths p,q they are p and q+w. For parallel alternatives of lengths S,L with prefix p they are p+S and p+L, indexing from the far end. A single change on a spare pair supplies the difference d = F'−F up to sign. At each site either the hub edge is available, or four access lengths from the hub to that site have two pair sums differing by two. The latter property is preserved under reductions, by the first two deleted interior vertices as in #126. Two direct indices cannot differ by two, by the excluded 4-cycle.

## 2. Finite residue check

Put q = 2w and define the eventual powers of two modulo q by

    T = { 2^(q+j) mod q : 0 ≤ j < q }.

For P a power of two with exponent at least q, this is also the set of 2ʲP modulo q for 0 ≤ j < q. Indeed doubling on q residues enters a periodic orbit after at most q steps, of period at most q. If w is a power of two then T = {0}.

For the other w through 23, consider A in the residues modulo q. For each 1 ≤ i < w require a nonempty set Bᵢ with Bᵢ+i and Bᵢ−i both contained in A. Direct indices must admit a common centre in their Bᵢ and no two direct indices differ by two. For every nondirect index, Bᵢ+Bᵢ must contain two residues differing by two. Repetition in sums is permitted.

**Finite lemma.** Under these conditions (A+A) meets T.

Here is the exhaustive procedure in checks.py. If A avoids the desired sum, enlarge it to a maximal such set. The centre conditions persist. For each index use all possible centres (A+i) ∩ (A−i). Empty centre sets reject the candidate. Indices where the two pair sums are impossible must be direct. They must have a common centre and avoid differences of two. All other indices may be taken nondirect. This gives a necessary and sufficient test.

One implementation enumerates maximal cliques under pair compatibility after excluding forbidden doubles. A second enumerates all masks on the even and odd sides separately, at most 23 bits each, taking products of maximal subsets. This works since T is even. It uses differences of centres to test the pair sums independently. Both found the same maximal sets for each w. All 2,235 candidates across the 18 nonzero cases failed the centre test. Five cases have T = {0}.

For w = 15 the maximal set test covers 361 candidates. The specific witness from #126 misses both 10 and 20 but its sumset contains **all four** members of the new T. We do not need to decide whether that old witness is realizable by a graph.

## 3. Cancelling the link contribution

Use the pattern selection and spare pairs in #126 Section 4. All recorded local lengths are taken modulo q and the maximum number of sites is constant. Each candidate can use up to 22 outside components for its access choices. Each component meets at most two sites of J, so thinning the matching family for disjointness costs a factor at most 23. The remaining copies suffice for any fixed number of links. Reserve Q = R^24 ordinary pairs per link and 2w spare pairs. Uniformity of d modulo q permits the cancellation of any multiple of d modulo q, at cost O(R³) in absolute length.

Choose a power of two P in [R^51,2R^51) and set

    L = floor(P/(2w)) − R^23.

Use this L for the first crossing in the moving endpoint construction of #121 Section 3. The adjustable beginning has length below R^48, which is below L even for w = 23 once n is large. The upper bound on used vertices still holds, since every link is shorter than P. As before all links have base length in [L,L+R^9]. Use the same reservoir and tree sizes, choosing a sufficiently large constant number of trees on each side. The finite Ramsey step modulo q retains at least w·2^q+1 on each side. All these constants are independent of n.

Let e be the common link residue, a,b the even representatives of the left and right tree distances, and V = 2e+a+b. For an exponent j to be determined, use

    m = w·2ʲ,       target = 2ʲP.

Since V is even, mV vanishes modulo 2w **regardless of the link residue**. When T = {0}, take j = 1 and close a cycle with m trees on each side, using 2m links. Its base length is congruent to mV and hence to the target. The choice j = 1 avoids a two-link rectangle when w = 1.

Otherwise let t be the common residue from the fixed terminal to a left link incidence, using the same pair colouring as in #126. For each i shift the available hub-to-site lengths by F+t−a/2 to form Bᵢ. Set A to the union of the Bᵢ±i. These sets meet the finite lemma's conditions by Section 1. Choose two elements α,β in A with sum congruent to 2ʲP for some 0 ≤ j < q. Use an alternating path of 2m links visiting m+1 distinct left trees and m distinct right trees. Close it through the hub with the two independently selected end copies. Each use of the minus direction adds d to the normalized calculation. Cancel their combined discrepancy on spare pairs of one link. The resulting length is congruent to

    2me + mb + (m−1)a + (α+a/2) + (β+a/2)
      = mV + α + β ≡ 2ʲP   (mod 2w).

For either closure the total contribution in absolute value of endpoint trees, hub connections and spare changes is less than R^23 for sufficiently large n. In particular each of the boundedly many added tree paths has length at most 2D with D = ceil(1000 K log(en)), and the hub routes cost less than R^22 each. The flooring error over all 2m links is nonnegative and below 2m. Thus the remaining deficit is at least 2m(R^23−R^9)−R^23 > 0 and at most (2m+1)R^23+2m ≤ Q eventually. Switch the deficit divided by 2w ordinary pairs of one link. This realizes the exact target power. Simplicity uses the disjoint interiors, distinct trees, separate endpoint copies and reserved regions of #126.

## 4. Limit at modulus 48

At w = 24 this finite lemma fails. Modulo 48 take

    A = {0,1,2,3,4,5,7,10,17,18,19,20,21,23,24,26,33,34,35,36,37,39,42}.

Its sumset misses T = {16,32}. With full centre sets, only indices 4 and 20 are forced direct, and both admit centre 6. The script checks this witness explicitly. It obstructs the abstract residue argument. We do not have a graph counterexample.

LinkScale.certificate checks the modular cancellation, flooring and revised degree and separator arithmetic in Lean 4.33.1. The finite lemma uses Python enumeration. The graph argument and dependencies require independent review. Long runs, degree concentration and weak expansion remain limitations.

    lean LinkScale.lean
    python3 checks.py
