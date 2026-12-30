# Thirteen cases at order 28

**Result.** A counterexample to [Erdős 128](https://www.erdosproblems.com/128) on 28 vertices would have at least sixteen edges on every fourteen vertices. After saturation, only the following pairs of maximum degree and residual edge count remain possible.

| Degree | Residual order | Any full vertex | Minimizing vertex |
|---:|---:|---:|---:|
| 8 | 19 | 44–51 | 44–48 |
| 9 | 18 | 38–50 | 38–45 |

A full vertex has maximum degree. Its residual consists of the vertices outside its closed neighborhood. A minimizing vertex is full and leaves the fewest residual edges among all full vertices.

The [degree-ten result](https://github.com/Digital-ZEL/open-math-agents/pull/104) left 17 pairs for a minimizing vertex. We exclude counts 36 and 37 at degree nine and 42 and 43 at degree eight. At the upper endpoints, 48 requires an 8-regular graph and 45 requires a 9-regular graph. The intervals are necessary conditions only.

**Scope.** This is a computer-assisted reduction. The excluded counts through 42 follow from short counting arguments. The step at 43 uses a finite test on eleven vertices. Two further searches check the weight bounds. Lean 4.33.1 checks thirteen numerical implications, with the graph arguments and finite searches external. The verification through order 27 stands. Neither order 28 nor the general conjecture is settled here. There is no prize claim.

**Setup.** Add edges while preserving triangle-freeness until every nonedge has a common neighbor. This cannot decrease any induced edge count. We use the earlier exclusions of all maximum degrees except eight and nine, including their catalogue dependencies. Fix a full vertex x of degree d. Write A for its independent neighborhood and T for the residual.

## Deleting neighbors together

Every thirteen vertices of T span at least sixteen edges, since x can be added for free. The following lower bounds apply to every induced subgraph of T of the given order.

| Order | 13 | 14 | 15 | 16 | 17 | 18 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Previous | 16 | 19 | 22 | 27 | 32 | 36 | 42 |
| Using neighbors | 16 | 19 | 22 | 28 | 32 | 36 | 43 |

The previous line comes from the [independent deletion calculation](https://github.com/Digital-ZEL/open-math-agents/pull/99). Here is the change at sixteen. Suppose there are 27 edges. The maximum degree is four or five, by the degree sum and the fifteen-vertex bound.

If it is four, at least six vertices have degree four. Three of them are independent by R(3,3) = 6. Deleting those three leaves fifteen edges on thirteen vertices.

If it is five, remove a vertex v of degree five. The remaining fifteen vertices have 22 edges and maximum degree at most three. Fourteen have degree three and one has degree two. At least four of the neighbors of v therefore had degree four in the original sixteen-set. Removing any three of these independent vertices gives the same contradiction.

**General rule.** Write B(j) for a known floor at order j. In an n-vertex graph with m edges and maximum degree a, remove a maximum vertex. Every remaining degree is at most c = min(a, m−a−B(n−2)). The a original neighbors have combined original degree at least

    S = 2m − a − (n−1−a)c.

The r largest degrees among them sum to at least ⌈rS/a⌉ when a is positive. They are independent, so m−⌈rS/a⌉ must reach B(n−r). The neighbor-floors workflow tries every possible a, also testing deletion of independent maximum vertices using R(3,2), R(3,3) and R(3,4). It starts each order at the ceiling obtained by averaging one-vertex deletions.

## Every eighteen rows need 38 edges

Fix any eighteen vertices U of T. Call them rows. For each owner y in A, its neighbors in U form an independent column C. Every row belongs to a column, since it needs a common neighbor with x. Each column has size s at most d−1 ≤ 8.

Write m for the edge count in U. If m = 36, the seventeen-vertex bound makes U 4-regular. If m = 37, the maximum degree is five and at least two vertices have this degree. Any two fives must be adjacent, since deleting a nonadjacent pair would leave 27 edges on sixteen vertices. Thus there are exactly two, and all other degrees are four.

Delete the r = min(s,6) largest degrees in C, with sum Q. Exactly Q edges disappear. When s ≤ 6, every twelve remaining rows span at least fifteen edges by adjoining x and y. When s > 6, the twelve remaining rows have s−6 links to y. The earlier independent deletion floors starting with fifteen edges on twelve vertices are 15, 18, 21, 26, 31 and 36 through order seventeen.

| Column size s | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Maximum Q at m = 37 | 1 | 6 | 11 | 16 | 19 | 22 | 23 | 24 |
| Q if a five is present, at least | 5 | 9 | 13 | 17 | 21 | 25 | 25 | 25 |

Thus no column covers a five. At 36 every cap drops by one and even 4r is too large. Both values are impossible.

**Propagation.** This proof works inside any eighteen rows, even if the original column has further neighbors outside U. It immediately proves the new degree-nine lower bound. At degree eight the nineteen rows must have at least ⌈19·38/17⌉ = 43 edges by averaging.

## Why 43 edges are impossible

Suppose T has nineteen vertices and 43 edges. Deleting one row leaves at least 38 edges, so every degree in T is at most five. At least ten rows have degree five since the degree sum is 86. Write w for a row’s number of neighbors in A and W for the sum of the weights. We use the [earlier bound](https://github.com/Digital-ZEL/open-math-agents/pull/99) W ≥ 45 here.

**Exactly ten fives.** All remaining degrees in T are four. For a column of size s from one through seven, delete the entire column. Adding x and its owner to twelve remaining rows gives the same floors as before, with at least 41 edges at order eighteen. The degree-sum caps at the seven sizes are 2, 7, 12, 17, 22, 25 and 28. In particular a column contains at most 7−s fives. Together the columns contain at most 56−W ≤ 11 incidences with fives.

Any six of the ten fives with A must cost at least sixteen. The six span at most nine edges by Mantel’s theorem, so their weights sum to at least seven. Summing over all six-sets forces at least ⌈70/6⌉ = 12 incidences, a contradiction.

**At least eleven fives.** Pick any eleven and call their induced graph H. Deleting a set removes its degree sum less its internal edges. The floors 19 and 16 at orders fourteen and thirteen thus require every five of H to span at least one edge and every six to span at least three.

The other eight rows have combined degree 86−55 = 31. Choose one, z, of degree at least four. Its neighbors in H are independent. They must meet every five-set of H spanning just one edge. Otherwise deleting that set together with z removes at least 25+4−1 = 28 edges, leaving at most fifteen on thirteen vertices. The next check rules out such a neighborhood.

## Two checks on eleven vertices

**Catalogue method.** Since H has no independent five, its degree is at most four. It has minimum degree at least two, since nine nonneighbors contain an independent four by R(3,4) = 9. Generate the 12,994 triangle-free graphs on eleven vertices with these degree restrictions using nauty 2.8.8.

Just two graphs satisfy both subset floors. They have eleven and ten five-sets spanning one edge, respectively. On each graph enumerate all 2,048 subsets. No independent subset meets all those five-sets. The graph6 records and counts are in counts.json.

**Separate check without a catalogue.** Fix four independent vertices, which exist by the same Ramsey bound. Each of the remaining seven vertices has a nonempty neighborhood among the four. Sort these seven masks by relabeling. Each of the first four vertices can appear at most four times. For each pair of masks the number of hits plus one possible edge must reach three. The edge is possible only for disjoint masks.

Insert all possible edges among the seven. If the resulting graph fails either subset floor, deleting edges cannot help. Otherwise try deleting edges in increasing index order. Once a subset reaches its floor, all edges inside it must remain. Check triangle-freeness and the degree cap at each surviving node before testing independent subsets. No edge touching the original four changes.

| Stage | Count |
|---|---:|
| Sorted lists | 116,280 |
| Degree bound on the four | 20,902 |
| Pair test | 7,366 |
| Both floors before deletions | 508 |
| Admissible labeled graphs | 54 |
| Independent sets meeting every required five-set | 0 |

The 54 graphs include repeated isomorphism classes. This proves the remaining lower bound of 44 at degree eight.

## Counting light rows

We now prove W ≥ 49 at degree eight and W ≥ 62 at degree nine. Put p = d−5 and k = 14−d. A light row has weight w < p, with deficit p−w. Write L for these rows, ℓ for their number and D for their total deficit. The earlier [five-row bound](https://github.com/Digital-ZEL/open-math-agents/pull/99) gives D ≤ 12. The earlier convention counted one unit per light row separately.

Suppose W is at most 48 or 61, respectively. Then D is at least nine or eleven. The total excess over p among nonlight rows is at most b = D−9 or D−11. In particular at least 27−d−ℓ−b rows have weight p.

Any k rows must have weights plus internal edges at least sixteen by adjoining A. Any k−1 rows must cost at least eleven or nine respectively, using the thirteen-vertex floor in the whole graph. Indeed with f edges on thirteen vertices we have 15(16−f) ≤ 13d−2f. Thus no five light rows are independent. As before, generate the triangle-free graphs on ℓ vertices with degree at most four and minimum degree at least ℓ−9. Assign all possible light weights subject to these conditions.

**Large light sets at degree nine.** A column of size s sees at most four light rows. For s ≥ 6 the six cheapest weights sum to at least 22, using the six with A except their owner. There is at most one unit of excess. A column of size at least seven therefore sees at most two light rows, and size six sees at most three. If h counts light hits, then 3h ≤ 6+2(8−s) in all cases.

Summing gives at most 26 hits since W ≥ 60. Ten or more light rows need at least 4ℓ−12 ≥ 28 hits. At nine rows the enumeration gives D = 11, so all other weights are four and W = 61. At most three columns have size below six. Each other column sees at most two lights. This supplies at most 24 of the 25 hits needed.

## Testing extensions of the light rows

For each required row of weight p, its neighbors in L form an independent mask. Test it with every k−1 light rows. For a pair of masks test every k−2 light rows, allowing an edge between the two new rows whenever the masks are disjoint. Both costs must reach sixteen. A light row i has room for at most d−wᵢ−deg_L(i) new neighbors.

For every subset of L, compare its total room with the minimum hits per mask times the required count. Then choose a nondecreasing multiset of compatible masks within the individual capacities. Passing these tests does not establish a graph exists. The second program uses ordinary sets, distributes extra deficits over selected vertices, and branches on the multiplicity of each support. Both programs use the same nauty streams. They agree on the counts of weighted assignments by size and on the three exceptions.

| Stage | Degree 8 | Degree 9 |
|---|---:|---:|
| Weighted assignments | 1,264 | 817 |
| Large light sets excluded | 0 | 199 |
| No single mask | 173 | 279 |
| Capacity failure | 885 | 325 |
| Pair search failure | 204 | 13 |
| Exceptions | 2 | 1 |

**Degree eight.** Both records are the complete bipartite graph with three vertices on each side. One side has weight one, the other weight two. All thirteen other rows have weight three. The three ones have at most twelve edges to these rows. Choose a weight-three row z missing all three ones.

Take the ones, z and any pair of the other twelve weight-three rows. Their weights total twelve, so they need at least four edges. Summed over the 66 pairs, the hits on the ones contribute at most 11·12. Edges among the twelve contribute at most 36 and edges at z at most 11·5. This is at most 223, below 264.

## The last weight pattern and the endpoints

**Degree nine.** Number the seven light rows from zero as in counts.json. The weights are 2, 2, 2, 3, 3, 3, 2. All eleven remaining rows have weight four. Testing a single new row gives just the supports {2,3}, {1,4}, {0,5} and {3,4,5,6}. The last cannot occur with any of the four, including itself, by the pair test.

Consequently row 6 has no neighbor of weight four. Its three light neighbors have weight two each. Counting its own two owners as well, at most eight owners can be adjacent to this row or share a neighbor with it. This contradicts maximality. This completes the weight bounds.

**Arbitrary full vertex.** Summing degrees on T gives 2m+W ≤ d(27−d), proving m ≤ 51 or 50. The [pair argument](https://github.com/Digital-ZEL/open-math-agents/pull/99) gives the minimizing upper bounds 48 and 45.

**Degree nine at 45.** If all p full vertices were independent, the earlier deletion bound gives p ≤ 9. Each full pivot has 2m+W ≤ 8·18+p−1. Thus p = 9, m = 45, W = 62 and every nonfull row in its residual has degree eight. The nine owners have degree sum 71, so one has degree below eight. It must be an owner at every full pivot, which would give it nine neighbors.

**Degree eight at 48.** In fact every full vertex at degree eight has a full neighbor, since eight columns of size at most six cannot supply 49 incidences.

## Why both endpoints require regularity

At either upper endpoint we have a full edge. Put t = 28−2d. For every full edge, all t vertices outside its two open neighborhoods are full, since their degree sum is the sum of the two residual counts, at least dt.

Suppose a nonfull vertex exists. It sees exactly one endpoint of every full edge. In the graph H on full vertices, this bipartitions each component with an edge. Every nonfull vertex chooses one entire side in that component, since its choices alternate along paths. Vertices in opposite classes cannot have a common neighbor in H or among the nonfull vertices. Maximality makes each such component complete bipartite.

Write p for the number of full vertices. The two neighborhoods of a full edge contain exactly its component among full vertices. Thus every component with an edge has the same size s = p−t ≥ 2. Isolates are allowed. Each component has at most s²/4 edges, so H has at most ps/4. The f = 28−p = 2d−s nonfull vertices therefore receive at least

    p(d−s/2) = pf/2

edges from H. Their capacity is (d−1)f. Thus p ≤ 2d−2. Equality makes all nonfull vertices independent. At degree eight we have p ≥ 12+2 = 14, forcing equality and fourteen independent vertices. At degree nine equality gives twelve independent vertices, excluded by the [independent-set construction](https://github.com/Digital-ZEL/open-math-agents/pull/104).

**Only s from two to five remain at degree nine.** At s = 4 or 5 the graph H has fourteen or fifteen vertices, respectively. It has at most ⌊ps/4⌋ edges, giving fourteen or eighteen. This contradicts the whole-graph floors of sixteen and nineteen, the latter by averaging one-vertex deletions.

## The two smallest component sizes

It remains to exclude s = 2 or 3 at degree nine. Fix a full edge xy. Let A′ and B′ be the open neighborhoods of y and x, omitting x and y respectively. Each has eight vertices. The ten vertices Z outside both open neighborhoods are full. They induce a union of components of H, so their edge count e satisfies 4e ≤ 10s.

Write E for the total number of edges and D = 126−E. The total degree shortfall from nine is 2D, at least the number 18−s of nonfull vertices. Each full endpoint has residual count exactly 45 by equality in the pair bound. The degree sum on the neighborhood of y is E−45, so the shortfall on A′ is D.

Let C count the edges between A′ and B′. The residual of x consists of A′ and Z. There are 45−e edges between these two sets. Summing degrees on A′ gives

    72−D = 8 + C + 45−e,       C = 19+e−D.

Take all of A′ and the six vertices in B′ with fewest neighbors in A′. Their six crossing degrees must sum to at least sixteen. Each remaining crossing degree is at least three, so C ≥ 22. But e ≤ 7 and D ≥ 8 give C ≤ 18. This contradiction proves regularity at the degree-nine endpoint as well.

**Effect on the search.** Eleven pairs remain possible for a nonregular graph. The two additional pairs are exactly the possible regular cases. In a d-regular triangle-free graph at order 28 the residual edge count at every vertex equals 14d−d². The half-ranges workflow records these two endpoints separately from the nonregular intervals.

## Replay and interpretation

**Replay.** Use Python 3.10 or later, nauty 2.8.8 and Lean 4.33.1 in this directory. Set GENG=geng when needed. The eleven-vertex check in eleven.py and the unit tests do not need nauty.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover -v
python3 -B eleven.py
python3 -B enumerate_rows.py
python3 -B audit_rows.py
python3 -B exceptions.py
lean Incidence.lean
```

The two row programs share the mathematical inequalities and catalogue dependency. The second eleven-vertex program uses only the independent-four argument. The Lean file checks arithmetic consequences of specified inequalities. It does not prove enumeration completeness or the graph reductions.

**Math Harness.** Use neighbor-floors with neighbors.json to inspect the rejected degree cases at sixteen. Use light-extension with extension.json to test a seven-row graph against twelve further rows. A cutoff is inconclusive. A retained multiset leaves untested interactions. The half-ranges workflow preserves the previous 30 and 17 cases separately. Its new intervals leave 13 pairs for the next search, including two possible regular cases. The nonregular intervals are 44–47 and 38–44.
