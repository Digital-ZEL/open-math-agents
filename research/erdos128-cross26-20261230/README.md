# Forced cross edges in Erdős 128 at order 26

This calculation rules out **826,943 more profiles** in the [previous list](https://github.com/Digital-ZEL/open-math-agents/blob/e62b70b05f6d46f6ff17e84b9375587ec5356634/research/erdos128-both26-20261230/README.md). **519,041 profiles on 2,557 cores remain open in this search.** This is a partial computer-assisted reduction. Order 26 and [the full problem](https://www.erdosproblems.com/128) remain unsettled here.

| Core edges | Profiles in | Excluded | Coverage witness | Cutoff | Profiles open | Cores in | Cores open |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 264,986 | 134,171 | 433 | 130,382 | 130,815 | 186 | 186 |
| 9 | 411,017 | 229,310 | 2,391 | 179,316 | 181,707 | 392 | 390 |
| 10 | 420,554 | 275,854 | 1,392 | 143,308 | 144,700 | 744 | 744 |
| 11 | 249,427 | 187,608 | 630 | 61,189 | 61,819 | 1,247 | 1,237 |
| Total | 1,345,984 | 826,943 | 4,846 | 514,195 | 519,041 | 2,569 | 2,557 |

A coverage witness is an assignment passing the necessary tests described below. It need not extend to a graph. The open count includes every cutoff. The split between witnesses and cutoffs can depend on the order in which assignments are tried.

## Why the cross edges are forced

Assume the earlier reduction for a maximal triangle-free graph of order 26 with at least 14 edges on every 13 vertices. The maximum degree is eight. Take a degree-eight vertex x with minimum residual edge count 39. Among its degree-eight neighbors choose y maximizing the number e of edges on the ten vertices Z outside both open neighborhoods. Let A = N(y) ∖ {x}, B = N(x) ∖ {y} and T be the graph induced on A ∪ Z.

The two independent sides A and B each have seven vertices. A support is the neighborhood in Z of one of these vertices. A profile fixes the core and the ten numbers of supports on A that contain each core vertex.

For a member of A and a member of B, a shared support vertex forbids the cross edge. In the absence of a cross edge, maximality requires a common neighbor, which can only lie in Z. Thus the two vertices are adjacent exactly when their supports are disjoint.

For b in B write C = N(b) ∩ T. Its core part W is independent. The rest of C consists precisely of those members of A whose supports avoid W. This determines C from W once the supports on A are fixed.

## Necessary tests

The argument uses the [earlier coverage reduction](https://github.com/Digital-ZEL/open-math-agents/pull/90). Each C must dominate T because a nonneighbor of b in T can share a neighbor with b only in T. Its size is at most seven, and |W| ≥ 12−e by taking Z, x, y and b. If |C| = 7, the choice of y requires

    sum of degrees in T over C ≥ 39−e.

Indeed the core relative to x and b is T with the independent set C removed. The [prior incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/82) gives at least 51 incidences from the neighbors of x into T. Seven come from y. The seven columns from B must total at least 44, so at least two have size seven.

For each eleven-set J in T, the set consisting of J, x and b requires

    edges in J + 1 + |C ∩ J| ≥ 14.

First check the earlier 13-set tests on A. For each assignment require a possible size-seven column before the full eleven-set check. Remove columns failing that check before testing coverage. This relaxation does not recheck the presence of a size-seven column after removal. Every core vertex must occur in some column by maximality for its nonedge with x. Every nonedge of T without a common neighbor in T must occur together in a column, except for pairs in A already covered by y.

Whenever just one distinct column can meet a requirement, charge it once. If r distinct columns are compulsory, require r ≤ 7, enough remaining degree at each vertex of T, and total compulsory size plus 7(7−r) at least 44. Repeated columns are allowed. These tests may leave requirements that cannot be met simultaneously.

## A small example

On vertices 0 through 9 take core edges (0,1), (1,2), (0,3), (2,3), (0,4), (0,5), (2,6), (2,7) and loads (1,2,3,3,3,4,4,4,2,5). List multisets of seven independent supports of sizes four through seven realizing the loads. With the core labels fixed and the seven columns interchangeable, there are 799. Just two pass the earlier intersection tests. Number the members of A from 10 through 16.

| Vertex | First assignment | Second assignment |
|---:|---|---|
| 10 | {3,5,6,7,9} | {3,5,6,7} |
| 11 | {2,4,5,9} | {2,4,5,9} |
| 12 | {2,4,5,8,9} | {2,4,5,8,9} |
| 13 | {2,4,5,8,9} | {2,4,5,8,9} |
| 14 | {1,3,6,7} | {1,3,6,7} |
| 15 | {1,3,6,7} | {1,3,6,7,9} |
| 16 | {0,6,7,9} | {0,6,7,9} |

For each assignment, enumerate independent seven-sets C in T with at least four core members. Keep those dominating T with degree sum at least 31. Only two candidates remain in each case. Each row below gives an eleven-set J for which J together with x and b spans only 12 edges.

| Assignment | C | J |
|---|---|---|
| Both | {1,3,6,7,11,12,13} | {0,1,2,4,5,8,9,10,14,15,16} |
| First | {2,4,5,8,9,14,15} | {0,1,3,6,7,8,10,11,12,13,16} |
| Second | {2,4,5,8,14,15,16} | {0,1,3,6,7,8,9,10,11,12,13} |

Neither assignment admits even one full column. Thus the profile fails.

## Verification and limits

The first search used the previous single-support and interval tests, then assigned rows of the seven supports up to permutations of identical prefixes. It enumerated candidates by their intersections with Z and checked eleven-sets by deleting six vertices from T. The search stopped at a coverage witness or a limit of 1,500 internal prefix visits per profile. It excluded a profile only after all assignments failed.

The second calculation revisited every excluded profile without the interval pruning or the visit limit. It split groups of identical prefixes, enumerated maximal independent sets as maximal cliques in the complement of T, and checked the coverage and compulsory conditions. The two calculations share the earlier inputs, reductions and mathematical assumptions. The small example was also enumerated directly without the single-support filter. There is no end-to-end formal verification.

The next tasks are to finish searches that reached the limit and to enforce simultaneous column choices on assignments that passed coverage. Failure of one assignment cannot exclude the whole profile.
