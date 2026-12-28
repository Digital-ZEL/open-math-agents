# Erdős 23 on 22 vertices · The two residual tests through 27 edges

**Computer-assisted conclusion.** Both finite tests called CutSeven27.Seven and Down28.Eight in [Cut27.lean](Cut27.lean) pass. Together with the [sharp regular bound](../sharp-regular/), this supplies computational evidence with exhaustive coverage for all three inputs to Cut27.remaining. The tests concern the order-22 reduction for a saturated graph of minimum degree at least four, with a maximum-degree pivot of degree at most ten and the additional hypotheses of [the indicated H1](https://github.com/lefttosolve2/open-math-agents/blob/3d52a981dccaa2cb34b0722dc8a934ec08d4032a/reductions/Erdos23.erdos_23.variants.n5.R2.H2.R1.H1.R2.H2.R1.lean).

The Lean theorem remains conditional. Its receipt is relative to the existing project imports. Generation, screening, branching and the link between search records and formal inputs run outside Lean. No claim of a fully formal resolution of H1, the unrestricted 22-vertex bound or the general conjecture is made here.

## What is tested

Write a for the degree of the pivot. Its a neighbors form an independent set. After removing those neighbors and the pivot there are n=21−a vertices left in T, spanning m edges. Each neighbor contributes a row J of its neighbors in T. We work with a multiset of a rows. Row order does not matter. Repeated rows are allowed.

Each row is independent and dominates T outside itself, with size between 3 and a−1. A vertex x has degree d(x) in T and occurs in h(x) rows, with 4 ≤ d(x)+h(x) ≤ a. Each vertex must occur. Each nonadjacent pair in T lacking a common neighbor in T must occur together. These are the corresponding requirements in Support.Arrangement, Support.Fits and Rim.Allowed. In particular d(x)≤a−1.

Fix the pivot outside S ⊆ T. A row vertex can be colored either way, independently of the other rows. Its minimum contribution to the number of monochromatic edges is

```
fee(J,S) = min( |J ∩ S|, 1 + |J outside S| ).
```

The 1 counts the edge back to the pivot. The total is m minus the edges of T crossing S, plus the sum of the fees. We need at most 17. Lean counts both orientations and asks for 34. Any explicit coloring of the expanded graph gives an upper bound on the minimum for the S it induces, after swapping colors if necessary.

## Enumeration

| Remainder | Edges | Generated | After graph tests | Exact branching | Final families |
|---|---:|---:|---:|---:|---:|
| 13 vertices | 18–27 | 18,838,128 | 10,329,400 | 82 | 23 |
| 14 vertices | 18–26 | 353,886,101 | 58,822,627 | 3,203 | 55 |
| 14 vertices | 27 | 33,987,903 | 5,725,039 | 16,366 | 666 |
| **Total** | | **406,712,132** | **74,877,066** | **19,651** | **744** |

The columns count graphs until the last column, which counts attachment multisets. A graph can admit many multisets. No 22-vertex isomorphism count is implied. The runs include previously listed graphs. They never require a proof that an input lies outside one of those tables. They also omit the additional FamilyScreen test, so those omissions can only enlarge the search.

### Graph tests

Generate every triangle-free graph at the specified orders, degree limits and edge counts with nauty geng. Include disconnected graphs. The generator works up to isomorphism. All subsequent tests are invariant under relabeling when rows and cuts are transported with the vertices. Each residue class of the generator runs once in the reported totals. Replays and alternate solvers do not add to those totals.

For independent U ⊆ T, write d(U) for the sum of its T-degrees. If no cut works, then

```
18 + d(U) ≤ m + ∑ fee(J,U).
```

Let gap(U)=m−18+a|U|−2d(U). Double-count row incidences in U, then subtract the last inequality from the degree cap. For any submultiset P of the rows,

```
∑ over x in U of (a−d(x)−h(x)) + ∑ over J in P of (|J ∩ U|−fee(J,U)) ≤ gap(U).
```

[JointGap.lean](JointGap.lean) proves this inequality, including repeated rows. Hence the gap is nonnegative. Testing neighborhoods gives the neighbor inequalities, and summing those gives 2∑d(x)² ≤ n(m−18)+2am. The global moment, independent-set bound and small-complement restrictions in census.cpp are also direct hypotheses of Complement22.Conditions. Specifically |U|≤8, and twice the number of edges in T outside U plus 36 for |U|=8, or plus 34 when at most six vertices remain, is at most a(n−|U|).

A single row cannot incur a discount greater than the gap. After removing incompatible rows, each vertex must still be able to cover all its required partners with at most a−d(x) rows containing it. The local check may skip testing some vertices. It rejects only on a proved failure of this necessary condition. Skipping a test retains extra inputs.

### Strict integer inequalities

For each surviving base, the separation program tries to find nonnegative integer weights w(U) on independent sets such that for **every** permitted row J,

```
∑ w(U) [18−m+d(U)−a fee(J,U)] > 0.
```

Summing these inequalities over the a actual rows contradicts the failed-cut inequalities. A floating-point simplex proposes weights. Acceptance requires a positive margin recomputed with signed 64-bit integers on every row, or the direct one-set version of this test. Each coefficient is bounded by 10¹⁰, there are at most 16,384 sets and each bracket has magnitude below 200, keeping the sum inside 64 bits. An unsuccessful search sends the graph to exact branching. The faster 14-vertex pass first tries maximal independent moves, then falls back to all independent moves.

### Two checks of the attachment families

[direct.cpp](direct.cpp) tracks remaining vertex capacities and uncovered required pairs. It chooses an outstanding pair with the fewest eligible rows and branches on its earliest eligible witness in the current order. Earlier witnesses are excluded only in later branches. The chosen row remains available. If no pair remains, the least selected row can go next. Every multiset is therefore represented. The forced-vertex and reachability tests only reject branches that cannot meet the lower or upper degree bounds or cover the required pairs. It tries independent cuts first, then all subsets when needed.

[audit.cpp](audit.cpp) scans subsets in descending mask order, fixes an order of row types and branches on their multiplicities. It enforces a required pair at the last position where that pair can still be covered. Partial discounts are checked against the joint gap above. It repeats the independent-cut test at the leaves. Both traversals produced the same sorted list of families requiring a general cut, including multiplicities.

Each remaining family is decoded into a 22-vertex graph. Vertices 0 through n−1 are T, vertices n through 20 are row vertices, and 21 is the pivot. Each line has a graph6 key and the row masks. Bit i denotes vertex i. The witness generator checks the degree limits, triangle-freeness and required common neighbors, then produces a concrete coloring. The standalone Lean modules check each recorded coloring on its explicit list of undirected edges. Independently, the Math Harness triangle-cut workflow optimizes the full graph by fixing a maximum-degree pivot, enumerating the remaining colors in Gray code order and optimizing each neighbor.

The direct traversal tested 208,555,665 completed families. The second traversal rejected more partial choices and tested 163,240,909 completed families. Both retained the same 744 families. [TailCuts.lean](TailCuts.lean) covers the 689 from the 13-vertex and 27-edge runs. [ExtraCuts.lean](ExtraCuts.lean) covers the other 55. Of the first successful cuts, 573 have loss 17. The separate exact optimization gives loss 17 in only nine records. These nine include possible relabelings. They are not a classification of extremal graphs.

| Optimal loss | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Families | 15 | 49 | 156 | 201 | 211 | 103 | 9 |

The graph lists and supplied colorings suffice to check the upper bounds. The histogram of optima uses the additional optimization run. A separate exhaustive check fixes vertex 21 and tries every subset of the other vertices. All 1,560,281,088 cut evaluations across the 744 records confirm the optima. Math Harness receipts 250, 256 and 266 cover the joint inequality and the two witness lists respectively.

## Reproduction

Use Python 3.10 or newer with assertions enabled. For regeneration use g++ supporting C++17 and nauty 2.8.8. GENG can be an absolute path to geng or nauty-geng. JOBS defaults to four and controls parallel shards. Set TMPDIR to a drive with room for the generated graph6 rows. The full search takes substantially longer than checking the archived witnesses.

```sh
python3 -B verify.py
python3 -B exhaust.py
python3 -B search.py
# The stages can also be run separately
python3 -B search.py thirteen
python3 -B search.py top
python3 -B search.py fourteen
# In Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474
lake env python3 -B /absolute/path/to/verify.py --lean
```

The verifier checks both sets of explicit colors and compares generated Lean text to the archived sources. With --lean it also rebuilds the standalone modules and runs leanchecker. It checks the prior conditional theorem's source and receipt hashes only. Its historical project imports are separate. The optional optimal.py helper uses the installed Math Harness directory in H. The public witness verifier needs no private library.

In statistics.json the screen columns are below the edge floor, degree cap, above the edge ceiling, degree moment, neighbor test, independent gap, small complement, unsupported, unsupported after discounts, local cover failure, retained. The separation columns count input graphs, retained graphs and terms in successful certificates. The direct columns count graphs, visited nodes, completed families, families passing all independent moves and failures. The audit columns count graphs, nodes, completed families after pruning and families passing independent moves. Floating-point search order may change the number of certificates found on other machines. A discrepancy in the archived final families triggers a replay error and requires inspection.
