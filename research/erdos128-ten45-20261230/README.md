# At least 102 edges at order 26

Under the [earlier reductions for Erdős 128](https://github.com/Digital-ZEL/open-math-agents/pull/110), a maximal triangle-free graph on 26 vertices with at least 14 edges on every 13 vertices must have **102 or 103 edges**. With 102 edges, the four degree-seven vertices induce an empty graph, one edge, or a three-edge star. The proof of this improvement uses only counting once the earlier reductions are granted.

## Setup

Write the number of edges as 104−d. A full vertex has degree eight, the maximum. Let F be the full vertices, L the remaining vertices, and b the number of edges on L. We use the following consequences of the [preceding note](https://github.com/Digital-ZEL/open-math-agents/blob/10db1aa3ea47b9049881f4d8a0004429e1c03dbc/research/erdos128-ten26-20261230/README.md).

* We have 1 ≤ d ≤ 5. For d ≥ 2 there are 2d vertices in L, each of degree seven. Each full vertex u has h(u) ≥ d−1 neighbors in L.
* For d = 3 or 4 we have b ≤ 1.
* For d = 5 the graph on L consists of a three-edge matching and four isolated vertices. Each full vertex has four neighbors in L and four in F. Twelve full vertices meet exactly two matching endpoints, and the other four meet three.

Every nonadjacent pair has a common neighbor by maximality. All open neighborhoods are independent.

## Excluding 99 edges

Suppose d = 5. Let I be the four isolated vertices of the graph on L. For distinct v,w in I their neighborhoods are seven-subsets of F with intersection size a ≥ 1. Any common neighbor has four neighbors in F, all outside the union of those two neighborhoods by triangle-freeness. That leaves only 16−(14−a) = 2+a places, so a ≥ 2.

Twelve full vertices meet exactly two members of I, and the other four meet one. Thus the six pairwise intersection sizes sum to twelve. **Every pair has exactly two common neighbors.**

Among the twelve vertices meeting two members of I, an edge can join only vertices meeting complementary pairs of I. Each vertex therefore has at most two neighbors among these twelve. Its remaining full neighbors require at least 12·2 = 24 edges to the other four full vertices. They can supply only 4·4 = 16.

## Excluding 100 and 101 edges

For d = 4 or 3 put s(u) = h(u)−(d−1) on F. Counting edges from L to F gives

    Σ s(u) = 14d−2b−(26−2d)(d−1) = 2−2b.

**100 edges.** Take v isolated in the graph on L. All seven neighbors are full. Choose six with smallest s. Their surplus sum is at most one for b = 0, since the largest of seven nonnegative integer surpluses absorbs at least one unit if any are positive. For b = 1 all surpluses vanish. These six vertices together with the other seven vertices of L span at most b+6·2+(1−b) = 13 edges.

**101 edges.** Choose v isolated in the graph on L so that b plus the surplus sum over its neighbors is at most one. For b = 1 this is automatic. For b = 0 all six choices are isolated and the sum of their neighborhood surplus sums is

    Σ over F of (2+s(u))s(u) ≤ 8,

since the nonnegative integer surpluses sum to two. Thus at least one of the six sums is at most one.

The twelve vertices in S = (L minus v) ∪ N(v) span a = b+7+Σ over N(v) of s(u) ≤ 8 edges. Their degree sum is 5·7+7·8 = 91. Seven edges go to v, so exactly 84−2a edges go to the other thirteen vertices outside S. Each of those must contribute at least 14−a edges to S. This requires 84−2a ≥ 13(14−a), impossible for a ≤ 8.

## Three possibilities at 102 edges

Suppose two vertices u,v of L are adjacent. Their open neighborhoods are disjoint and their union D has size fourteen, including u,v. Write w,z for the other two vertices of L and k for how many of w,z lie outside D.

There are **twelve** vertices outside D, of which 12−k are full. Each needs a neighbor in L, necessarily w or z. Each of w,z inside D spends at least one edge in D. Each outside D needs two distinct neighbors in D, one in each of N(u), N(v), by maximality.

Consequently the available incidences from w,z to full vertices outside D are at most

    14−(2−k)−2k = 12−k.

Equality is forced. In particular w,z are nonadjacent, since an edge between them would use capacity beyond the required incidences to u or v for those inside D, or waste an incidence on a deficient vertex outside D. More explicitly, if just one lies inside D, that vertex already needs its one neighbor in D and all six remaining neighbors must be full and outside D. The cases with both inside or both outside follow the same count.

The two vertices must share a neighbor. It cannot be a full vertex outside D, since each such vertex has exactly one incidence from w,z. If one lies inside D, its only neighbor within D is u or v. Hence both must lie inside D and meet the same endpoint. This gives a three-edge star on L. If both are outside D, the only edge on L is uv. In that case any common neighbor of w,z is full and adjacent to u or v, hence meets three members of L. This leaves the edgeless case when there was no uv to start with.

## A coverage test

As in [the previous search](https://github.com/Digital-ZEL/open-math-agents/pull/110), let x be a full vertex minimizing the edge count outside its closed neighborhood. The residual graph T has 17 vertices and 39 edges. Choose a full neighbor y maximizing the edge count in Z = T minus N(y). Let A = N(y) minus x, and B = N(x) minus y. Each has size seven. A column for b in B is N(b) intersected with T.

The edges consist of 39 inside T, eight at x, seven from y into T and the seven column sizes. Thus these sizes sum to at least **48**. Each is at most seven. The only options are seven sevens, or six sevens and one six.

Each vertex in Z must occur in a column, by maximality applied to its nonedge with x. Each nonadjacent pair in T meeting Z without a common neighbor in T must occur together in a column. Use the candidate lists after the marked pair test. Drop every requirement covered by any size-seven candidate, even if those candidates cannot coexist. The union of the remaining requirements must be empty or be contained in a single size-six candidate. This is necessary because the same exceptional column must handle every uncovered requirement. Repeated columns are allowed.

## Ten-edge search

We resumed all 57,463 ten-edge profiles from the preceding note. A profile fixes the labeled core and the loads into A. We enumerated the seven independent supports of A up to permutation, allowing repetition. We used the earlier prefix, forced cross-edge and coverage tests with a limit of 15,000 internal prefix visits per profile. **31,469 profiles were exhausted and excluded.** All 25,994 cutoffs stay open.

A second traversal without a visit limit on the exhausted profiles used equal-prefix groups and complement cliques. It reproduced all 4,158 assignments reaching the marked pair test on those profiles, including their preliminary candidate lists. For each candidate C and each ten-set U in T, require

    edges in U + 2 + |U ∩ A| + |U ∩ C| ≥ 14.

This counts the edges on U together with x,y and the vertex giving C. After this test, the new coverage argument gives the following counts on the exhausted profiles only.

| First obstruction | Assignments |
|---|---:|
| No size-seven column | 1,772 |
| More than six vertices in the unmet requirements | 2,373 |
| No size-six column contains the required union | 12 |
| Remaining assignment | 1 |

In the last assignment the four remaining candidates have (column size, number of core vertices) equal to (7,4), (7,4), (6,4) and (6,2). Even with repetitions the seven columns supply at most 28 incidences into Z. The residual graph at y would have at most 10+28 = 38 edges, below the required 39.

Direct checks over the ten-sets agreed with the column filtering. We also tested coverage by trying each possible exceptional column and checking each requirement separately. A separate multiset search using the weaker total of 45 found no completion. The computations share earlier inputs and reductions and have no end-to-end formal verification.

| Core edges | Open profiles | Open cores |
|---:|---:|---:|
| 8 | 130,418 | 186 |
| 9 | 179,536 | 390 |
| 10 | 25,994 | 616 |
| Total | 335,948 | 1,192 |

This is partial progress. Order 26 and [the general conjecture](https://www.erdosproblems.com/128) remain open here.
