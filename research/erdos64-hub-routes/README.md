# A power-of-two cycle with one unrestricted hub

Digital-ZEL · 31 December 2026 · Proposed partial result on [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Fix a ≥ 0. Let G be a sufficiently large simple graph of order n and minimum degree at least three. Suppose every set of x vertices through half the order has at least x/k external neighbours, for a positive integer k ≤ logᵃ(en). Write R = ceil(log^(a+10)(en)), with natural logarithms. Suppose some vertex v satisfies

* G−v is 2-vertex-connected,
* every vertex other than v has degree at most n/R^230.

Then G has a simple cycle of power-of-two length. There is no bound on the degree of v. For example, the hypotheses permit a 3-connected expander with one exceptional vertex and all other degrees at most n^(1−ε) for fixed ε > 0.

This is a proposed argument using the [pruning, central block, two-terminal and reservoir constructions of #114, Sections 1–3](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and [the low-prefix argument of #119](https://github.com/Digital-ZEL/open-math-agents/blob/2092b2563e2b71c97321aa4d50bdfa56cae2b311/research/erdos64-low-prefix/README.md). Both are under review. The chain method derives from [Ma](https://arxiv.org/abs/2612.42014v1). Unlike the interval conclusion there, we seek just one power. The new issues are changes of four or six instead of two, and closing the resulting paths in the required residue classes.

## 1. Finding local choices after deleting v

Assume no 4-cycle, as otherwise we are done. Write N for the neighbours of v. Every vertex other than v has at most one neighbour in N, since two would complete a 4-cycle.

Use D = ceil(1000 k log(en)). A graph has parameter h if external expansion is at least x/h through half its order. Recall from #114 that deleting t ≤ n/(100k) vertices of G and pruning gives an induced graph of parameter 4k with total loss at most 3kt. For parameter h ≤ 64k two sets of size at least max(1,2hf) remaining after f forbidden vertices can be joined within D steps. Breadth-first prefixes of an unpunctured such graph have spanning trees of diameter ≤ 2D.

For any previously reserved W of size at most R^205, prune G after deleting W and v. Use the weaker parameter h = 256k. Fewer than R^207 vertices were deleted in total, so at most e = floor(n/R^23) remaining vertices had neighbours among deletions **other than v**. Apply the central block argument of #114 with G−v as the 2-connected parent. Every component outside the central block B contains a vertex adjacent to such a deletion, since otherwise its single attachment cuts G−v. Hence B has order b ≥ n−R^207−he, parameter 2h, and at most 2e vertices of degree below three **outside N**. Indeed each of these lost a neighbour to a deletion other than v or has an attached component. Call only these deficient vertices outside N exceptional.

Mark the exceptional vertices and the maximal small two-neighbour sets containing any of them, exactly as in #119. Every mark has B-degree at most 4h+1 and there are at most (8h+2)e marks. Degree-two vertices in N may remain unmarked. There are at most b/2 vertices in B∩N because each has degree at least two in B and every vertex of B sees at most one of them. Thus the degree sum in B is at least 5b/2−2e.

As in #119, put q = R³. For each mark temporarily delete a connected prefix of q+1 vertices from its component in the graph induced by B-degrees at most q, or that whole component if smaller. This costs at most q(q+1)(8h+2)e = o(n) edges. Remaining average degree exceeds 2.3, so the irregular Moore bound gives a cycle C₀ of length ≤ R. Restore the vertices. Its closure, the complement in B of the giant after deleting C₀, has size at most (1+2h)R ≤ q.

Exclude from this closure the entire nongiant components of B−V(C₀) containing marks. Each attaches only at vertices of B-degree above q, since the prefix of any contained mark missed C₀ and must exhaust its low-degree component. Choose a cycle C of minimum closure size in the unexcluded part. Write A for its closure and K = B−A. As in #119 all marks on C are avoided, and any nongiant component of B−V(C) meeting the excluded part has no low-degree neighbour on C. This follows because its vertices are all of degree at most q and cannot cross the high-degree boundary.

Use as targets the central block of K. These targets are abundant and each surviving target stays in the giant after any one further K-deletion by #114. Call a cycle position live if it sees K.

### Three disjoint exits

If three disjoint paths from C to the targets exist, their last positions on C are live. Every nonlive position has degree two in B. Indeed it has degree at most q and any extra edge would be a chord or lead through a nongiant component avoiding the exclusions to another position by 2-connectivity. Closing this detour along an arc missing a third live position would reduce the closure. Thus every nonlive position lies in N. There must be consecutive live positions. Otherwise the two neighbours of a live position on C both belong to N.

Use the common partner from #114. Each of the two consecutive positions can be linked disjointly to targets with at least two of the three designated starts, by using the tail of the first designated route met in K. A common partner therefore exists. The two roles on identical cycles of length l, with consecutive positions 0,1 and partner j, exchange (l−j,j−1) for (j,l−j+1) on separate copies. This gives gain two.

### A separating pair

Otherwise a pair s,t separates C from the targets by Menger. Redefine A to contain s,t and all nongiant components of B−{s,t}. All C positions other than s,t lie in those components since the giant contains a target. Their union of components contains an unmarked vertex, hence no exceptional vertex by the marking rule. Thus C lies in A, |A| ≤ 2+4h, and every internal vertex of B[A] has degree at least three or is a degree-two member of N. As in #114, B[A] with st added if needed is 2-connected, and s,t link disjointly to the new targets in K = B−A.

Suppress just the internal degree-two vertices of B[A], keeping s,t. The resulting edges stand for paths of lengths 1,2 or 3 since three consecutive suppressed vertices give two neighbours in N at the middle one. There are no loops by 2-connectivity after adding st and the presence of two distinct terminals. At most one edge of length greater than one is incident at each retained vertex, by the same common-neighbour restriction. If there are parallel edges in the actual graph after suppression, one is direct and the other longer. On two copies changing both to the longer route yields gain two or four.

Otherwise the suppressed graph is simple and still contains a cycle, since C was present and suppression created neither loops nor parallel edges. It has an internal vertex and is 2-connected after adjoining st if needed. Indeed connectivity after deleting any retained vertex follows by shortening paths in the augmented original graph. Order from s to t with every internal vertex having an earlier and later neighbour, using an ear decomposition as in #114. Orient forward. Take a directed s–t path longest in **number of edges** in the suppressed graph. Its first internal vertex has indegree one and last has outdegree one since consecutive vertices admit no longer directed detour. Every internal degree is at least three. At the first internal vertex y of indegree at least two its predecessor x is internal with outdegree at least two.

Let the edge xy have weight w. Choose directed prefixes to x,y of expanded lengths p,r and suffixes from x,y of expanded lengths u,z, all avoiding xy. The prefix to y cannot meet the suffix from x, since that would give a directed detour from x to y. The other disjointness statements follow from the order and the disjoint interiors of suppressed edges. These paths avoid any artificial st. Use the exchange

    (p+u) + (r+z)   →   (p+w+z) + (r+w+u).

This gives gain 2w in {2,4,6}. **In the gain-six case** the edge is x–c–d–y with c,d both in N. On a separate copy one can start at v, take v–c–x or v–d–c–x and reverse the prefix to x back to s. These simple paths differ by one and can continue by the same exit from s. This is the only step using v on a constructed path.

## 2. Reserving and joining many short pieces

In each role we have two roots just outside A reached by terminal edges on disjoint paths to targets. The paths after the last terminal visits lie in K. Thus K is connected and after any single deletion a surviving root reaches its giant. It has parameter κ = R^6 by #114, using connectivity below size 4h|A| and subtracting |A| from the expansion bound above it.

We specify the rescaling of #114 Section 3 to make all size comparisons explicit. For each role the two roots get disjoint reservations with connected protected parts containing them. Within a reservation a root reaches M = R^140 vertices at distance below R^21 after any R^60 deletions avoiding its protected part. The protection has size ≤ R^81. Here are the parameters and checks for that lemma.

* Take the seed of R^170 vertices about both roots, and R^30 reservoirs of sizes from M to R^160 away from it and from each other. Construct each in K pruned afresh away from the seed and earlier reservoirs, excluding at most 2R^190 vertices. Use a connected prefix of R^80 vertices, and amplify mass by 1+1/(4κ) for fewer than R^8 rounds to reach total mass between 2M and 3M. The fractional Hall argument and extreme-point support bound of #114 give union size at most R^80(R^8+1)+3M(R^8+1)² ≤ R^160. Normalized loss relative to starting mass after R^60 deletions is at most R^8 R^60/R^80 < 1/2.
* Use the two-unit residual search of #114 with absorbing targets. The seed and union of unused reservoirs each exceed 2κ(R^160+R^8) even after removing R^8 path vertices. Thus removing an occupied reservoir cannot separate the whole seed from all the others. The first route has fewer than R^8 arcs, and the residual search still grows past R^16/4 outputs or meets a target within R^16 steps. Thereafter growth or reversal from the occupied target gives a second route in fewer than R^19 steps as there. All diameter estimates use κ, independent of the new reservoir size. Protect the resulting paths, their continuations and prefixes. Reserve just the two used paths and their reservoirs per role. The seed and unused reservoirs are released.

Take R^41 candidates in succession, placing the regions and all reservations into W. Each costs at most R^161, so |W| ≤ R^205. Record the case and the at most four path lengths plus w (or the cycle data or parallel lengths). There are fewer than R^16 patterns. Thus at least R^25 copies agree. The roles in one candidate need not be disjoint since just one is selected.

Fix a sufficiently large **constant** m for the Ramsey step below. Make m left trees and m right trees. For every left-right pair allocate a separate chain of Q = R^24 pairs of copies of the common pattern, one per role per pair. If the gain is six allocate one extra copy per left tree for the path from v using the s exit. These requirements fit since 2m²Q+m ≤ R^25 eventually.

For each tree make a separate reservation avoiding all selected regions, selected reservations, v and earlier tree reservations. Start in G pruned afresh after excluding these sets, of total size below R^205. Use a breadth-first tree on R^80 vertices as the protected prefix and the same mass construction with parameter 4k, so tree diameter ≤ 2D and fewer than R^8 rounds suffice. This gives M reachable vertices from the **set** of tree vertices even with R^60 deletions outside the tree. All tree reservations are disjoint from the port reservations. Only the tree itself is protected.

Throughout joins forbid v, all selected regions A, all earlier join vertices outside the trees, and the protected sets of all nonparticipating ports and trees. When a tree participates its vertices are available as endpoints even on repeated visits by different joins. Interior edges inside A and edges from terminals to ports are supplied separately. There are fewer than R^108 small forbidden vertices because there are O_m(Q) protections of size ≤ R^81 and the actual paths have total size below R^60. Within a participating reservation only actual earlier paths interfere and they respected its protection. A port or tree thus reaches M vertices, and two such sets can be joined in G within D more steps since M ≥ 2k R^108. Take shortest allowed joins, touching a participating tree only at the endpoint. The same estimates apply to one port and a fresh connected set of size M.

Join the extra copies to their respective left trees first if applicable. The two choices from v to each left tree have common endpoint and lengths differing by one, each less than R^22. They are disjoint between trees except at v. For each left-right link in succession join the left tree to the first port and consecutive facing ports inside the chain. Include the base choices in its regions. Join the final port to a fresh connected breadth-first prefix X of size M, chosen in G pruned away from all reservations, regions, v and actual paths so far. The resulting beginning has length below R^48 since each of O(Q) joins costs less than R^22 and regions have size ≤ R³. It meets X only at its tip.

## 3. Equal-scale links

Choose a power of two P in [R^51,2R^51). Set L = P/2−R^23. Extend each link from X until it reaches L, then finish at its right tree. During extension forbid all protections, regions, v and used vertices outside trees except the tip. In particular freeze the entire current beginning except its tip. Earlier estimates still hold since m is fixed and each link has length below P. The unused parts of reservoirs need no protection.

Specifically take Y of size M in G pruned after additionally excluding X, using a breadth-first tree of diameter ≤ 2D. The extra exclusion when selecting Y costs M vertices. For the **join** from X to Y drop this extra exclusion, leaving fewer than R^108 forbidden vertices. A shortest join has length from one to D. Connect the current tip to its departure inside the tree of X. This adds at most 3D and meets Y only at the new tip. Replace X by Y and release unused vertices. Thus the first crossing has length in [L,L+3D]. The procedure is the moving endpoint of [#112](https://github.com/Digital-ZEL/open-math-agents/pull/112).

Finally allow the destination tree and join X to it by a shortest allowed path. The tree reaches M vertices in fewer than R^8 steps within its reservation despite the used paths, so the final segment including travel within X has length ≤ R^8+3D. Every base link therefore has length in [L,L+R^9]. Each has Q independent switches of gain g = 2,4 or 6 with fixed endpoints. The interiors of all links and the extra hub routes are disjoint outside the trees and v, even allowing all choices, because only used vertices and the regions containing alternatives need to be frozen. Tree paths connect endpoints inside each visited tree.

## 4. Choosing the residue

Take residues modulo 12. By choosing m large enough we can retain three left and three right trees with the following constant residues.

* Each link has length e.
* The tree path between any two retained incidences at a left tree has length a₀, and at a right tree length b₀.
* When g = 6, the shorter route from v to a left tree followed by its tree path to any retained link there has length h₀.

For detail, label both sides by indices 1 through m. Colour each increasing pair i < j by the data e,h₀ for the link from left i to right j, omitting h₀ if absent. Colour each increasing triple i < j < l by the left distance at i toward j,l and the right distance at l toward i,j. Apply finite Ramsey successively to get six indices homogeneous for both colourings, using the first three on the left and the last three on the right. This also explains why m is an absolute constant. Both a₀ and b₀ are even since three pairwise tree distances sum to an even number, including coincident endpoints.

A rectangle using two trees on each side is a simple cycle of base length Z congruent to 4e+2a₀+2b₀, hence divisible by four. For g = 2 or 4 target 2P with this rectangle.

For g = 6 also take two simple cycles through v. Travel from v to a left tree, then across two or four links along a simple alternating path to another left tree and back to v. These use respectively two or three distinct left trees. With the shorter hub routes their base lengths satisfy

    X ≡ 2h₀+2e+b₀,       Y ≡ 2h₀+4e+2b₀+a₀      (mod 12).

Each is even and each may separately increase by two by choosing both longer hub routes. They are alternative cycles and need not be disjoint from one another. Modulo six we have Z ≡ 2(Y−X). If neither X nor X+2 matches P, then X ≡ P+2 since both X and P are even. If neither Y nor Y+2 matches 2P, then Y ≡ 2P+2. When both failures occur, Z ≡ 2P. Thus at least one choice matches its target modulo six.

In all cases the target for two links is P and for four links is 2P. Even with the longer hub routes the base cycle is below target, since each link falls short of P/2 by at least R^23−R^9 and the added tree and hub lengths total less than R^23. The deficit is at most 4R^23 ≤ Q. Increase a single link by switching the deficit divided by g pairs. This produces the required power of two.

## Limits and checks

The graph argument, including its earlier local inputs, needs independent review. Cases with several exceptional vertices, a cut vertex after removing v, or insufficient expansion are outside the claim.

HubRoutes.certificate in Lean 4.33.1 verifies the finite modulo-six choice, the algebra on representative lengths and the exact filling arithmetic. The Python helper checks residue combinations, two-terminal gains on six vertices and possible cyclic patterns of nonlive positions. It does not simulate the asymptotic construction.

    lean HubRoutes.lean
    python3 checks.py
