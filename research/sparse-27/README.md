# Sparse halves through 27 vertices

**Finite theorem.** Every triangle-free graph on 26 or 27 vertices has thirteen vertices spanning at most thirteen edges. Together with the earlier results, this verifies the sparse-half conjecture through order 27 by computer-assisted arguments.

At order 28 the target is fourteen vertices spanning at most fifteen edges. We prove that any counterexample has maximum degree **8, 9 or 10**. The low-degree argument uses McKay’s order-23 catalogue. The high-degree argument applies to all orders from 28 onwards. A separate weight calculation leaves 30 choices of degree and residual edge count for a minimizing pivot at 28.

| Order | Required size | Allowed edges | Result |
|---|---:|---:|---|
| 26 | 13 | 13 | At most 13 |
| 27 | 13 | 14 | At most 13 |
| 28 | 14 | 15 | Three degrees remain |

This continues the [capacity search](https://github.com/Digital-ZEL/open-math-agents/pull/92) for [Erdős 128](https://www.erdosproblems.com/128). That search left one residual minimum at order 26. The key here is to assign both neighborhoods together. Their combined degree deficit on the ten outside vertices is at most two.

Two traversals agree on all 2,018 terminal assignments. Python reconstructs each graph and counts the edges of a supplied half. Lean’s kernel also checks the vertex and edge counts on each packed graph. The reduction, enumeration, translation into packed graphs and earlier results remain external to Lean.

**Scope.** The argument at 26 uses the results cited below and their dependencies, including the completeness of graph catalogues and finite searches. Deleting any one vertex proves the assertion for 27. The general conjecture and order 28 remain open here. No priority or prize claim is made.

## The last case at order 26

Suppose every thirteen vertices span at least fourteen edges. Add edges until the graph is maximal triangle-free. This preserves the obstruction and may raise the maximum degree. Now every nonedge has a common neighbor.

We use the [verification through 25](https://github.com/Digital-ZEL/open-math-agents/pull/67) and the subsequent order-26 reductions. The [marked-edge search](https://github.com/Digital-ZEL/open-math-agents/pull/86) reduces the problem to a nonregular graph of maximum degree eight. Call a degree-eight vertex full. Write M(v) for the number of edges left outside the closed neighborhood of v.

By [coverage](https://github.com/Digital-ZEL/open-math-agents/pull/90) and [capacity](https://github.com/Digital-ZEL/open-math-agents/pull/92), a full vertex x minimizing M has M(x) = 39. Every full vertex has 39 ≤ M ≤ 41. There is a full neighbor of x by the [weight bound](https://github.com/Digital-ZEL/open-math-agents/pull/82). Choose such a neighbor y maximizing the number e of edges outside both open neighborhoods. The previous searches give 8 ≤ e ≤ 11.

Put A = N(y) ∖ {x}, B = N(x) ∖ {y} and Z = V ∖ (N(x) ∪ N(y)). Both sides have seven vertices. The core Z has ten. Write aᵢ and bᵢ for the numbers of neighbors of row i in A and B. Both are positive since i must share a neighbor with each endpoint.

    e + Σ aᵢ = 39                e + Σ bᵢ = M(y)
    D = Σ (8 − deg(i)) over Z = 80 − 39 − M(y).

Indeed the two residuals count internal edges of Z twice and edges leaving Z once. Thus 0 ≤ D ≤ 2. Once the first loads are fixed, start each second load at 8 − deg_Z(i) − aᵢ and spend at most two units reducing these entries.

## The cross edges control both sides

Let C count edges between A and B. Six members of B together with A give thirteen vertices. The six smallest crossing degrees in B sum to at least fourteen. The seventh is at least three, so C ≥ 17. The same holds on A. Taking five instead and including their adjacent endpoint gives a lower bound of nine on the five smallest degrees.

Write D_A and D_B for the sums of degree deficits below eight on the two sides. Counting incidences on each side gives

    D_A = 49 − C − Σ aᵢ = 10 + e − C,
    D_B = 49 − C − Σ bᵢ ≤ D_A.

Consequently neither side may lose more than e−7 degree units, and Σ bᵢ ≤ 32. Since D = 41−e−Σ bᵢ, we also need D ≥ 9−e. This last test discards 123,420 pairs when e = 8.

**Maximality fixes the cross edges.** A vertex of A and one of B have a common neighbor exactly when their supports in Z meet. They are adjacent exactly when those supports are disjoint. Choosing the two masks at row i forbids an entire rectangle of cross edges. The union of these rectangles has size at most 32.

**Example.** In paired.json the first loads are 1, 2, 1, 2, 3, 3, 3, 4, 4, 5. There are eleven core edges. With a lower bound of 39 at the other pivot, the paired_loads workflow retains 29 labeled opposite vectors. There are 18 at 39, ten at 40 and one at 41. These are necessary conditions only. The example in certificate.json uses the vector 2, 3, 2, 3, 3, 3, 4, 3, 3, 3 and has a thirteen-edge witness.

## Generating the paired profiles

Use nauty to generate all 12,172 triangle-free graphs on ten vertices up to isomorphism. Order vertices greedily by most earlier neighbors, then largest degree and lowest original label. Keep e from eight through eleven. The maximum core degree is at most six, as each row meets both sides.

For any subset U of s rows inducing c edges, compute a lower bound L(U) on the sum of the loads into A. Use the same bound for B. Start at s. In either residual the edge floors at sizes 12 through 17 are 14, 17, 20, 25, 30 and 34 from the [independent deletion bound](https://github.com/Digital-ZEL/open-math-agents/pull/69). Taking all of A with U requires the floor at 7+s minus c. For s = 4 adjoin x and use the whole-graph twelve-set floor nine. Indeed a twelve-set with f edges sends at least 14(14−f) and at most 96−2f edges outside.

Take x, the rows U, optionally y with indicator h, and the k = 12−s−h cheapest owners in A, for 1 ≤ k ≤ 7. The fees count each owner’s neighbors in U. They must supply t = max(0,14−c−h(k+1)) edges. The kth fee is at least ⌈t/k⌉. Raise L(U) to at least t+(7−k)⌈t/k⌉. With the endpoints interchanged the argument also works on B.

Set R(U) = Σ (8−deg_Z(i)) over U. For either load sum reserve L(U) on the opposite side. Require the first sum on Z to equal 39−e, so the complementary sum must fit its interval too. At adjacent rows the loads on a given side sum to at most seven.

One program computes these bounds by ceilings. A second balances each proposed total over seven fees to maximize the sum of the cheapest k. It decodes each core separately and tests the opposite total directly. We compare the entire sorted paired lists on each core, before any owner masks are chosen.

## Two attachment searches

Two rows are twins if transposing them preserves the core. Order the load pairs lexicographically in each twin class. This retains a labeling because the transpositions generate all within-class permutations. Pack each row pair as two three-bit loads after subtracting one. Equal prefixes of the sorted profiles form contiguous intervals.

Call members of A and B owners. At each row try two masks of the given sizes. On each side exclude the owners used by earlier neighbors. Owners with identical histories are interchangeable. Within each such block use its lowest available positions. A row subdivides these blocks for the next step.

**Equal-load twins.** Choose a lexicographically least mask sequence among permissible row and owner permutations, comparing A before B. A later twin of the same loads could replace an earlier twin. Minimize the later masks inside the owner blocks just before the earlier row. Reject if that replacement would improve the earlier pair. This retains a representative even when the two rows are adjacent. It does not require uniqueness.

**Nonedges.** Nonadjacent rows with no common core neighbor must intersect on at least one side. Once all core neighbors of a row have been assigned, each missing link to an owner needs a common neighbor in the core or a still possible cross edge to a neighbor on the other side. Forbidden rectangles can only grow. This can force some owners of the second mask when the first is known.

**Capacity.** Subtract currently forbidden cross edges to upper-bound each crossing degree. Apply the five- and six-smallest tests to these upper bounds. To bound an owner's final core support, add the independence number of unassigned rows avoiding neighbors of its current support. Compute independence numbers by taking or omitting a vertex. Add the anchor edge and possible cross edges. Sum the positive shortfalls from eight and apply the side deficit bound.

The first search assigns A first and tests both side deficits. The reverse search assigns B first, recomputes forbidden cross edges from supports and tests the B deficit early. They share the production profile routine and final graph processing.

**Dividing the work.** For core 950 we split each traversal into 32 parts. Each part walks the same prefix. Number the calls at depth four in arrival order, starting at zero. Part j handles exactly the subtrees with number congruent to j modulo 32. Only part zero counts nodes above them. The subtrees partition the rest of the search. As a control, eight parts on core 441 reproduce the unsplit counts and both witnesses in each traversal. Use `JOBS=4 python3 -B shards.py 950 32` to replay the large core separately. The full replay uses unsplit searches.

## Counting the witnesses

At completion reconstruct all edges and check the degree caps. For each full vertex v use M(v) = E − Σ deg(u) over u in N(v), since those neighbors are independent. Require nonregularity and the interval 39–41 at all full vertices. Recompute the outside edge count for each full neighbor of x and enforce the maximizing choice of y.

| Core edges | Cores | First loads | Paired profiles | Terminal |
|---|---:|---:|---:|---:|
| 8 | 199 | 422,059 | 6,470,029 | 0 |
| 9 | 413 | 583,392 | 9,826,713 | 26 |
| 10 | 761 | 565,862 | 9,725,877 | 319 |
| 11 | 1,250 | 319,794 | 5,102,672 | 1,673 |
| **Total** | **2,623** | **1,891,107** | **31,125,291** | **2,018** |

The core count includes index 6230, whose seven first loads have no opposite profile. The two searches agree per core up to and including the maximizing test, and on the complete terminal multiset. Counts include repeated and isomorphic graphs.

For each assignment try the entire neighborhood of a full vertex and five vertices outside its closed neighborhood. Count their internal edges plus their codegrees with the pivot. Stop with an error if no such half is found.

**Direct recount.** Python decodes graph6 again, reconstructs every graph using sets and verifies the degree, triangle, maximality, residual and maximizing conditions. It counts each supplied half directly. The frequencies are 11 edges in 40 records, 12 edges in 284 records and 13 edges in 1,694 records. No minimum is claimed.

**Lean check.** Pack edge i < j into bit 26i+j. The certificate selects labels by a second mask. Lean filters the list 0 through 25 and counts selected pairs with i < j. Kernel reduction proves each packed instance has a thirteen-set with at most thirteen edges. The packing and exhaustiveness of the input list are external. This finishes the finite argument at 26. At 27, deleting any vertex gives a 26-vertex graph with such a thirteen-set. Its induced edges are unchanged in the original graph.

## A construction at high degree

Let k = ⌊n/2⌋. A triangle-free graph has a sparse half whenever its maximum degree d is at least k−3 for k ≥ 14, or at least k−4 for k ≥ 19. There is no saturation hypothesis.

Let A be the neighborhood of a maximum-degree vertex v and T the other vertices apart from v. Take k neighbors if possible. For d = k−1 add any vertex of T to A. For d = k−2 take A and an edge of T. Its endpoints have disjoint neighborhoods in A, giving at most d+1 edges. If T is independent use v with k−1 members of T.

Otherwise put r = k−d, either three or four. Write p = ⌊d/2⌋ and give each member of T weight equal to its number of neighbors in A. Those with weight above p are independent. Call the rest low. Our target is at most rp edges. If r lows are independent, adjoin them to A. If r weights are below p, take those vertices with A. They add at most r(p−1)+⌊r²/4⌋ ≤ rp edges by triangle-freeness.

We may therefore assume at most five lows for r = 3 and at most eight for r = 4. Six triangle-free vertices have an independent triple by considering three neighbors or three nonneighbors of a vertex. Nine have an independent four-set by taking four neighbors or using six nonneighbors. The remaining all-cubic case has odd degree sum.

Take v and the k−1 heaviest members of T. This omits at least r members and leaves only weights at least p. At most two selected vertices are low for r = 3 and at most four for r = 4. Each selected low has residual degree at most d−p. For r = 3 this costs at most 2(d−p) ≤ 3p. For r = 4 at most three lows cost at most 3(d−p) ≤ 4p. The four-low case needs a correction.

## The correction and the next order

Four selected lows require exactly eight lows in T. Each low has at least two neighbors among the eight, since otherwise six nonneighbors there contain an independent triple. Together with that low this would give an independent four-set.

Of the degree sum of the four selected lows, count once too many for each edge among them and once for every edge to an omitted low. These deductions total at least four, since the four vertices have at least eight incidences within the low set. Thus the induced cost is at most 4(d−p)−4 ≤ 4p.

**Budgets.** For r = 3 and k = 14 the cost bound is fifteen. For k ≥ 15 use (k−15)(4k−15) ≥ 0 to obtain 50·3⌊(k−3)/2⌋ ≤ 4k². For r = 4 and k = 19 the bound is 28. For k ≥ 20 use (k−20)(k−5) ≥ 0 to obtain 50·4⌊(k−4)/2⌋ ≤ 4k². In each case 4k² ≤ n². The easier k−1 bound also fits.

**Application to order 28.** The construction covers all maximum degrees at least eleven. The cut argument below excludes maximum degree at most seven. Both arguments apply before saturation. For the middle degrees the following bounds apply after saturation. A full vertex has maximum degree d. A minimizing pivot is a full vertex leaving as few edges as possible outside its closed neighborhood.

| Degree | Residual vertices | Any full pivot | Minimizing pivot |
|---|---:|---:|---:|
| 8 | 19 | 42–53 | 42–48 |
| 9 | 18 | 36–51 | 36–45 |
| 10 | 17 | 32–49 | 32–44 |

The half_ranges function reports both intervals separately. They give necessary conditions. The three minimizing intervals contain 30 pairs of degree and edge count.

## Restoring a bipartite five-set

Take a triangle-free graph on 28 vertices of maximum degree at most seven. We show it has a cut of loss at most 30, where loss counts all edges internal to either side.

**Catalogue input.** [McKay’s tables](https://users.cecs.anu.edu.au/~bdm/data/graphs.html) give maximum minimum loss 20 at order 23. All six graphs attaining it have maximum degree ten, checked from the full list with suffix x. Thus after deleting any five vertices here, a cut of loss at most 19 exists on the remainder. We rely on completeness of that catalogue.

Find five vertices inducing a bipartite graph with at most 23 edges leaving it. Orient the two parts opposite each other. The two orientations split the boundary edges between their losses, so one costs at most eleven. This proves the bound.

**Finding the five vertices.** At maximum degree at most three take five independent vertices greedily. At degrees four to six take a highest-degree vertex and four neighbors. The star has at most 5·6−8 edges leaving it.

At degree seven choose a vertex v of degree seven and let q be the total deficit from seven on its neighbors. If q ≥ 4, four neighbors have combined deficit at least four. Their star with v has boundary at most 35−4−8 = 23. If v shares three neighbors with a nonneighbor, the resulting complete bipartite graph with parts two and three has boundary at most 35−12 = 23.

Otherwise 42−q two-step walks without backtracking reach twenty possible endpoints, at most twice each. Hence 2 ≤ q ≤ 3 and at most one endpoint is reached just once. A deficient neighbor a has degree at least four, so one of its other neighbors z is reached twice, also via b. Choose a third neighbor c of v so that a,b,c have combined deficit at least two. The sets {v,z} and {a,b,c} give at least five internal edges, hence boundary at most 35−2−10 = 23.

## Restricting a minimum-loss cut

Suppose every fourteen vertices span at least sixteen edges. A j-set with f edges sends at most 7j−2f edges out. If every (j+1)-set spans at least B, then (28−j)(B−f) ≤ 7j−2f. In the other direction sum over one-vertex deletions. We obtain

| Vertices | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Edge floor | 4 | 8 | 12 | 16 | 19 | 22 | 25 | 29 |

Choose a minimum-loss cut S,F, as balanced as possible, with F the larger side. Neither side has internal degree above three, by moving one vertex. Call a vertex of internal degree three cubic. Every cubic in F has four crossing edges, since three would permit a move improving balance at the same loss once the sides differ by at least two.

A balanced cut costs at least 32 and a 13 by 15 cut at least 31. An eighteen-set within F would have at most 27 edges. Thus F has size 16 or 17.

For u in S let r be its internal degree, c its crossing degree, k the number of cubic neighbors in F and a = c−k. Flip u and all k cubic neighbors. They are independent. The loss change is c−r+k−2k since each edge to a flipped neighbor stays crossing. Consequently a ≥ r.

If F has size 17, at least 25 internal edges leave room for at most one noncubic vertex. S has at least four edges. The ends of any one need disjoint nonempty sets of noncubic neighbors, impossible.

It remains that S and F have sizes 12 and 16. The floors and the loss bound force exactly eight and 22 internal edges respectively. There are at most four noncubic vertices in F.

## Rotating a leaf across the cut

For u in S, select min(k,3) of its cubic neighbors in F. Extend to three independent cubics, possible since there are at least twelve and each choice discards at most four. Delete these three vertices from F and add u. The resulting fourteen-set has cost

    22 − 9 + c − min(k,3) ≥ 16.

If r ≥ 2 then c ≤ 5, so k ≤ 2 and a ≥ 3. Such a vertex exists since S has eight edges. A neighbor in S needs a disjoint nonempty set of noncubic neighbors in F. Thus F has exactly four noncubics and each has internal degree two by the degree sum. This conclusion holds for every equally balanced minimum cut.

Each neighbor in S of a vertex with r ≥ 2 must have a = 1. Conversely, a vertex u with a = 1 and r ≥ 1 must have r = 1 by the flip inequality, and c = 6, k = 5 by the displayed bound. Flip u and its five cubic neighbors. The loss change is zero, and the two side sizes exchange. In the new larger side the former neighbor of u in S has lost exactly one internal neighbor and gained none, by triangle-freeness. Every vertex in that larger side has internal degree at least two. So the former neighbor had degree three in S.

**Final count.** The components of S are three-leaf stars, single edges and isolated vertices. If there are h stars and j single edges then 3h+j = 8 and 4h+2j ≤ 12. Hence h = j = 2, with no isolates.

The three leaves of a star all meet the unique noncubic vertex missed by its center. Call this vertex w for the first star. The second star supplies at least one more neighbor of w, through its center or its leaves. On each single edge both endpoints need at least two noncubic neighbors, as a = 1 would force the opposite degree to be three. Their disjoint sets cover all four noncubics. Thus w has at least six crossing edges as well as two internal edges, a contradiction.

## Counting light vertices at order 28

Suppose every fourteen-set costs at least sixteen edges. After saturation fix any full pivot v with neighborhood A and residual T. Each vertex in T has positive weight equal to its number of neighbors in A. Write W for their sum and M for the number of edges inside T. Adjoining A shows that any 14−d rows of T have weight sum plus internal edges at least sixteen. We prove W ≥ 45, 60, 71 for d = 8, 9, 10 respectively.

**A common test at degrees eight and nine.** For d = 8, every thirteen-set spans at least eleven edges, since 15(16−f) ≤ 104−2f for its edge count f. For d = 9 use the fourteen-set floor directly. In each case take A with five more vertices.

Call vertices of T rows and members of A owners. Let L consist of the ℓ rows of weight at most d−6. Define the deficit of such a row as d−6 minus its weight, hence zero, one or two. For d = 8 the deficit is at most one. Let D be the sum on L. Every five rows in L induce at least one edge plus the sum of their deficits. We claim

    ℓ + D ≤ 12,     W ≥ (d−5)(27−d) − ℓ − D.

The second inequality follows by counting, since each row outside L has weight at least d−5. The first will give the claimed bounds.

There is no independent five in L. Thus ℓ ≤ 13, since among fourteen triangle-free vertices either some vertex has five independent neighbors or it has nine nonneighbors containing an independent four-set. For ℓ ≤ 4 the claim follows from D ≤ 2ℓ. If ℓ is five or six, the five-set rule and Mantel’s six-edge bound on five vertices give D ≤ ℓ by summing.

## A short check on the light rows

For ℓ from seven to thirteen, add edges within L to make its graph maximal triangle-free. The five-set inequalities survive, and so do all lower bounds on induced edges. This auxiliary graph need not be compatible with the original owners. All we require here is that a violating weight list would still pass the inequalities.

Every neighborhood is independent, giving maximum degree at most four. No vertex has nine nonneighbors since they would contain an independent four-set. Thus the minimum degree is at least ℓ−9. Generate these triangle-free graphs with nauty. Keep the maximal ones for which every five vertices induce at least one edge.

For ℓ ≤ 12, a violation of ℓ+D ≤ 12 could be reduced to D = 13−ℓ by lowering deficits. Try all assignments of this total, with entries zero through two. Every partial sum on five vertices must be at most the number of edges there minus one.

At ℓ = 13 the same test rules out even one unit of deficit. If d = 9, thirteen rows of weight three require 39 incidences. Each of the nine vertices of A sees at most four rows in L, impossible. For d = 8, six rows of weight two need four internal edges. None of the remaining graphs meets this condition on every six-set.

| Size | Generated | Maximal | Five-set test | Violations |
|---|---:|---:|---:|---:|
| 7 | 100 | 4 | 4 | 0 |
| 8 | 357 | 5 | 5 | 0 |
| 9 | 1,444 | 5 | 5 | 0 |
| 10 | 6,039 | 7 | 7 | 0 |
| 11 | 12,994 | 6 | 5 | 0 |
| 12 | 4,080 | 3 | 2 | 0 |
| 13 | 31 | 1 | 1 | 0 |

The short script light_rows.py reproduces the table. It is separate from the order-26 search.

## The weight bound at degree ten

**Degree ten.** This time let L contain all rows of weight at most four, with deficit D from four. For ℓ < 4, W ≥ 5·17−4ℓ ≥ 73. Otherwise every four have weight sum at least twelve. At most four rows have weight below four, since among five such rows every four would need four edges, forcing at least ⌈20/3⌉ = 7 on five. Hence the four lightest rows give D ≤ 4.

Each vertex of A sees at most four members of L. Five such neighbors are independent and, with the other nine vertices of A, cost at most fifteen. Thus 4ℓ−D ≤ 40. Equality with ℓ = 11 forces D = 4 and exactly four such neighbors at every vertex of A. Those four are independent, so all have weight four. Every row has positive weight, contradicting D = 4. Thus ℓ ≤ 10 and W ≥ 5·17−ℓ−D ≥ 71.

**When no two full vertices are adjacent, W ≥ 72.** Suppose W = 71. Then ℓ = 10, D = 4, and all seven heavier rows have weight five. The ten owners in A see 36 incidences into L, leaving a total shortfall of four from four per owner. Each owner seeing a row of weight below four has at most three neighbors in L.

Any four rows of L containing all rows of weight below four must induce a four-cycle. If three or four rows have weight below four, there are two adjacent such rows with combined weight at least five. Their owner sets are disjoint, costing at least five units of shortfall.

Since no single deficit exceeds three, there are two such rows. If adjacent, every pair of the other eight must be adjacent to complete the cycle, impossible. Thus both see all eight. Their weights must be two each by the degree cap. They use just two owners in total, since the eight rows of weight four need at least eight other owners. Each of these eight owners sees four rows of L and has room for at most four heavier rows since its degree is at most nine and it sees v. Each of the two owners shared by the light pair can see at most one heavier row, as 2+2+5+5 < 16. This accounts for at most 34 of the required 35 incidences.

**Arbitrary pivot.** Now 2M+W ≤ d(27−d) gives the three upper bounds 53, 51 and 49. For the lower bounds adjoin v to thirteen vertices of T and use the [independent deletion rule](https://github.com/Digital-ZEL/open-math-agents/pull/69). Starting at sixteen edges on thirteen vertices, the floors through nineteen are 16, 19, 22, 27, 32, 36 and 42.

## Choosing a pivot at order 28

When two full vertices are adjacent, their residual counts sum to the degree sum on the 28−2d vertices outside both neighborhoods. Hence the minimum is at most d(14−d).

Otherwise all p full vertices form an independent set, so p ≤ 13. Their deletion removes exactly dp edges. The whole graph has degree sum at most 28(d−1)+p. Let B(j) denote a lower bound for any j vertices. We need

    2(B(28−p) + dp) ≤ 28(d−1)+p.

For clarity, start with B(14) = 16 for the whole graph. Summing over single deletions gives a trial floor b = ⌈jB(j−1)/(j−2)⌉. For a j-set with b edges the degree cap is c = b−B(j−1). At least 2b−j(c−1) vertices have degree c. When this reaches 3, 6 or 9 we can delete 2, 3 or 4 independent vertices of degree c respectively. If b minus the deleted degrees falls below the known floor on the remaining size, increase b and repeat. Use only sizes at least fourteen.

| Size | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Floor | 19 | 22 | 25 | 30 | 35 | 39 | 45 | 50 | 55 | 60 | 67 | 74 | 80 |

The residual of a full vertex now contains exactly p−1 other full vertices. Thus 2M+W ≤ (d−1)(27−d)+p−1. Also M+d+W is the total number of edges, at least dp+B(28−p). Use both lower bounds on W. At the largest allowed p in each row the second bound matters. Take the larger upper bound over the two cases.

| Degree | Full edge present | Without full edge, p at most | Without full edge, M at most |
|---|---:|---:|---:|
| 8 | 48 | 7 | 46 |
| 9 | 45 | 9 | 45 |
| 10 | 40 | 10 | 44 |

These are arithmetic consequences of the graph arguments. Pivot28.lean checks the numerical implications, taking the floors, light-row result and counting inequalities as hypotheses.

## Replay and file formats

Use Python 3.10 or later, GCC with C++17, nauty 2.8.8 and Lean 4.33.1. Run from this directory. For the catalogue audit use the [McKay archive](https://users.cecs.anu.edu.au/~bdm/data/minbip.tar). The script checks its digest before reading it.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover -v
python3 -B check_witnesses.py
python3 -B replay.py --saved
python3 -B check_catalogue.py "$MINBIP_TAR"
python3 -B light_rows.py
lean EdgeDeficits.lean
lean Cut28.lean
lean Pivot28.lean
python3 -B certify.py > Checked.lean
lean Checked.lean
JOBS=4 python3 -B replay.py --profiles
JOBS=4 python3 -B replay.py
```

Set GENG=geng if required. The last run regenerates the graph6 stream, checks all paired lists and reruns both searches. The profiles option stops before mask assignment. The saved option checks the retained files and tests the terminal loads through the general workflow. Only a complete run checks enumeration.

In profile-counts.txt each line gives zero-based core index, e, first loads and pairs before and after the opposite-total bound. Counts outside the selected edge range are zero. The earlier profiles39.txt comes from PR 92. Each counts.txt line gives index, e, the nine primary counters and the two distinct reverse counters.

The nine counters in results.json count cores with first loads, first loads, pairs before and after the bound, assignments passing degree caps, then residual checks, then maximization, recursive calls and leaves. Each terminal line gives T, 10, 39, index, paired row masks and the witness in hexadecimal. Each row takes two hex digits per side. Labels run through Z, A, B, x, y.

The four new workflows are paired-loads, half-certificate, high-degree-half and five-cut. Their examples are paired.json, certificate.json, high.json and five.json. A search cutoff is inconclusive. The certificate workflow emits Lean source for a supplied instance. Compile it to check the proof.
