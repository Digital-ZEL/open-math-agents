# Testing columns against the marked neighbor on eleven-edge cores

A deeper search excluded **19,247 of the 25,350 remaining profiles** with eleven core edges in the [previous calculation](https://github.com/Digital-ZEL/open-math-agents/blob/8816187109d8b00763b15b2cd3a6da04eab495a6/research/erdos128-columns26-20261230/README.md). It removed all open profiles on 488 cores. Each of the 6,103 profiles still open in this group reached the new search limit.

| Core edges | Profiles before | Profiles open | Cores open |
|---:|---:|---:|---:|
| 8 | 130,418 | 130,418 | 186 |
| 9 | 179,536 | 179,536 | 390 |
| 10 | 143,610 | 143,610 | 743 |
| 11 | 25,350 | 6,103 | 704 |
| Total | 478,914 | 459,667 | 2,023 |

The other three groups were untouched. These counts depend on the prior reductions. Neither order 26 nor [Erdős 128](https://www.erdosproblems.com/128) is settled here.

## Eliminate a column before choosing the other six

As before, suppose a maximal triangle-free graph on 26 vertices has at least 14 edges on each 13-set. Choose a degree-eight vertex x minimizing the number of edges outside its closed neighborhood, here 39. Among degree-eight neighbors y of x choose one maximizing the number of edges in the ten vertices Z outside both open neighborhoods. This note treats the case of eleven edges in Z.

Let A = N(y) ∖ {x}, B = N(x) ∖ {y} and T be the graph on A ∪ Z. A profile specifies Z and the loads into A. For each assignment of the seven supports from A to Z, the graph T is fixed. A candidate column C for a member b of B gives its neighbors in T.

For each ten-set U of T, use U together with x, y and b. The edge count is

    edges in U + 2 + |U ∩ A| + |U ∩ C|.

The two edges at x are xy and xb. There is no edge yb. Thus if this count ever falls below 14, C is impossible independently of all the other columns.

Equivalently, write D = T ∖ U for the seven deleted vertices and L(D) for the number of edges of T meeting D, counted once. Since T has 39 edges and A has size seven, require

    L(D) + |D ∩ A| + |D ∩ C| ≤ 34 + |C|.

In checking this inequality a vertex in both A and C contributes both bonuses. One may bound the left side from above by the sum of the seven largest degrees after adding the two bonuses. For an exact evaluation subtract the internal edges of D from its own sum of augmented degrees.

Apply this test to each candidate list passing the previous preliminary checks. Recheck coverage after deletion. In particular each vertex of Z must still occur in some column, by maximality for its nonedge with x. The [incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/82) requires at least 44 incidences from B into T, so a list with no size-seven column is impossible. For assignments passing these checks use the previous simultaneous seven-column conditions.

## Example

Take Z numbered 0 through 9 with edges (0,1), (0,2), (0,3), (3,4), (1,5), (4,5), (4,6), (2,7), (6,7), (0,8), (4,9). The neighbors in Z of vertices 10 through 16 of A, in order, are

    {0,5,6,9}, {1,2,3,6}, {1,3,7,8}, {1,3,7,9},
    {2,4,8}, {2,5,6,8,9}, {5,7,8,9}.

Some column must contain vertex 2. Of the 127 independent sets in T of size at most seven containing 2, thirteen dominate T. All thirteen pass the previous maximizing condition for full columns. Only C = {2,4,10,12,13,16} survives the earlier requirement that every eleven-set J in T satisfy

    edges in J + 1 + |C ∩ J| ≥ 14.

Now take U = {0,1,3,5,6,7,8,9,11,14}. It spans nine edges, contains two members of A and misses C entirely. Hence U together with x, y and b spans 9+2+2+0 = 13 edges. This rules out the only eligible column covering 2 and eliminates this assignment. A profile requires a separate check of all alternative assignments.

## Computation and scope

We increased the limit from 4,500 to 18,000 internal prefix visits per profile. Unfinished searches remain open. Among 25,318 assignments passing preliminary coverage during this run, the marked-neighbor test removed 111,119 of 351,515 candidate occurrences, counted separately for each assignment. After removal, 16,480 assignments failed coverage and a further 5,055 had no full column. The remaining 3,783 failed the simultaneous conditions. These are counts of assignments, not additional profile exclusions.

A second enumeration revisited every newly excluded profile without the visit limit or interval pruning and reproduced the preliminary assignments and candidate lists. For each list, direct counts over ten-sets agreed with the seven-deletion test on every column. A separate search also attempted all seven-column choices with repetition, pruning by remaining degree and total size. None passed. The computations share earlier inputs and assumptions. There is no end-to-end formal verification.
