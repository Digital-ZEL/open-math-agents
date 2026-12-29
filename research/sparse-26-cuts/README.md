# Two remaining degrees at order 26

**Partial result for Erdős 128.** If a triangle-free graph on 26 vertices has no thirteen vertices spanning at most thirteen edges, then some maximal triangle-free counterexample has maximum degree eight or nine. In fact every maximal counterexample has one of these two degrees.

Choose a maximum-degree vertex v in a maximal counterexample, write A for its neighborhood and let T consist of the other vertices outside A and v. The following bounds are necessary.

| Maximum degree | Vertices in T | Previous edges in T | New edges in T |
|---:|---:|---:|---:|
| 7 | 18 | 36–48 | Excluded |
| 8 | 17 | 32–47 | 34–44 |
| 9 | 16 | 28–44 | 30–42 |

This continues the [previous reduction](https://github.com/Digital-ZEL/open-math-agents/pull/68), which excludes degrees at most six and at least ten. Adding edges until the graph is maximal preserves the obstruction. This can increase the maximum degree. The degree-seven exclusion here uses maximality and does not separately settle graphs of degree seven before completion.

The proof is computer-assisted. It uses McKay’s enumerations, nauty, an exhaustive search of one cut size and two checks of the new upper bounds. The ranges do not assert existence. The [general conjecture](https://www.erdosproblems.com/128) and order 26 remain open here. There is no end-to-end Lean verification or prize claim.

## Why the cut loses at most 26 edges

Assume for now that the maximal counterexample has maximum degree seven. Write β for the minimum number of edges internal to the two sides of a cut. Restoring a deleted vertex with h neighbors already present costs at most ⌊h/2⌋ internal edges, by choosing its better side.

[McKay’s catalogue](https://users.cecs.anu.edu.au/~bdm/data/graphs.html) gives maximum β equal to 20 on 23 vertices and 17 on 22 vertices. All six graphs attaining 20 on 23 vertices have maximum degree ten. Thus deleting any three vertices here leaves β at most 19. We use the complete lists with suffix x, including nonmaximal graphs.

If a vertex has degree at most five, delete two of its neighbors first, using arbitrary fillers if necessary, then the vertex itself. Restoring in reverse costs at most 1 + 3 + 3. If two vertices have degree six and are nonadjacent, maximality gives a common neighbor. Delete it first and then the two vertices. The cost is at most 2 + 2 + 3. If they are adjacent, delete another neighbor of the first, then the first, then the second, for the same bound. These cases give β ≤ 26. A lone vertex of degree six with all other degrees seven is impossible by parity.

It remains to handle a 7-regular graph. The 42 two-edge paths from one vertex without backtracking end at eighteen possible nonneighbors. Some pair has at least three common neighbors. Delete two such common neighbors, then the pair. These four induce a four-cycle. Restoration costs at most 2 + 2 + 3 + 3.

The remaining 22 vertices span 91 − 28 + 4 = 67 edges, with maximum degree at most seven. A third common neighbor has degree five there. Among the 1,076 graphs attaining β = 17 at order 22, only one has 67 edges and maximum degree at most seven. It has twenty vertices of degree six and two of degree seven. Thus β on the remaining graph is at most 16, giving β ≤ 26 as required. The audit verifies the catalogue properties. Completeness of the lists is an external input.

## Only an 11 by 15 cut survives

Choose a cut attaining β and as balanced as possible. Call the smaller side S and the larger side F, with e and m internal edges respectively. If every (j+1)-set spans at least B edges, a j-set spanning b edges satisfies

    (26−j)(B−b) ≤ 7j−2b.

Starting from fourteen on thirteen vertices, this gives floors 10, 6 and 2 on sizes 12, 11 and 10. In the other direction, summing over deletions gives ⌈jB/(j−2)⌉ on j vertices from B on j−1. The floors on sizes 14 through 17 are 17, 20, 23 and 27. Thus neither a balanced cut nor a 12 by 14 cut is possible, and F has size at most 16.

Both sides have internal degree at most three, since moving one vertex cannot decrease loss. A cubic vertex in F, meaning one of internal degree three, has exactly four crossing edges. Three would let us improve balance at equal loss.

For u in S write r for its internal degree, C for its neighbors in F, c = |C| and k for the number of cubic vertices in C. Flip u and those k vertices to the opposite sides. The neighbors are independent. The loss changes by

    (c−r) + k − 2k = c−r−k.

Each flipped cubic contributes one in isolation. Each of its edges to u stays crossing and requires a correction of two. Thus C contains at least r noncubic vertices, strictly more if the flip would improve balance.

**Suppose F has size 16.** As m ≥ 23, at most two vertices of F are noncubic. At least fourteen are cubic, so we can greedily select four independent cubic vertices, discarding at most four vertices per choice. Since e ≥ 2, take an edge in S. Its ends have disjoint columns C. Each needs at least one noncubic neighbor. Hence there are exactly two noncubic vertices, m = 23, and at both ends r = 1 and k = c−1. Removing the four independent cubic vertices from F and adding either end gives at most 11+c edges on thirteen vertices. So c ≥ 3, and c ≤ 6 by degree. Now 2 ≤ k ≤ 5, and the flip strictly improves balance at equal loss, a contradiction.

## Enumerating the remaining columns

We have |F| = 15, |S| = 11, m = 20 and e = 6. At least ten vertices of F are cubic by the degree sum. Every vertex of F needs at least four neighbors in S. Otherwise choose a cubic vertex distinct from and nonadjacent to it. Adding both to S would give at most 6 + 3 + 4 = 13 edges.

The program columns.cpp takes all triangle-free sides of maximum degree at most three from nauty. For each u in S it assigns one independent subset C of F, called its column. It applies the following necessary tests.

- We have r ≤ c ≤ 7−r and k ≤ c−r. Equality in the latter is forbidden when 2 ≤ k ≤ 4, since then the flip improves balance. If r ≥ 2 and k ≥ 3, replace u in S by three cubic neighbors. They give at most 6−r+9 ≤ 13 edges.
- For every triple B of F, deleting B and adding u must leave at least fourteen edges. The cost is 20 + c − Σ deg_F(i) + e(B) − |C ∩ B|, with the sum over B. The combined degree and hit terms are at most 9 + min(3,k), so the code skips this loop when even that bound suffices.
- Adjacent vertices of S have disjoint columns. Nonadjacent ones without a common neighbor in S need intersecting columns. If at least one has positive internal degree, they cannot share four cubic neighbors. Replacing both by these four would cost at most 5 + 4·2 = 13.
- By maximality every missing cross edge must have a two-edge path. For u the closed F-neighborhood of C together with the columns of its S-neighbors must cover F. Test this when the last required column is assigned. Also check missing edges within F at completion.
- A row i in F needs between four and 7−deg_F(i) memberships. Enforce the upper bound and require enough columns left for the lower bound. There are at least 60 crossing edges, so the total shortfall from degree seven in S is at most 77−12−60 = 5.

Vertices of S with equal open or equal closed neighborhoods can be permuted. Their column masks may be sorted in assignment order, with repetitions allowed. The choice of assignment order affects only the search time.

## What the search found

| Stage | Count |
|---|---:|
| Larger sides generated | 55,662 |
| Smaller sides generated | 34 |
| Larger sides allowing a column of internal degree two or three | 54,436 |
| Pairs of sides started | 1,850,824 |
| Complete assignments before final coverage in F | 19,026 |
| Assignments retained | 5,668 |
| Assignments lacking a verified sparse half | 0 |

The larger-side filter uses the fact that six edges on eleven vertices force a vertex of degree at least two. The 5,668 records involve 131 different larger sides. They count assignments, with possible isomorphisms. The independent Python audit rebuilds the graphs, verifies triangle-freeness, saturation and maximum degree and searches for a thirteen-set. It recounts the edges of each witness directly. The first witnesses have twelve edges in 24 cases and thirteen in 5,644. They need not minimize the edge count.

In example.json the labels 0–14 are F. The following thirteen vertices induce thirteen edges.

    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 20, 22

**A reusable cut test.** For any cut of a triangle-free graph let the margin of a vertex be crossing degree minus internal degree. Fix a center and flip it together with any subset of its crossing neighbors. The change in loss is the center margin plus the sum of the selected margins minus two per selected neighbor. At fixed subset size the smallest margins give the best loss, and the new imbalance is fixed. Sorting the margins at every center therefore finds the best such move, including ties broken by balance.

On the example, flipping 25, 8 and 7 keeps the loss at 26 and reduces the imbalance from four to two. The cut_flips tool finds a balance improvement in 36 records. The other 5,632 are locally optimal under this test. None of these move results is needed to certify a terminal witness. A local optimum does not certify a maximum cut.

## Independent deletions in the two remaining cases

Return to maximum degree d equal to eight or nine. Take v, A and T as on the first page. Each twelve-set in T spans at least fourteen edges by adjoining v. Thus the deletion floors on sizes 13 through 15 are 17, 20 and 24. Independence improves the last bound and propagates the gain.

**Fifteen vertices.** With 24 edges, no vertex could have degree above four, since deleting it must leave at least twenty edges. Degree sum 48 forces at least three vertices of degree four. Two are nonadjacent by triangle-freeness. Deleting them leaves just sixteen edges on thirteen vertices. Thus the floor rises to 25.

**Sixteen vertices.** Averaging now gives at least 29 edges. At equality the degree cap is four, and at least ten vertices have degree four. They include four independent vertices by R(3,4) ≤ 9. Removing these leaves thirteen edges on twelve vertices, impossible. The floor rises to 30. Averaging gives at least 34 edges on seventeen vertices.

For completeness, for six vertices a vertex of degree at least three has three independent neighbors. Otherwise take a vertex and find two nonadjacent vertices among at least three nonneighbors. This gives R(3,3) ≤ 6. On nine vertices degree at least four gives four independent neighbors. A vertex of degree at most two has six or more nonneighbors, including an independent triple. The only other option, a cubic graph on nine vertices, is impossible by parity.

The function deletion_floors implements the general test. Given a lower bound B at size j−1 and a proposed edge count b at size j, the degree cap is D = b−B. There must be at least 2b−j(D−1) vertices of degree D. Whenever the Ramsey bounds give r independent such vertices, b−rD must meet the known floor at size j−r. The range calculator preserves the original arithmetic windows separately.

## Upper bounds from low weights

For x in T let w(x) count its neighbors in A. These weights are positive by maximality on vx. Write W for their sum, M for the edges in T, n = 25−d, k = 13−d and a = d−5. We have 2M + W ≤ dn. Suppose M ≥ 45 for d = 8 or M ≥ 43 for d = 9. It follows that W ≤ H where H is 46 or 58 respectively.

Call a vertex low when its weight is strictly below a. For a subset of T its cost is its weight sum plus its internal edges. Adjoining A shows that every k-set costs at least fourteen and every (k−1)-set at least eight. For the latter, a twelve-set spanning at most seven would force each outside vertex to see at least seven of it. Those fourteen vertices would then be independent.

- For d = 8, nine low vertices would contain four independent vertices. Every other low vertex must see all four to meet the five-set bound. This makes the other five independent, impossible.
- For d = 9, seven low vertices contain an independent triple. Each other low vertex must see at least two of the triple. The other four then form an independent set, impossible.

Enumerate the low weights in sorted order and all labeled triangle-free graphs on them, testing the two cost bounds. If there are l low vertices, set W₀ equal to their weight sum plus a(n−l). Discard W₀ > H. At least max(0, n−l−(H−W₀)) remaining vertices have weight exactly a. Select that many. Their neighborhoods among the lows are independent sets, which may repeat.

Check each selected vertex with every k−1 lows and every selected pair with every k−2 lows. Give the pair an edge whenever their masks are disjoint, the largest possible contribution. Three equal nonempty masks force an independent triple. Test it with every k−3 lows. Each low vertex i has at most d−w(i)−deg_low(i) available incidences. When W₀ = H, every nonlow vertex has weight a and all vertices of T have degree d in the full graph. In that case the available incidences must be exhausted.

## Reproduction and checks

The sorted-weight search in weights.py tries masks in nondecreasing order. No assignment survives, proving M ≤ 44 for degree eight and M ≤ 42 for degree nine. The following counts are before searching combinations of masks.

| Degree | Weight tuples | Labeled low graphs | Single masks |
|---:|---:|---:|---:|
| 8 | 36 | 1,949 | 7,716 |
| 9 | 68 | 399 | 813 |

A second implementation in check_weights.py instead takes all 582 unlabeled triangle-free graphs on one to eight vertices from nauty, tries all applicable weight orders and chooses a multiplicity for each mask. It rules out 148 and 41 eligible weighted cases respectively. These counts use different symmetry conventions.

Use Bash, GCC with C++17, Python 3.10 or later and nauty 2.8.8. Set GENG=geng if needed. From this directory run

```bash
sha256sum -c SHA256SUMS
JOBS=4 bash run.sh
python3 -B half_ranges.py
```

The script downloads [McKay’s archive](https://users.cecs.anu.edu.au/~bdm/data/minbip.tar) with curl, or uses a local path supplied in MINBIP_TAR. It checks SHA-256 before reading the two graph lists. The expected digest is

    0424c19d8a4b00eb449b4c148d27ff38e53a9f1348850451d925b9312f6f7215

The replay directory printed by the script retains the raw assignments. Their digest and the search counts in results.txt use the specified generator order. The tests compare cut_flips with exhaustive moves for all 388 labeled triangle-free graphs on five vertices and all their cuts. They also compare the deletion floors with all labeled triangle-free graphs through six vertices and the original arithmetic windows with direct integer scans.

This is a finite research contribution. To finish order 26, both remaining ranges must still be addressed.
