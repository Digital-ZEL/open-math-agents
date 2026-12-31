# Sparse halves in 9-regular graphs

**Result.** Every 9-regular triangle-free graph on 28 vertices has fourteen vertices spanning at most fifteen edges. In a maximal such graph, at least eighteen vertices can each be isolated in some such half.

Call a vertex **good** if there is a sparse half in which it is isolated. Equivalently, thirteen vertices outside its closed neighborhood span at most fifteen edges. In the maximal case we obtain a stronger local conclusion. At most one edge joins two vertices that are not good. The graph with such an edge is unique up to isomorphism, including the marked edge.

Consequently, take any vertex and two of its neighbors. At least one of the three is good. A second construction uses the four-cycle counts at a single vertex and needs at most 1,276 choices. The worked example shows why the choice of edge matters.

**Effect on [Erdős 128](https://www.erdosproblems.com/128).** Add edges preserving triangle-freeness until every missing edge has a common neighbor. For a vertex of maximum degree, the residual consists of the vertices outside its closed neighborhood. Minimize its edge count over all maximum-degree vertices. The [previous reduction](https://github.com/Digital-ZEL/open-math-agents/pull/105) required regularity at both upper endpoints. Excluding the 9-regular case leaves twelve possible pairs.

| Maximum degree | Residual order | Any such vertex | Minimizing vertex |
|---:|---:|---:|---:|
| 8 | 19 | 44–51 | 44–48 |
| 9 | 18 | 38–50 | 38–44 |

Only the minimum 48 still requires regularity. These are necessary conditions. Order 28 as a whole and the general conjecture remain open here. This is a computer-assisted result with no prize claim.

## A test at any marked edge

Let G be maximal triangle-free and 9-regular on 28 vertices. Mark an arbitrary edge xy. Let A consist of the neighbors of y other than x. Let B consist of the neighbors of x other than y. Each side is independent of size eight. The ten remaining vertices form the outside graph Z, with e edges. Call its vertices rows.

The residual of x is A together with Z. Every residual has 45 edges since the 126 edges of G include exactly 81 meeting the independent neighborhood of its pivot. For a row i, let Aᵢ and Bᵢ be the sets of its neighbors on the sides, of sizes aᵢ and bᵢ. Each is nonempty by maximality at ix and iy. Thus

    aᵢ + bᵢ = 9 − deg_Z(i),       Σ aᵢ = Σ bᵢ = 45 − e.

To isolate x in a half, choose s rows U and the k = 13−s vertices of A with fewest neighbors in U. The resulting edge count is the cost inside U plus the k cheapest fees. Here s ranges from five to ten. Exchanging the two sides tests y. These tests find the best half isolating either endpoint, since every such half has one of these forms.

**Screening the sizes.** Suppose both endpoints fail. If U spans c edges, put t = max(0, 16−c). The k cheapest fees must sum to at least t. Each other fee is at least ⌈t/k⌉. Hence on either side the sum over U is at least

    L(U) = max(s, t + (8−k)⌈t/k⌉).

For fewer than five rows use L(U) = s. The second program obtains the bound by distributing a trial total as evenly as possible. Moving one unit from a largest fee to a smallest fee when they differ by two or more cannot decrease the sum of the k smallest fees. This proves the two calculations agree.

## Why regularity fixes the column sizes

Each owner u in A has a support S of rows seeing u. It is independent. The owners in B that cannot see u are exactly the union F of the masks Bᵢ over i in S. Indeed a cross pair has a common neighbor precisely when its supports intersect. Triangle-freeness excludes these pairs, and maximality forces every other cross edge.

Counting the one edge to y, the hits in Z and the remaining cross edges gives

    9 = 1 + |S| + 8 − |F|,          |S| = |F|.

This also holds on the other side. A support containing row i must therefore have size at least bᵢ. Exchanging sides bounds both loads by the maximum size of an independent set of Z containing i. The total on either side cannot exceed eight times the independence number of Z.

For a partial assignment, let H be the support so far and R the unassigned rows with no neighbor in H. Any completion has at most |H| + α(R) hits. It must have at least as many hits as the number of opposite owners already forbidden. This is a test at each column, even when the sum of the remaining capacities looks sufficient.

**Example.** Two disjoint five-cycles on the ten rows have e = 10 and independence number four. The required total is 35, but the eight columns can supply at most 32. The regular-columns workflow reports this before assigning a single row.

**General form.** For degree d and order n, each side has d−1 owners. A regular completion needs nd/2−d²−e hits on each side. The equality between support size and forbidden count is unchanged. The workflow compares the required total with both sums of column bounds. Passing is only a necessary condition.

## Exhaustion of the ten-vertex graphs

The supplied core10.txt contains one representative of each triangle-free graph on ten vertices in graph6 format. It was generated with nauty 2.8.8. The replay verifies coverage independently without requiring nauty.

Starting with the empty graph, insert a new vertex with each possible independent neighborhood. Each extension is triangle-free. Conversely deleting any vertex of a triangle-free graph gives a smaller graph and such a neighborhood. Group by degrees and the neighbor degree counts, but discard a duplicate only after finding a bijection preserving every pair. At order ten preload the supplied list, reject any duplicates or triangles, and require every extension to match an entry.

| Order | Extensions | Representatives |
|---:|---:|---:|
| 6 | 235 | 38 |
| 7 | 984 | 107 |
| 8 | 4,283 | 410 |
| 9 | 24,149 | 1,897 |
| 10 | 163,707 | 12,172 |

**Load profiles.** For each core, order the rows by most neighbors already chosen, then largest degree, then lowest input label. Write D(U) for the sum of 9−deg_Z(i) over U. The sum of the first loads over U must lie between L(U) and D(U)−L(U). Impose this interval also on the complement by subtracting from 45−e. Test newly fixed subsets as each size is set. Adjacent rows must have disjoint masks, so their loads on each side sum to at most eight.

Two rows interchangeable by a transposition of the core may be sorted by increasing aᵢ. Their degrees agree, so this sorts bᵢ in decreasing order. Equal loads admit all row permutations. The searches include every core edge count, even those below five.

## Two searches over the assignments

The programs were written separately. They share the mathematical bounds, input, row order and symmetry conventions. The first adapts the [degree-ten search](https://github.com/Digital-ZEL/open-math-agents/pull/104). Both keep every labeled terminal assignment that passes the stated tests.

**Owner symmetry.** Owners on one side with identical histories can be interchanged. Start with one block and put selected positions first within each block. A new mask splits a block into the selected and unselected parts. This retains a representative by successively permuting columns without changing earlier masks.

**Rectangles.** Sort the paired load words and descend through contiguous blocks with the same prefix. Choose A masks first. Each pair of masks forbids its cross rectangle. Maintain the forbidden masks, support sizes and blocked future rows. Compute independence numbers by including or excluding one vertex. Reject a column exceeding its capacity and a side forbidding more than 45−e pairs.

**Supports.** Store right loads in a prefix tree and choose B masks first. Enumerate all independent sets of the core. For every prefix of each set record the largest possible final size. Rebuild forbidden masks from column supports. This program defers the cap of eight on the number of hits to its final degree check, causing 4,898 additional visits in six cores. The terminal multisets agree.

**Maximality.** Nonadjacent rows without a shared core neighbor must meet on some side. When all core neighbors of a row are assigned, a missing link to an owner requires a common neighbor in the core or a still possible common neighbor opposite. A new rectangle can only destroy cross links. The first program also uses this test before branching to require or forbid individual bits of the second mask. At completion form all cross edges between disjoint supports and check regularity.

## The single exceptional edge

Both programs give the same number of profiles on every core. The complete output multisets also agree after rebuilding every labeled adjacency matrix. Counts include isomorphic and repeated assignments.

| Stage | Count |
|---|---:|
| Cores admitting a size profile | 8,896 |
| Paired size profiles | 10,323,928 |
| Cores producing a terminal assignment | 92 |
| Terminal assignments | 1,729 |
| Neither endpoint good | 1 |

For each terminal assignment, test both endpoints by the cheapest-fee rule. The following are the minima for those two endpoints together.

| Edges | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Assignments | 10 | 396 | 164 | 326 | 282 | 428 | 122 | 1 |

The sole failure is on zero-based core 2675. Its ten paired masks, in hexadecimal with the A mask first in each pair, are

    0303 0c0c 1c1c 2323 1c1c 2323 f0f0 f0f0 f0f0 f0f0

In exception.json the marked endpoints are 26 and 27. A separate count over all 8,568 thirteen-subsets of each residual gives minimum sixteen for both. Testing the other 26 vertices directly shows that all are good.

**Conclusion.** Any edge joining two vertices that are not good would have to be isomorphic as a marked graph to this record. In this graph those are the only two such vertices. Thus no graph in the class has two failing edges. This proves the assertion about a vertex and two of its neighbors.

## At least eighteen choices of isolated vertex

In the exceptional graph 26 vertices are good. In any other graph the vertices that are not good form an independent set. Suppose there are at least eleven. Fix one of them, x. Its residual contains an independent ten-set J drawn from the others. Let P be the other eight residual vertices, and let b count edges of P. Give each vertex in P a fee equal to its number of neighbors in J. The fees sum to 45−b.

Every triple from P must cost at least sixteen when added to J. Across the 56 triples each fee appears 21 times and each edge six times. Thus

    56 · 16 ≤ 21(45−b) + 6b,          b ≤ 3.

Call a fee light if it is at most five.

**At most three light fees.** Take the cheapest three. The five omitted fees total at least thirty. Even adding all b edges to the selected fees gives at most 45−30 = 15.

**Exactly four light fees.** Take all four triples of light vertices. The other four fees total at least 24. The sum of the four costs is at most

    3(45−b−24) + 2b = 63−b < 64.

**At least five light fees.** Among five such vertices there must be an independent triple. Otherwise their complement would be triangle-free and have at most six edges by Mantel’s theorem, requiring four edges in P. The independent triple costs at most fifteen.

Every case contradicts the choice of x. There are therefore at most ten vertices that are not good, as asserted. This counting step uses only the residual edge count and independence of the failing vertices.

## Constructing a half from one starting vertex

Let C(xy) count the four-cycles through an edge. It equals the number of cross edges. The degree sum on A gives 72 = 8 + C(xy) + 45−e, so C(xy) = 19+e.

Fix any x. For each of its eighteen nonneighbors other than itself, write w for the number of common neighbors with x. These counts sum to 72. Counting the ways to choose two common neighbors, with order, gives

    Σ C(xy) over y adjacent to x = Σ w(w−1)
                                 = 216 + Σ (w−4)².

At least one incident edge has count at least 24. Among those reaching 24 choose one with the **smallest** count. The exceptional edge has count 32. At each endpoint its nine incident counts are 25, 25, 25, 25, 26, 26, 32, 32, 32. Thus the selected edge cannot be exceptional. Test its two endpoints. The number of choices is twice the number of subsets of ten rows of size at least five, or 1,276. In the example, starting at 26 selects edge 26–18 and finds a half with thirteen edges.

**Another rule.** A global maximum of C also works. For every terminal assignment a supplied alternative edge has a strictly larger outside count. The maximum marked outside count in the list is sixteen and the minimum supplied replacement count is seventeen. Hence no globally maximizing edge reaches a terminal assignment if both endpoints fail.

**Removing maximality.** If a 9-regular graph admits an additional edge, inserting it gives maximum degree ten. Use the [degree-ten result](https://github.com/Digital-ZEL/open-math-agents/pull/104) and delete that edge again. This proves existence for all 9-regular triangle-free graphs of order 28. The two endpoint rules and the eighteen-vertex conclusion above assume maximality.

## Replay and scope

Use Python 3.10 or later, a C++17 compiler with GCC-compatible bit operations, and Lean 4.33.1. Run from this directory.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B survey.py
JOBS=4 python3 -B replay.py full
python3 -B certify.py > Checked.lean
lean Checked.lean
```

The default replay checks saved counts and witnesses. The full replay checks all core extensions and repeats both searches. The survey tests the marked edge, independently recounts the exception, runs the global construction and tests all 19,019 prefixes. Set CXX to choose the compiler.

In counts.txt each row gives the core index, profile count, visits by rectangles and supports, and terminal count. In terminal.txt each record gives the core index, the ten paired masks, two endpoints of a better edge, and a fourteen-set in hexadecimal. Labels run through Z, A, B, x, y. Bit zero represents the first position.

**Lean scope.** Regular.lean checks eight arithmetic implications and a verification lemma. The generated file checks all 1,729 packed graphs in 109 groups. For each it verifies a better edge and a fourteen-set spanning at most fourteen edges. These auxiliary witnesses can differ from the marked-edge construction. The graph arguments, encoding, enumeration and classification of the exception remain external to Lean.

**Math Harness.** Use cycle-half with cycle.json for global selection or exception.json for the rooted rule. Use regular-columns with columns.json to inspect a failed capacity test. A cutoff is inconclusive unless a witness was found. The half-ranges workflow preserves the previous thirteen cases under after_incidence.
