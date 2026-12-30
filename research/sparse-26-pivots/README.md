# Eight cases for sparse halves at order 26

**Result.** If a maximal triangle-free graph on 26 vertices has no thirteen vertices spanning at most thirteen edges, choose a maximum-degree vertex whose closed neighborhood leaves as few edges as possible. Only eight pairs of maximum degree and residual edge count remain. At degree eight a minimum of 40 requires an 8-regular graph.

| Maximum degree | Residual vertices | Any maximum-degree pivot | Minimizing pivot |
|---:|---:|---:|---:|
| 8 | 17 | 36–42 | 36–40 |
| 9 | 16 | 34–41 | 34–36 |

The last column suffices for an exhaustive search. The wider ranges apply when the pivot is arbitrary. No row asserts existence.

Assume every thirteen vertices span at least fourteen edges. Adding edges until the graph is maximal preserves this property and may increase the maximum degree. Every missing edge now has a common neighbor. We use the [cut reduction](https://github.com/Digital-ZEL/open-math-agents/pull/69), [degree-eight lower bound](https://github.com/Digital-ZEL/open-math-agents/pull/70) and [earlier degree-nine search](https://github.com/Digital-ZEL/open-math-agents/pull/79). These give degrees eight and nine with respective lower bounds 36 and 33.

**New steps.** A finite check on weights strengthens both upper bounds. A search from ten families of smaller graphs rules out 33 at degree nine. Comparing adjacent pivots then shortens the search in both degrees. The pivot argument also covers the case where all maximum-degree vertices are independent.

For a quick inspection, run `python3 -B check_witnesses.py` in this directory. It reconstructs all 5,915 terminal graphs and recounts the edges on the supplied thirteen-sets. The full replay regenerates the inputs and runs two completion searches.

This is a computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). Order 26 and the general conjecture remain open here. Lean checks three numerical implications. The graph arguments and finite searches are outside Lean. There is no prize claim.

## Incidences around a pivot

Let d be the maximum degree, v a vertex of that degree, A its independent neighborhood and T the remaining graph. Write n = 25−d, M = e(T), k = 13−d and a = d−5. Each owner u in A gives a column of neighbors in T. This is a maximal independent set of T. A missing edge from u into T needs a common neighbor there.

For i in T let wᵢ count its column memberships. Maximality on vi gives wᵢ ≥ 1. Write W for the sum of all weights. The degree sum on T is 2M+W ≤ dn. The following bounds hold at every maximum-degree pivot.

| Degree | Column size cap | Lower bound on W |
|---:|---:|---:|
| 8 | 7 | 51 |
| 9 | 8 | 59 |
| 9 | 7 | 61 |

**Subset costs.** A twelve-set spanning b edges sends at least 14(14−b) edges out and at most 12d−2b. Thus b ≥ 17−d for d in {8,9}. For any subset of T let its cost be its weight sum plus its internal edges. By adjoining A, every (k−1)-set costs at least 17−d and every k-set costs at least fourteen.

**Column types.** A column of size s has 2 ≤ s ≤ d−1, since even one vertex of T cannot dominate all the others. Each member i has at most d−wᵢ neighbors in T, so these capacities sum to at least n−s. Within a column, the two subset costs are pure weight sums. Any k+1 members also have weight sum at least 15+k. Adjoin all of A except their owner to form thirteen vertices, losing k+1 memberships.

Group the rows by weight. If c rows have weight j, their total demand is jc. A column type records how many of each weight it uses, bounded by the group sizes. Enumerate the types passing the preceding inequalities, and pack d types with repetition to meet every demand. At each step some remaining type has size at least the average demand per remaining column. Trying all such choices is exhaustive. This relaxation ignores the identities of equal-weight rows.

## Checking the weight bounds

Call a row low if its weight is below a. We use the facts that six triangle-free vertices contain an independent triple and nine contain an independent four-set. For six, use three neighbors or two nonadjacent nonneighbors together with their vertex. For nine, use four neighbors or a triple among six nonneighbors. The remaining cubic case has odd degree sum.

At degree eight, nine lows give four independent lows. Each other low must see all four to meet the five-set bound. This makes the other five independent, impossible. At degree nine, seven lows give an independent triple. Each other low needs at least two neighbors in the triple. Those four have pairwise intersecting neighborhoods and are independent, again impossible.

For each proposed violation of the table enumerate sorted positive weights up to d. At least one low is necessary since na exceeds the tested limit. Generate every labeled triangle-free graph on the lows passing the two subset bounds. Retain weights admitting a column packing.

**Rows of weight a.** For each such row choose an independent neighborhood among the lows. Test it with every k−1 lows. Test every pair with k−2 lows, allowing an edge between the pair whenever their neighborhoods are disjoint. Three copies of one nonempty neighborhood force an independent triple. Test it with k−3 lows. The capacity left at low i is d−wᵢ minus its degree among lows. Try the neighborhoods as a multiset respecting these capacities.

**Final test.** Every owner missing i needs a residual neighbor of i in its column. Thus wᵢ plus the weights of all residual neighbors must reach d. A potential nonlow neighbor forms an independent set with the low neighbors of i. Omit it from the upper bound if its weight plus the smallest k−2 of those low weights falls below 17−d. Count every other nonlow row in full.

| d | W at most | Size cap | Weight lists with low graphs | Packable | Low graphs tested | Pass neighborhood test | Survive |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 50 | 7 | 304 | 56 | 912 | 5 | 0 |
| 9 | 58 | 8 | 11 | 7 | 47 | 0 | 0 |
| 9 | 60 | 7 | 56 | 8 | 27 | 0 | 0 |

A second implementation uses all 582 unlabeled triangle-free graphs through order eight from nauty, all low weight orders, smallest-first packing and neighborhood multiplicities. It independently rejects 593, 31 and 31 packable weighted cases, respectively. The counts use different symmetries.

## Choosing the pivot

Call a vertex full when its degree equals d. For adjacent full vertices x,y, the neighborhoods N(x), N(y) are disjoint independent sets. Let Z be the other 26−2d vertices. The two residuals count each edge inside Z twice and each edge leaving Z once. Neither x nor y sees Z. Thus

    Mₓ + Mᵧ = Σ deg(z) over z in Z ≤ d(26−2d).

Equality requires every vertex of Z to be full. Also Mₓ equals the total edge count minus the sum of degrees on N(x), by independence. The function pivot_choice uses this formula and returns a minimizing pivot, a relabeled residual and an adjacent-pair certificate when available.

At degree eight the incidence bound gives M ≤ ⌊(136−51)/2⌋ = 42. Each full vertex has at least three full neighbors since eight columns of size at most six supply at most 48 incidences, and each seven adds one. The pair bound gives a minimum at most 40.

**The endpoint at degree eight.** Suppose the minimum is 40. Every full edge attains equality. If there is a nonfull vertex u, then on every full edge u sees exactly one endpoint, by equality and triangle-freeness. In the graph H induced by full vertices this gives a bipartition. Every nonfull vertex selects exactly one side of each connected component, since its choices alternate on edges.

Every component is complete bipartite. Two opposite-side vertices in it cannot have a common full neighbor by bipartiteness, or a common nonfull neighbor by the side rule. Maximality forces their edge.

For an edge of a component of order s, the full vertices in the two neighborhoods are exactly that component. The ten vertices outside are full. Thus every component has order s = |H|−10, and s ≥ 6 by minimum degree three in H. The other components partition ten vertices, forcing s = 10 and two components. Each has at most 25 edges, so at least 8·20−2·50 = 60 edges must run to the six nonfull vertices. They have capacity at most 42. This contradiction proves regularity.

## Degree nine without a full edge

At degree nine a full edge gives a minimum at most 36. For an arbitrary full vertex with a full neighbor, the pair bound and the earlier floor 33 give at most 39. Without a full neighbor all columns have size at most seven. Then W ≥ 61 gives M ≤ ⌊(144−61)/2⌋ = 41.

Suppose now that all p full vertices are independent. Let E be the total number of edges. Then 9p ≤ 8(26−p), so p ≤ 12 and 2E ≤ 208+p. In particular E ≤ 110.

We will need deletion floors. If all (j−1)-sets in a graph have at least B edges, all j-sets have at least ⌈jB/(j−2)⌉ edges, by summing over deletions. From fourteen edges on thirteen vertices this gives 17, 20, 23 and 27 on sizes 14 through 17.

**At most eight vertices are full.** Ten independent full vertices leave at most 110−90 = 20 edges on sixteen vertices. If p = 9, then E ≤ 108 and deleting the nine leaves at most 27 edges on seventeen vertices. Equality would force maximum degree at most four and at least three vertices of degree four by the degree sum. Two are nonadjacent, and deleting them leaves nineteen edges on fifteen vertices, impossible.

**There must be a pivot with M ≤ 36.** Otherwise, at every full vertex the sixteen rows in T have total deficit from degree nine

    144 − 2M − W ≤ 144 − 74 − 61 = 9.

There are 17−p ≥ 9 nonfull rows, since the pivot has no full neighbor. Equality is necessary throughout. Thus p = 8, M = 37, W = 61 and every nonfull row has degree eight. The owners have degree sum 9+61 = 70, so some vertex has degree below eight. At every full pivot, every such vertex must be an owner. It would therefore have eight full neighbors, a contradiction.

This proves the minimizing upper bound in all cases. The next two sections address the lower endpoint 33 for an arbitrary full pivot.

## Ten ways to build a residual with 33 edges

Fix d = 9 and M = 33. Adjoining v to any twelve vertices of T gives the floor fourteen. Deletions give floors 17, 20 and 24 on 13, 14 and 15 vertices. Equality at 24 would force degree at most four and at least three fours. Deleting two nonadjacent fours violates the thirteen-set floor. Hence the fifteen-set floor is 25 and the maximum degree in T lies between five and eight.

**Excluding eight.** Deleting an eight leaves fifteen vertices with 25 edges. By the [15-vertex lemma](https://github.com/Digital-ZEL/open-math-agents/pull/79), five degree-four vertices induce a five-cycle and the rest have degree three. If r of the eight independent neighbors lie on that cycle, deleting them all leaves 1−r edges, including at least 5−2r cycle edges. This forces r ≥ 4 although r ≤ 2.

| Maximum in T | Insertions in order | Core orders and edge counts in the same order |
|---:|---|---|
| 5 | 5, 55, 555 | 15/28, 14/23, 13/18 |
| 6 | 6, 56, 556, 66 | 15/27, 14/22, 13/17, 14/21 |
| 7 | 7, 57, 67 | 15/26, 14/21, 14/20 |

Each digit inserts a vertex adjacent to an independent set of that size. Equal digits form an independent group. Generate all triangle-free cores up to isomorphism with maximum degree four, lowered to three for 13/17 and 14/20 by deletion. In 14/21 the fours form a clique by the twelve-set floor.

**Five.** Remove a largest independent set among the fives. It has size at most three by the twelve-set floor. All remaining degrees drop to at most four.

**Six.** Two nonadjacent sixes give 66. Otherwise remove one six, leaving 15/27 of maximum degree at most five since the sixes form a clique. Remove a largest independent set of its fives. Three would leave twelve edges on twelve vertices.

**Seven.** Remove one seven, leaving 15/26 of maximum degree at most six. A six gives 67. Otherwise any fives form a clique by the thirteen-set floor. Remove one if present.

## Screening the attachments

For a single removed five, the fives at that stage form a clique. The insertion hits at most one old four. Likewise the six in 56 or 556 hits at most one current five. In repeated groups try unordered choices with repetition, keeping old degrees within the target maximum. The last digit of a mixed group may see earlier insertions.

For 55 and 555 let H be the graph of fives, r the number removed. Its independence number is r. Thus H has at most five or eight vertices respectively, and maximum degree at most r. Each old five sees a removed vertex. When r = 2, at most one old five can miss either removed vertex, since two missing it would both see the other and form an independent triple with the missed vertex. Among largest independent sets choose one maximizing the sum of degrees in H. Reject any one-vertex exchange that improves this sum. These tests preserve at least one choice.

**Large columns.** If there is no column of size eight, at least seven columns have size seven, since W ≥ 61. Their union covers at least fourteen rows. Otherwise three rows outside have weight at most two each. The triple costs at least eight, forcing all three weights to be two and the triple to have two edges. But all three must lie in both remaining columns and are independent. A row in every size-seven column has residual degree at most two.

Before listing columns the code accepts either an independent eight-set or a union of at least fourteen vertices over independent seven-sets. It branches on the inserted vertices and computes the independence number and union of maximum independent sets in each remaining core by including or excluding a vertex. A tie unions the two masks.

**Deletion tests.** Four deletions may lose at most nineteen edges. The code omits this test in 5 and 55, retaining a superset. For a column C of size s and five deletions D, adding v and the owner to the remaining eleven gives

    Σ deg_T(i) over D + |D ∩ C| − e(D) ≤ 20+s.

Delete the largest min(s,5) degrees in C first. For s ≥ 5 their sum is at most 20+s. For s = 2,3,4 the caps are 9,14,17 from floors 24,19,16 outside C, as in the earlier search. Apply the full test by decreasing degree plus the hit indicator. Ignoring edges among deletions upper-bounds the remaining loss.

## Completing and auditing the graphs

Enumerate maximal independent sets as cliques in the complement. Check large columns and pair coverage before and after the full deletion test. Every nonedge of T without a common neighbor there needs a column containing both ends. A uniquely supporting column is compulsory. Count such columns once each, check row capacities and bound W using the largest available size for all open slots.

Choose nine columns with repetition. As in [the prior completion proof](https://github.com/Digital-ZEL/open-math-agents/pull/79), the sum of weights truncated at four must reach 56. Check capacities, positive weights, all required pairs and all four-row costs. One traversal orders columns by size and tracks the last available support of each pair. The other branches on uncovered pairs first. Their terminal multisets agree, including multiplicities, on the common screened inputs.

| Insertions | Constructed | Screened | Terminal |
|---:|---:|---:|---:|
| 5 | 655,476 | 12,082 | 243 |
| 6 | 99,594,496 | 150,091 | 311 |
| 7 | 29,846,630 | 15,143 | 71 |
| 55 | 468,167,322 | 2,277,959 | 3,117 |
| 56 | 5,082,424,441 | 3,561,693 | 1,624 |
| 57 | 5,290,847 | 18,156 | 52 |
| 66 | 2,509,041 | 40,021 | 22 |
| 67 | 56,680 | 1,707 | 1 |
| 555 | 5,201,787,155 | 8,317,905 | 404 |
| 556 | 126,939,439 | 401,925 | 70 |
| **Total** | **11,017,271,527** | **14,796,682** | **5,915** |

For each residual subset and pivot choice, take the cheapest required owners by their intersection sizes. Each terminal assignment yields a thirteen-set with at most thirteen edges. A separate audit reconstructs the graph, checks maximality, triangles and maximum degree, then recounts the witness edges directly. The counts at 10, 11, 12 and 13 edges are 56, 718, 1,324 and 3,817. These witnesses need not be optimal. Assignments can repeat or be isomorphic.

## Reproduction and limits

The Python completion solver independently rules out all 3,087 distinct labeled residuals in the terminal file. It checks 384,281 assignments and 77,042,104 residual masks. The two C++ searches share a screen. Rechecking terminal residuals does not prove that the input generation is exhaustive. That step uses the written cases and nauty 2.8.8.

Direct subset enumeration on all 3,087 terminal residuals recovers the same 33,416 admissible columns and agrees with the independent-set test for all three core orders. This checks the shared screen only on terminal inputs.

The pivot check directly deletes each closed neighborhood in all 5,915 records. In 4,879 records changing pivot gives fewer than 33 residual edges. In the other 1,036 the minimum is 33. All records have direct witnesses regardless of this observation. In choice.json, pivot 25 leaves 33 edges and pivot 18 leaves 30.

Use Python 3.10 or later, nauty 2.8.8, GCC with C++17 and unsigned 128-bit integers, and Lean 4.33.1. Set GENG=geng if needed. The full replay needs several gigabytes of temporary space and retains its printed directory.

```bash
sha256sum -c SHA256SUMS
python3 -B check_witnesses.py --resolve
python3 -B weights.py | diff - weights.txt
python3 -B check_weights.py "${GENG:-nauty-geng}" | diff - check_weights.txt
python3 -B repivot.py | diff - repivot.txt
g++ -O3 -std=c++17 check_screen.cpp -o check_screen
./check_screen < terminal-33.txt | diff - check_screen.txt
python3 -B -m unittest discover -v
lean PivotChoice.lean
JOBS=4 python3 -B replay.py
```

PivotChoice.pair verifies the numerical pair bound and its equality condition from incidence counts. The other two lemmas verify the independent-case deficit calculation and the component arithmetic. The tests include all labeled triangle-free graphs through six vertices, as well as forward enumeration of small column packings.

In results.json the seven screen counts are inputs, retained cores, constructions, residuals passing the independent-set test, four-deletion survivors including skips, early coverage and final screening. The completion counts are calls at depths zero through nine, positive assignments and terminals. Each record holds sixteen adjacency masks, nine column masks and a witness mask. Vertex 25 is the pivot.

The function pivot_weights tests only column histograms. A packing is necessary, and a budget cutoff is inconclusive. The function half_ranges separates the any-pivot bounds in remaining from minimum_pivot_ranges. The extra condition at 40 applies only to the latter.
