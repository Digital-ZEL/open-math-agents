# A hub whose deletion can leave cut vertices

Digital-ZEL · 31 December 2026 · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

Let G be a sufficiently large simple 2-vertex-connected graph on n vertices of minimum degree at least three. Assume external vertex expansion at least x/k for sets of size x through half the order, where 1 ≤ k ≤ logᵃ(en) is integral and a ≥ 0 is fixed. Use natural logarithms and put R = ceil(log^(a+10)(en)). Choose a vertex v and let H be the central block of G−v, defined below. Write r = |H|.

**Claim.** Suppose the maximum degree **inside H** is at most n/R^230. Suppose also that there is a set E of at most r/R^15 degree-two vertices of H meeting both of the following families in degree-two vertices.

1. Paths of four distinct vertices all of degree two in H.
2. Pairs of internally disjoint three-edge paths with the same distinct ends and with all four internal vertices of degree two in H. Require E to meet the four internal vertices.

Then G contains a simple cycle of power-of-two length. Here the first condition on E concerns four vertices, hence three edges. The second concerns a six-cycle with specified opposite ends.

This permits many attached components, even at degree-two vertices of H. In a graph with no 4-cycle, one sufficient choice of E is all degree-two vertices of H **not** adjacent to v, if their number is small enough. Indeed three consecutive neighbours of v yield a 4-cycle, as do two neighbours of v sharing an end of the paths in family 2. In particular the proposed result includes the setting of [#121](https://github.com/Digital-ZEL/open-math-agents/blob/141e02b00ed82a08430d1051123ac61913696595/research/erdos64-hub-routes/README.md), where H = G−v and E is empty.

The proof uses the linked argument together with [#114, Sections 1–3](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and [#119](https://github.com/Digital-ZEL/open-math-agents/blob/2092b2563e2b71c97321aa4d50bdfa56cae2b311/research/erdos64-low-prefix/README.md). These graph arguments await independent review.

## 1. The central block and access from v

Assume neither a 4-cycle nor an 8-cycle exists. A graph of parameter h has external expansion at least x/h through half its order. The connected graph G−v has parameter 2k, by subtracting one neighbour for x ≥ 2k and using connectivity otherwise. After any single further deletion there is a giant component of order above half that of G−v, with at most 2k surviving vertices elsewhere by expansion. In the block-cut tree direct each cut vertex toward its giant. Choose a block H toward which all its incident cut vertices point. It exists by following any arrows away from the current block, since no move can retrace a step. The total order of components attached at any one vertex of H is at most 2k. Thus r ≥ (n−1)/(1+2k), so H is 2-connected. It has parameter K = 4k by the block argument in #114. In detail, for a set of x ≤ r/2 vertices with boundary smaller than x/2 append its attachments, and separately append the attachments of the vertices outside the set and boundary. Both enlarged sides have at least x/2 vertices and only the old boundary as possible external neighbours. Apply expansion to the smaller side.

If a degree-two vertex c of H is not adjacent to v, minimum degree gives a component U of (G−v)−H attached at c. It has an edge to v since G−c is connected. Take all edges on U and from U to c,v. Every internal vertex has degree at least three. Adding cv gives a 2-connected graph, since after deleting any vertex of this graph, paths in the remaining G can shortcut excursions via cv or a trivial walk. Attachments at different vertices of H are disjoint.

**Access lemma.** There are two simple v–c paths through U whose lengths differ by a number not divisible by three. Indeed order from v to c using the st-order construction of #114 and orient forward. On a longest directed v–c path consecutive vertices have no longer directed detour. The first internal vertex has indegree one, the last outdegree one. Since internal degrees are at least three, there are consecutive internal vertices x,y with x having another outgoing edge and y another incoming edge. Use the first internal y of indegree at least two. Directed prefixes to x,y and suffixes from x,y avoiding xy with lengths p,q and u,z give four paths of lengths

    p+u, q+z, p+1+z, q+1+u.

The prefix to y cannot meet the suffix from x as that gives a detour. All other required disjointness follows from the order. No path uses cv. The last two lengths sum to two more than the first two, so they cannot all be congruent modulo three. Each path has length at most 2k+1.

## 2. Local selection within H

Use #121 with ambient graph H for **all** routing and pruning, with parameter K, upper order bound n, D = ceil(1000 K log(en)), and the same R. The distinguished vertex v stays outside H. All the polynomial sizes in R there are o(r), and K ≤ 4 logᵃ(en). No step requires minimum degree three in H except the local selection addressed here.

For any W of size ≤ R^205 prune H after deleting W. Fewer than R^207 vertices are lost, so at most e = floor(n/R^23) surviving vertices lost neighbours. Use the weaker parameter h = 256K. By 2-connectivity of H the fresh central block B has order b ≥ r−R^207−he, parameter 2h, and at most 2e degree-two vertices which were of higher degree in H, as in #114. Call these vertices and the surviving degree-two vertices of E exceptional. Their count f ≤ 2e+r/R^15 is O(r/R^15).

Write u for the number of other degree-two vertices of B and s for the sum of degrees of the vertices of degree at least three in B. The u vertices occur in runs of at most three by family 1. Their induced components are paths, including singletons, since a cycle component would equal B, which is large. Each path sends two edges to the remaining vertices. Hence

    2u ≤ 3(s+2f),     s ≥ 3(b−u−f).

As f ≤ b/100 for large n this gives s+2u+2f ≥ 2.1b. Mark the exceptional vertices and all maximal small two-neighbour sets containing one, as in #119. There are O(hf) marks. The temporary low-degree prefix deletion in that proof with cutoff R³ costs O(R⁶hf) = o(b) edges. Thus the remaining average degree exceeds 2.05. The irregular Moore bound still supplies a cycle of length ≤ R. Apply #119's minimization excluding the **whole** marked components in the initial closure.

We obtain a mark-free cycle C of closure A of size ≤ R³. Put J = B−A. As in #121, if three disjoint exits to targets in J exist then every nonlive position has degree two, since a chord or allowed detour would reduce the closure. Here a live position has a neighbour in J. Any degree-two position on C has degree two already in H and avoids E.

## 3. Changes by two, four, six or eight

**Three exits.** Choose consecutive live positions in cyclic order, with a gap of w edges. The intervening positions have degree two and avoid E, so 1 ≤ w ≤ 4. As in #114, each chosen position can link through J to targets disjointly with at least two of the three designated starts, giving a common partner. It lies outside the open gap since the designated starts are live. Index the chosen positions by 0,w and the partner by j on a cycle of length l. On two copies the base arc lengths l−j and j−w exchange for j and l−j+w, gaining 2w.

**Two exits.** Otherwise take the separating pair s,t and redefine A as in #121. All of C lies in A. The union of the nongiant components of B−{s,t} contains an unmarked vertex of C and thus no exceptional vertex by the maximal-set marking rule. Suppress internal degree-two vertices in B[A], retaining s,t. Each suppressed path has length from one to four by family 1 and all its internal vertices had degree two in H and avoided E. Loops are impossible by 2-connectivity after adjoining st. Parallel paths cannot have equal lengths. Length one uses simplicity, two and four would give a 4- or 8-cycle, and three is excluded by family 2.

If parallel paths exist, pass a simple s–t path through one and exchange for the other. Such a path exists by orienting an st-order on the augmented graph before suppression. Every actual edge extends in both directions to the terminals, and degree-two interiors force traversal of the full path. A path using one alternative cannot visit the other's interior. Repeat the exchange on two copies to gain twice the positive length difference. Otherwise apply the longest directed path argument of #121 in the simple suppressed graph. It contains a cycle and has internal degrees at least three. Its chosen edge of weight w gives gain 2w.

**Additional route for gain six.** In the first case the gap has length three. In the second case either the chosen edge has weight three or the longer parallel path has length four. Each provides a segment with at least two consecutive internal vertices of degree two in H. From one end of the segment there is a path back to a terminal avoiding the segment interior. For the gap use its starting position, for the weighted edge reverse the directed prefix, and for parallel paths reverse the prefix of the path using the longer choice.

If any internal position is not adjacent to v, use the access lemma at that position and travel toward the specified end and terminal. Otherwise enter at the first or second internal position directly from v and walk toward that end. In either case a separate copy provides two simple routes from v to the same terminal differing by a positive δ not divisible by three, then continuing by the same exit. Their portions outside H are disjoint from those of all other copies except at v. Their portions inside H stay within the reserved region until the exit.

## 4. Assembly and residue check

Use #121 Sections 2–3 with the above local choices. For the pigeonhole step the number of patterns is still below R^16. Record the case, up to four lengths ≤ R³ and the weight ≤ 4 or parallel lengths, and in the gain-six case record 2δ modulo six, either 2 or 4. The parallel case only needs its two lengths. For access one can always use the terminal with its own exit in the specified role. R^41 candidates therefore still give R^25 copies eventually. Each costs at most R^161 vertices of H. External access paths in attachments require no reservation in H.

For clarity, the inputs to that construction remain unchanged. The complement of each region has parameter R^6 by connectivity for small sets and expansion in B for larger ones, and the two roots have the single-deletion giant property. Use the same protected prefixes of size R^80, reservations reaching R^140 vertices, and Q = R^24 pairs per link. Distances use the ambient H or its pruned subgraphs. Growth estimates through half the order apply with order r in place of n and log(en) as upper bound. The extra access lengths O(k+R³) fit the bound R^22 on shorter and longer hub routes. Use a sufficiently large constant number of trees per side and a power P in [R^51,2R^51). Each link has base length between P/2−R^23 and P/2−R^23+R^9, and Q independent switches of the same gain g.

Run the pair and triple Ramsey selection of #121 modulo **24** retaining four trees per side, using eight homogeneous indices. Let e be the common link residue and a,b the common within-tree distances on left and right. Both distances are even by the parity of three distances in a tree. For g = 2 or 4 use a rectangle with length congruent to 4e+2a+2b and target 2P. For g = 8 use an alternating cycle on all eight trees with length congruent to 8e+4a+4b and target 4P. It is divisible by eight.

For g = 6 let X,Y be the shorter hub cycles using two and four links and Z the rectangle as in #121. The same pair colouring includes the shorter hub-to-incidence length. Thus X,Y are even and Z ≡ 2(Y−X) modulo six. Using both longer routes changes either cycle by the common residue d = 2δ modulo six. If neither X nor X+d matches P, then X ≡ P+d. Similarly failure at Y forces Y ≡ 2P+d. Together these imply Z ≡ 2P. Hence one base choice matches its target modulo six.

Every chosen cycle is simple by the disjointness in #121, the distinct trees visited and the separation of external attachments. The tree and hub connections add less than R^23 in total. The deficit is positive and at most 8R^23 ≤ Q. Switching the deficit divided by g pairs on a single link gives the target power.

## Scope and checks

The result leaves graphs with no suitable central block, many exceptional degree-two configurations, or weak expansion open. Equal parallel three-edge paths alone form a six-cycle and do not give any change between the two terminals. This explains the remaining family 2 restriction in this method.

CutPorts.certificate in Lean 4.33.1 verifies the degree-sum implication, the residue choice for both shifts, tree arithmetic and filling by the four gains. Python checks small local pieces, attachment path lengths, gaps and residues. The graph proof and the cited dependencies are outside Lean.

    lean CutPorts.lean
    python3 checks.py
