# Four fives in the 38-edge residual at order 28

In the degree-nine case of [Erdős 128](https://www.erdosproblems.com/128) at order 28, a residual with 38 edges must have **four vertices of degree five and fourteen of degree four**. The four fives span two, three or four edges. At least five of the nine columns have size eight and meet a five.

This computer-assisted reduction uses the [incidence bounds](https://github.com/Digital-ZEL/open-math-agents/pull/105). It restricts the structure within the 38-edge case. For context, the separate [paired enumeration](https://github.com/Digital-ZEL/open-math-agents/pull/99) already covers orders 26 and 27 by a computer-assisted argument. The cutoff counts in [the alternative order-26 search](https://github.com/Digital-ZEL/open-math-agents/pull/115) describe that search alone. All twelve minimizing pairs listed after the [regular case](https://github.com/Digital-ZEL/open-math-agents/pull/113) remain on the list.

## Setup

Suppose a maximal triangle-free graph on 28 vertices has maximum degree nine and every fourteen vertices span at least sixteen edges. Fix a degree-nine vertex x. Let A be its independent neighborhood and T the graph on the other eighteen vertices outside its closed neighborhood. Assume T has 38 edges. Degrees below refer to T unless specified.

Each member of A owns a column, its independent set of neighbors in T. A row is a vertex i of T, of weight w(i) equal to its number of owners. Each weight is positive by maximality and at most nine minus the row degree. The total W of the weights is at least 62 by the incidence bound and at most 72 since each column has size at most eight. Any five rows must have weight sum plus internal edges at least sixteen, by adjoining A.

The earlier floors for 13 through 17 rows are 16, 19, 22, 28 and 32 edges. In particular the maximum degree is at most six. Delete the highest-degree min(s,6) members of a column of size s. Their degree sum is the number of edges removed. For s at most six, any twelve remaining rows span at least fifteen edges by adjoining x and the owner. Use the earlier floors 15, 18, 21, 26, 31 and 36 for twelve through seventeen such rows. For s above six the remaining twelve rows have s−6 links to the owner. Thus we have the following caps.

| Column size | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Degree sum removed at most | 2 | 7 | 12 | 17 | 20 | 23 | 24 | 25 |

A degree-six row would leave 32 edges on seventeen rows of maximum degree four by the sixteen-row floor. Its eleven nonneighbors thus have degree at most four. Its six independent neighbors have degree sum at least 76−6−44 = 26 and their five largest degrees sum to at most 38−16 = 22. Hence even the smallest has degree at least four, equality holds in the total of 26, and the eleven nonneighbors all have degree four. No column can contain the six, by the table.

## The degree-five subgraph

Let H consist of the p degree-five vertices. We have p ≥ 4 by the degree sum. Four independent fives would leave only 18 edges on fourteen rows, so p ≤ 8 by R(3,4) = 9. Each degree inside H is at most three because neighborhoods are independent. Every four vertices in H span at least one edge and every five span at least three by deletion. The total shortfall from degree four among rows of degree below four is p−4. Thus at least n = 22−2p rows have degree four.

For each degree-four row record its neighborhood M in H. Use these three tests.

1. Every independent triple of H must meet the neighborhoods of all but at most two degree-four rows. Otherwise two of the exceptions are nonadjacent, and deleting them with the triple removes 23 edges. For each such triple J we therefore require the sum of 5−deg_H(i) over J to be at least n−2.
2. A possible mask M is independent. For each four-set U of H require edges(U)+|M ∩ U| ≥ 2. Deleting U and this degree-four row would otherwise remove more than 22 edges.
3. Reject if no mask remains. For every nonempty subset J of H require

       n · min over remaining masks M of |J ∩ M| ≤ Σ over J of (5−deg_H(i)).

   This compares required hits with all available incidences to vertices outside H.

Here is a finite enumeration recipe. Start with one labeled vertex. Append each successive vertex with every independent neighborhood among the previous vertices, including the empty set. Reject degrees above three and test the four- and five-set edge floors on new subsets. The earlier subsets cannot change. Keep all labels. The three tests above are applied only at the final order p.

| p | Labeled graphs before tests | After tests |
|---:|---:|---:|
| 5 | 307 | 297 |
| 6 | 2,257 | 1,320 |
| 7 | 7,290 | 0 |
| 8 | 2,520 | 0 |

## Excluding six fives

The lower-degree exceptions are one two or two threes. In a column of size s meeting h fives we have 2(h−1) ≤ 8−s. To reproduce this inequality, fill the other positions with the smallest available degrees, then apply the column cap and the independent deletion caps of 19 for four and 22 for five. The upper bounds on h at sizes one through eight are respectively (1,1,2,3,2,1,0,1) with one two, and (0,0,1,2,2,1,1,1) with two threes, allowing zero for an impossible column.

Summing gives at most 9+(72−W)/2 ≤ 14 hits. In fact **at most 13** are possible. To attain fourteen, all nine inequalities would be tight and there would be exactly ten missing positions. The table permits equality only at (s,h) = (8,1) or (4,3). Those sizes give a multiple of four missing positions, never ten.

For each of the 1,320 remaining labeled graphs the following check contradicts this. Let e count edges of H. If the weight sum on H is at most thirteen, omitting any vertex i must leave cost at least sixteen on the other five. Thus w(i) ≤ 13+e−16−deg_H(i), also bounded by four. More precisely, for the actual total q ≤ 13 the sum of the six bounds min(4,q+e−16−deg_H(i)) must reach q. Testing q from 6 to 13 gives no solution.

## Excluding five fives

There is exactly one degree-three row. The same column table allows at most one five per column except at size four, where two are possible. At most two columns can have size four because W ≥ 62. Thus the five weights sum to at most eleven. Among the 297 graphs above none has more than five edges. The five-row condition forces exactly five edges and weight sum eleven. The graph H is a five-cycle or a four-cycle with a pendant vertex.

Two size-four columns must each hit two fives. The seven other columns must each hit one. They have only two missing positions available between them, and neither size six nor seven can hit a five by the table with only one three. Therefore all seven have size eight and W = 64.

For each remaining row let I be its independent neighborhood in H and r its weight. Put t = r+|I|−5. Replacing a vertex i of H by this row in the tight five-row condition gives

    w(i)+deg_H(i)+1[i in I] ≤ 5+t.

The left sides before the indicator sum to 21 over five vertices, so t ≥ 0. The thirteen remaining rows have total weight 53 and give 25−10 = 15 hits to H. Thus their t values sum to three.

The following small search checks the last possibilities.

* For each of the two graphs assign weights from one through four totaling eleven. Discard any assignment with w(i)+deg_H(i)>5, since some remaining row has t = 0. This leaves 84 assignments in total.
* Form all types (I,r) satisfying the displayed replacement test, with I independent and 1 ≤ r ≤ 6. At most one row can have weight six because only one has degree three.
* For every pair of types (I,r),(J,s), including repeated choices, and every triple U of H, require

      edges(U) + weight(U) + r + s + |I ∩ U| + |J ∩ U| + 1[I ∩ J empty] ≥ 16.

  The final term allows an edge whenever the two masks are disjoint, an upper bound on the true contribution.
* Select thirteen mutually compatible types with repetition, total t equal to three and exactly 5−deg_H(i) hits on each i. There are no such multisets.

One traversal selected types in nondecreasing order of t and then mask and weight, checking each against the previous rows. A second used a different labeling, precomputed compatibility and branched on the multiplicity of each type. Both found zero completions.

## What remains

Exactly four fives remain, and the degree sum forces all fourteen other degrees to equal four. Each column through a five has size four or eight and meets only one five by the table. Write e for the edges among the four and q for their weight sum, at most nine.

Adjoin each degree-four row in turn to those four rows and sum the five-row condition. The fourteen additional weights total W−q and their hits on H total 20−2e. Hence

    14(16−q−e) ≤ W−q+20−2e ≤ 92−q−2e.

Thus 132 ≤ 13q+12e. Triangle-freeness gives e ≤ 4. At two, three and four edges the respective lower bounds on q are nine, eight and seven. At most two size-four columns are possible, so at least five size-eight columns meet a five. Each such independent column has degree sum 33 and leaves exactly five edges on the other ten rows.

These are necessary conditions. The computations and earlier dependencies have no end-to-end formal verification. Order 28 and the general problem remain open here.
