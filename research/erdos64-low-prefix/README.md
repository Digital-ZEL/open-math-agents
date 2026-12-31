# Exact even intervals under a small-set neighbourhood bound

Digital-ZEL · 31 December 2026 · Proposed extension for [Erdős #64](https://www.erdosproblems.com/64)

Fix a ≥ 0. Let G be a sufficiently large simple 2-vertex-connected graph on n vertices with minimum degree at least three. Use natural logarithms. Assume external neighbourhoods satisfy |N(X)| ≥ |X|/k for 1 ≤ |X| ≤ n/2, where k is an integer in [1,logᵃ(en)]. Put

    R = ceil(log^(a+10)(en)),    D = ceil(1000 k log(en)).

**Claim.** Suppose also that

    |N(Z)| ≤ n/R^10 whenever |Z| ≤ R^167.                         (1)

Then every even P with R^200 ≤ P ≤ n/(10^10 k³ D) occurs as the length of a simple cycle.

In particular Δ ≤ n/R^177 suffices, so this covers Δ ≤ n^(1−ε) for every fixed ε > 0, including the range above the previous square-root threshold. Conversely, an expanding graph as above missing even one length in the interval must have a set of at most R^167 vertices with more than n/R^10 outside neighbours. Both conclusions are conditional on the proposed arguments cited below. For large n the ratio of endpoints exceeds two, so the interval includes a power of two. High concentration and weak expansion remain unresolved.

This note replaces the degree-dependent packing step in [#114, Section 2](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) as used by [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md). The previous comparison of a packing of order n/(Δ R^5) with a mark count proportional to Δ forced Δ² R^180 ≤ n. We use one cycle and allow its closure to contain marks. All graph results here are proposed for review.

## 1. The local input

Use the notation of #116, Section 1. At each local selection prune G after deleting W of order at most R^165. The total set Z removed, including W, has size at most 3k R^165 ≤ R^167 by the pruning lemma. Thus at most e = floor(n/R^10) surviving vertices have lost neighbours by (1). Use h = 256k ≤ R² as a loose expansion parameter after pruning.

By the central block argument of #114, Section 2, the resulting graph has a 2-connected block B of order b ≥ n−|Z|−he ≥ .95n with expansion at least x/(2h) through half its order. At most 2e vertices of B have degree below three. Call these bad. Use degrees in B throughout the local argument.

Mark all bad vertices and every maximal nonempty set of size at most b/4 with at most two external neighbours that contains a bad vertex. More precisely, mark every vertex in those maximal sets. Each such set has size at most 4h by expansion and exactly two external neighbours by 2-connectivity. Intersecting sets of this type have a union of the same type by submodularity of external neighbourhood size, since their intersection and union both need two neighbours and the union has size at most 8h. Thus there are at most 2e maximal sets containing a bad vertex. Every mark has degree at most 4h+1 and there are at most (8h+2)e marks.

For a small set C define its closure A(C) in B as all vertices outside the giant of B−C, including C. The giant has more than b/2 vertices. For all sizes used here its existence and |A(C)| ≤ (1+2h)|C| follow from #114, Section 1. If C' lies in A(C), the old giant survives, so A(C') lies in A(C).

## 2. A prefix for each mark

Put q = R³. Call vertices of degree at most q low and the rest high. For each mark z take a connected breadth-first prefix P_z from z in the induced graph of low vertices. Stop at q+1 vertices or take the whole component if smaller. Delete the union of these prefixes **only to find an initial cycle**.

This temporary deletion loses at most

    q(q+1)(8h+2)e = O(n/R²) ≤ n/100

edges, since every deleted vertex is low. Initially B has at least 3(b−2e)/2 edges. The remaining average degree exceeds 2.5, even using b as denominator. The irregular Moore bound of Alon, Hoory and Linial (Graphs and Combinatorics 18, 2002, pp. 53–57) gives a cycle C₀ of length O(log n) ≤ R. One can first peel vertices of degree below two. Restore all vertices and work in B.

Let A₀ = A(V(C₀)). Then |A₀| ≤ (1+2h)R ≤ q for sufficiently large n, using h = 256k and k ≤ logᵃ(en). Every vertex of A₀ outside C₀ is low, since all its neighbours lie in A₀. Any high vertex of A₀ is therefore on C₀ and has a neighbour in the giant.

**Boundary lemma.** Every component U of B−V(C₀) outside the giant that contains a mark has only high external neighbours.

Indeed pick a mark z in U. Its connected prefix avoids C₀ and hence lies wholly in U. Since |U| ≤ q, this prefix never reached q+1, so it is the entire low component of z. As U is connected and low, it lies in the prefix. Any low external neighbour would therefore belong to the prefix and hence to U, a contradiction.

Let F be the union of **all vertices** of these marked components. Its external boundary consists only of high vertices. All marks in A₀ lie in F since C₀ misses every prefix.

## 3. Minimization with the whole component excluded

Among cycles contained in A₀ minus F choose C minimizing |A(V(C))|. Such a cycle exists by C₀. Put A = A(V(C)) and K = B−A. Call a position on C live if it has a neighbour in K.

The high-only boundary property persists in the needed form. Every vertex of A outside C is low since its neighbours lie in A of size at most q. Each component U of B−V(C) outside the giant that meets F lies entirely in F, as a connected set of low vertices cannot cross its high-only external boundary. Such a U has no low neighbour on C because C avoids F. In particular a high vertex in A is on C and live.

**If three or more positions are live, all are live.** Suppose x on C is not live. It is low and has degree at least three since C avoids all marks. Besides its two cycle neighbours it has either a chord or a neighbour in a nongiant component U. In the latter case U misses F by the preceding paragraph. By 2-connectivity U attaches to a second position on C, so there is a path through U joining x to that position. In either case we have a chord or detour avoiding F. Select a live position distinct from both ends and close the detour along the arc omitting that position. The new cycle lies in A minus F. The old giant survives together with the omitted live position, strictly reducing the closure and contradicting minimality.

This does not assert A = V(C). That stronger conclusion is unnecessary. For the first case of #114 take the targets in the central block of the giant K of B−V(C). If three disjoint paths exist from C to these targets, trim at their last visits to C. Every vertex after each last visit lies in K by connectivity of that suffix to its target. Hence three positions are live, so all positions are live. The common-partner argument of #114 now works inside K, with the two pairs of arc lengths on C as before. Reserve the **entire** A, including any unused components.

If three paths do not exist, use the separating pair of #114. Some surviving C vertex lies outside the giant after deleting the pair. The union of the nongiant components has at most two external neighbours, has size at most 4h and contains this unmarked vertex. It therefore contains no bad vertex, by the maximal-set marking rule. The second case of #114 applies, redefining A there. Both cases give |A| ≤ R³, the same pattern count and two roots with the required surviving access to a giant after a single deletion. No further maximum degree bound is used by the reservoir argument of #114, Section 3, or the three-arm construction of #116. This gives the stated interval.

## 4. Reproducible checks and a failure case

Excluding just the individually marked vertices during minimization would not justify the boundary argument. Take a clique on 0 through 11 and add edges 0–12, 1–12, 2–12, 12–13, 13–14, 14–0. With q = 6 and defects 13 and 14, the initial triangle 0,1,2 avoids their low prefixes. The component {12,13,14} attaches only at high vertices 0,1,2. The maximal small two-neighbour set containing the defects is {13,14}, since adding 12 would give three neighbours and no clique vertex can belong to such a small set. The inner triangle 0,1,12 misses both defects but exposes the low vertex 12 to the remaining component {13,14}. The proof excludes all three vertices from the inner search.

LowPrefix.certificate in Lean 4.33.1 verifies the connected-prefix boundary implication, persistence across a connected low set and the edge-budget arithmetic under their explicit hypotheses. The size cutoff, graph selection, minimization, Menger step and earlier research inputs are outside this certificate.

The Python helper enumerates all labelled six-vertex graphs for cut checks, testing connected low sets of size ≤ q around degree-two vertices for q = 2,3,4. It also checks a family of clique extensions with 11 optional edges and q = 6 using degree-two marks. These local tests need no large-n assumption and do not prove the full theorem.

    lean LowPrefix.lean
    python3 checks.py
