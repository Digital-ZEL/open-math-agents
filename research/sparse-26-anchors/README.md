# Four cases for sparse halves at order 26

**Result.** In a maximal triangle-free graph on 26 vertices, suppose every thirteen vertices span at least fourteen edges. The graph must be nonregular with maximum degree eight. Choose a maximum-degree vertex whose closed neighborhood leaves the fewest edges. The only remaining counts are **36, 37, 38 and 39** on seventeen vertices.

This is a computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). At order 26 the target is at most ⌊26²/50⌋ = 13 edges on thirteen vertices. Adding edges until the graph is maximal preserves a violation and can increase the maximum degree. The conclusion about degrees applies after this step.

| Maximum degree after saturation | Previous minimum residual | Now |
|---:|---:|---:|
| 8 | 36–40 | 36–39 |
| 9 | 34–36 | Excluded |

For an arbitrary maximum-degree vertex the remaining range is 36–42. The smaller range requires minimizing. The previous verification through 25 stands. Order 26 and the general conjecture remain open here.

**Method.** Mark an edge and delete both open neighborhoods. The graph outside them has only eight, nine or ten vertices. After its links to the two neighborhoods have been chosen, maximality fixes the rest of the graph.

Two searches produced the same 18,402 terminal assignments with multiplicities. An independent Python checker rebuilt each graph and counted the edges of its supplied half. Run the following for a short audit.

```bash
python3 -B check_witnesses.py
```

The full replay regenerates the three core lists and checks both traversals. Lean verifies four arithmetic implications. The graph arguments and searches are outside Lean. This note makes no prize claim.

## Choosing the marked edge

Call a vertex full when its degree equals the maximum d. Write E for the number of edges. For a vertex v let Mᵥ count the edges outside its closed neighborhood. Since its neighbors are independent, Mᵥ equals E minus their degree sum.

We use the [previous reduction](https://github.com/Digital-ZEL/open-math-agents/pull/82), including the earlier results it cites. After saturation only d = 8, 9 remain. At d = 8 the minimum of Mᵥ over full vertices is at most 40, with equality only for a regular graph. At d = 9 each full vertex leaves at least 34 edges, and some full vertex leaves at most 36.

For a full vertex v, put Wᵥ = E − Mᵥ − d. It counts the edges from its neighborhood to the residual graph. At degree eight Wᵥ ≥ 51. At degree nine Wᵥ ≥ 59, strengthened to 61 when v has no full neighbor.

**Case I.** If two degree-nine vertices are adjacent, take such an edge xy with Mₓ ≤ Mᵧ. The previous pair identity gives Mₓ + Mᵧ ≤ 72. Thus m = Mₓ is 34, 35 or 36. Here x need not be a global minimizer.

**Case II.** If all degree-nine vertices are independent, take a minimizing full x. Again 34 ≤ m ≤ 36. Its neighbors have degree at most eight and degree sum at least 70. At least seven have degree eight. Choose any such y.

**Case III.** At d = 8 consider the endpoint where the minimum is 40. Regularity gives E = 104 and Mᵥ = 40 everywhere. Take any edge xy.

| Case | Degrees of x and y | Outside order | Required Mᵧ |
|---|---:|---:|---:|
| I | 9 and 9 | 8 | At least m |
| II | 9 and 8 | 9 | At least 34 |
| III | 8 and 8 | 10 | 40 |

The bound for y in Case II follows from the seventeen-vertex floor below.

## The two sides and their outside graph

Put A = N(y) ∖ {x}, B = N(x) ∖ {y} and Z = V ∖ (N(x) ∪ N(y)). The sides A and B are independent and disjoint. For i in Z write Aᵢ and Bᵢ for its neighbors on each side, with sizes aᵢ and bᵢ. Write e for the edges inside Z.

    Mₓ = e + Σ aᵢ       Mᵧ = e + Σ bᵢ
    Mₓ + Mᵧ = Σ deg(i) over Z

Every missing edge in a maximal triangle-free graph has a common neighbor. The nonedges ix and iy therefore require both row sizes to be positive. At adjacent rows both pairs of masks must be disjoint. Each sum aᵢ + bᵢ is at most d minus the degree inside Z.

**Forced cross edges.** A vertex of A and a vertex of B can have a common neighbor only in Z. Hence their edge is present precisely when their supports in Z are disjoint. Denote the number of cross edges by C and the number of missing cross edges by F.

**Floors.** Any twelve vertices in the residual at either endpoint span at least fourteen edges. Adjoin that endpoint to see this. Summing over one-vertex deletions lifts a floor L at order j−1 to ⌈jL/(j−2)⌉ at order j. The resulting strengthened floors are

| Residual subset size | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|
| Minimum edges | 14 | 17 | 20 | 25 | 30 | 34 |

At 15 vertices, 24 edges would force maximum degree at most four and at least three fours. Deleting two nonadjacent fours contradicts the thirteen-set floor. At 16 vertices, 29 edges would force at least ten fours and no higher degree. Four independent fours exist by R(3,4) = 9. Deleting them contradicts the twelve-set floor.

In the whole graph a twelve-set with t edges sends at least 14(14−t) and at most 12d−2t edges out. Thus t ≥ 17−d.

## Screening the row sizes

Use nauty 2.8.8 to list all triangle-free graphs on Z up to isomorphism. Order the vertices greedily by most earlier neighbors, then greatest degree, then lowest input label. For a subset U of s rows, let c be its internal edge count and L the sum of its aᵢ. Apply the following tests also to bᵢ with the sides exchanged.

Let p = |A|. Taking all of A with U bounds c+L from below by the residual floors. At p+s = 11, adjoining x gives the whole-graph twelve-set floor. If k = 12−s ≤ p, take x, U and the k vertices of A with fewest neighbors in U. Their fees must sum to at least t = max(0, 14−c). The largest of these k fees is at least ⌈t/k⌉. Consequently

    L ≥ t + (p−k)⌈t/k⌉.

Here k is positive. Every row contributes at least one. Denote the resulting two lower bounds by L_A(U) and L_B(U). Their sum cannot exceed the combined row capacity D(U) = Σ (d−deg_Z(i)) over U.

**Total and complement.** The sum of the aᵢ is q = m−e. With V = Z ∖ U the code uses

    max(L_A(U), q−D(V)+L_B(V)) ≤ L
    L ≤ min(D(U)−L_B(U), q−L_A(V)).

Enumerate a, then b. Check all newly completed subsets at each step. The remaining b total is bounded above by the remaining row capacities after allocating a. It must permit the stated floor on Mᵧ. In Case III each row uses its full capacity.

Two rows are twins here if swapping them preserves the core, including when they are adjacent. Order their pairs of sizes lexicographically. This selects a representative of every orbit because permutations within each twin class preserve the core. The resulting sequence of pairs is called a profile. Each pair uses six bits, three per size minus one.

## Degree deficits and cross edges

For a side of size p, choose the h = 12−p vertices of the opposite side with least cross degree. Take these, the entire first side and the endpoint adjacent to the chosen h. The h degrees must sum to at least 14−h. Taking h+1 instead and omitting the endpoint requires sum at least fourteen. These tests remain necessary using upper bounds on cross degrees.

**Case I.** Both sides have size eight. The degree sum on either is at least 68−9 = 59, so its deficit from eight nines is at most thirteen. Since Wᵧ = 8 + C + m−e ≥ 59, we have F ≤ 13 + m−e.

**Case II.** Let r count the full vertices in Z and put w = Σ bᵢ. The previous reduction gives at most eight full vertices in all. The total deficit below eight is 208 plus the full count minus 2E. As E ≥ m+70, this deficit is at most 76−2m ≤ 8. Use this bound on Z and forbid adjacent full rows. At most 7−r full vertices lie in A. Hence

    m + 61 − w − e ≤ m + Wₓ − w − e
        = Σ deg(u) over A ≤ 56 + 7 − r.

The deficit on A from seven nines is at most 7+8 = 15. The deficit on B from eight eights is at most two by the choice of x and y.

The five smallest cross degrees on A sum to at least fourteen. Thus the other two are at least three each, giving C ≥ 20. As Wₓ = 7+C+w ≤ 63, we have w ≤ 36. The code uses the weaker F ≤ 38, sufficient since F = 56−C ≤ 36.

**Case III.** The six smallest cross degrees on A sum to at least fourteen. The last is at least three and C ≥ 17. The degree sum on A gives 56 = 7 + C + 40−e. Hence e ≥ 8 and F = 40−e. Both side deficits must be zero.

## Assigning the neighborhoods

Sorted profiles with an identical prefix occupy a contiguous block. At a row, branch once for each next size pair and pass its subinterval down the search. For each size try the subsets of that size on its side. Exclude owners used by adjacent earlier rows.

**Column symmetry.** Within a side, owners with equal membership histories are interchangeable. They form consecutive blocks. Use the lowest available positions of each block for a given number of hits. Each row then subdivides the blocks according to membership.

Within a class of twin rows with equal loads, take an assignment whose sequence of paired masks is lexicographically least among all allowed row and owner permutations. At an earlier row j, a later twin could replace j, with its masks minimized inside the blocks before j. If this improves the pair at j, the original sequence was not least. Thus the extra comparison retains a representative. This argument does not require a unique representative.

**Maximality.** Two nonadjacent rows without a common core neighbor must meet on some side. Each new row forbids its rectangle Aᵢ × Bᵢ of cross edges. Once all core neighbors of row i are assigned, a missing link to an owner must have a common neighbor in the core or a still possible common neighbor on the opposite side. The same check can force bits of the second mask as soon as the first is chosen. Forbidden rectangles only grow.

**Capacity.** An owner can still meet at most an independent set of the remaining core vertices avoiding neighbors of its current support. Compute this independence number by including or excluding one vertex. Add the support size, one anchor edge and all still possible cross edges. The shortfall of this upper bound from the degree cap, truncated below at zero, is a lower bound on the final deficit. Apply the deficit budgets for the two sides.

At completion impose the degree caps and Case II independence. Check the neighborhood degree sum at every full vertex, at least 68, 70 or 64 respectively. In Case III require all degrees eight. Retained assignments enter the witness file.

## Finite checks

For each full vertex v, take N(v) and try the remaining 13−d vertices outside its closed neighborhood. The edge count is their internal count plus the sum of their codegrees with v. Each terminal assignment has a half of this form with at most thirteen edges. The program stops with an error if it fails to find one.

| Degrees | m | Profiles | Terminal assignments |
|---|---:|---:|---:|
| 9 and 9 | 34 | 112,191 | 8,922 |
| 9 and 9 | 35 | 77,973 | 1,417 |
| 9 and 9 | 36 | 11,134 | 337 |
| 9 and 8 | 34 | 10,956,442 | 2,287 |
| 9 and 8 | 35 | 6,816,583 | 308 |
| 9 and 8 | 36 | 2,323,547 | 11 |
| 8 and 8 | 40 | 3,245,416 | 5,120 |
| **Total** | | **23,543,286** | **18,402** |

These are assignments, possibly isomorphic or repeated. The primary search entered 667,879,872 recursive calls. The reverse search entered 899,044,445. It tries B first, builds owner blocks by counting, recomputes cross degrees from supports and uses fewer deficit tests. The traversals share profile generation and terminal processing. The terminal multisets agree exactly.

A separate profile implementation balances integer fees to test the cheapest k, decodes the cores again and compares every sorted list. It also computes the next core screen. Both checks depend on the written inequalities and the nauty streams.

The Python audit reconstructs the graphs with sets, checks maximality and counts the induced edges directly. The witnesses range from six to thirteen edges. A further check splits the graphs back into rows and searches in increasing codegree order. It finds a different witness in 18,035 assignments. These witnesses need not minimize the edge count.

## The remaining four cases

Choose a full x minimizing m and a full neighbor y maximizing e for this x. A full neighbor exists since Wₓ ≥ 51 and eight neighbors of degree at most seven would give Wₓ ≤ 48.

There is a choice with **e ≥ m−31**. To see this, first allow y to be any full neighbor. Write sᵧ for the sum of deficits from eight on A. The same six-smallest argument gives C ≥ 17 and

    49 + e = m + C + sᵧ.

If x has a nonfull neighbor, the deficit sum on B is positive. By minimality of m, the deficit on A is at least that on B. Otherwise all neighbors of x are full. As the graph is nonregular, choose a nonfull vertex u elsewhere. Maximality gives a common neighbor y of x and u. This y is full and u belongs to A. In either case some y has sᵧ ≥ 1. Maximizing e preserves the bound.

**A smaller starting list.** For each core, strengthen the single-side lower bound on every subset by summing the bounds for the parts of every bipartition. Also sum over all one-row deletions and divide by the subset size minus one, rounding up. These lifts are valid since the incidences add by row. Reject if twice the resulting bound exceeds the combined capacity on any subset. The whole-core lower bound must fit within m−e ≤ 31.

| Minimum m | Core edges e | Retained cores out of 12,172 |
|---:|---:|---:|
| 36 | 6–10 | 560 |
| 37 | 6–11 | 1,353 |
| 38 | 7–14 | 2,727 |
| 39 | 8–15 | 4,652 |

This leaves 9,292 pairs of core and m, with possible reuse across m. These are necessary conditions only. No completion search for these four cases is claimed. The function anchor_bounds checks a supplied core. The function pivot_completion now accepts a residual on seventeen vertices. Its budget cutoff is inconclusive.

## Reproduction and scope

Use Python 3.10 or later, GCC with C++17, nauty 2.8.8 and Lean 4.33.1. Run from this directory. Set GENG=geng if required. The full replay retains its temporary directory.

```bash
sha256sum -c SHA256SUMS
python3 -B check_witnesses.py
python3 -B roundtrip.py | diff - roundtrip.txt
python3 -B -m unittest discover -v
python3 -B screen_cores.py | diff - cores.json
g++ -O3 -std=c++17 check_profiles.cpp -o check_profiles
./check_profiles | diff - profiles.txt
lean EdgeAnchors.lean
JOBS=4 python3 -B replay.py
```

The three core files are the graph6 streams from `nauty-geng -tq n` for n = 8, 9, 10. Their respective sizes are 410, 1,897 and 12,172 graphs. In terminal.txt, each T record gives core order, m, zero-based core index, paired masks in greedy row order and the witness bit mask. Masks are hexadecimal. Each row uses two digits for A and two for B. Labels run through Z, A, B, x and y in that order.

Each traversal array in results.json lists cores passing the initial bounds, first-side size vectors, paired profiles before and after the final side-sum test, assignments passing degrees, independence and incidence checks, recursive calls and fully assigned mask sequences. The incidence count is the terminal count.

Lean checks the integer fee bound, the mixed degree deficit, the mixed cross-edge bound and the outside-edge calculation. The tests include all labeled maximal triangle-free graphs through six vertices with every oriented edge marked, and all labeled triangle-free graphs of even orders two through six for the neighborhood search.

The edge_anchors and neighborhood_half functions accept the inputs in anchors.json and neighborhood.json. A failed restricted witness search leaves other halves untested. Neither a retained core nor a budget cutoff certifies a counterexample.
