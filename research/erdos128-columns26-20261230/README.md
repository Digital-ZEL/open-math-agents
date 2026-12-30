# Choosing seven columns together for Erdős 128 at order 26

The deeper search excludes **40,127 additional profiles and 46 entire cores** from the [previous list](https://github.com/Digital-ZEL/open-math-agents/blob/a7519728ba1e8f53979e9fded6287a357f527dd0/research/erdos128-cross26-20261230/README.md). This leaves **478,914 open profiles on 2,511 cores**. All counts are conditional on the previous reductions. Order 26 and [the full problem](https://www.erdosproblems.com/128) remain open in this work.

| Core edges | Profiles before | Excluded | Profiles open | Cores before | Cores open |
|---:|---:|---:|---:|---:|---:|
| 8 | 130,815 | 397 | 130,418 | 186 | 186 |
| 9 | 181,707 | 2,171 | 179,536 | 390 | 390 |
| 10 | 144,700 | 1,090 | 143,610 | 744 | 743 |
| 11 | 61,819 | 36,469 | 25,350 | 1,237 | 1,192 |
| Total | 519,041 | 40,127 | 478,914 | 2,557 | 2,511 |

## Scope of the search

We revisited the 4,846 profiles with an earlier coverage witness and the 61,189 earlier cutoffs with eleven core edges. The latter group was selected because it was the smallest outstanding group by core edge count. We increased the search limit from 1,500 to 4,500 internal prefix visits per profile and continued past individual witnesses.

All 4,846 original assignments fail the combined conditions below. Of their profiles, 4,077 were exhausted and 769 remain open. Among the 61,189 cutoffs, 36,050 were exhausted and 25,139 reached the new limit. Every other earlier cutoff remains open. Failure of an assignment alone cannot exclude its profile.

## Conditions on a common choice of columns

Use the previous setup for a hypothetical maximal triangle-free graph of order 26 in which each 13-set spans at least 14 edges. The maximum degree is eight. Choose a full vertex x minimizing the number of edges outside its closed neighborhood, here 39. Select a full neighbor y maximizing the number e of edges in the ten vertices Z outside the two open neighborhoods. Put A = N(y) ∖ {x}, B = N(x) ∖ {y} and T = G[A ∪ Z].

Once the seven supports of A in Z have been assigned, T is fixed. A column C for b in B is its neighborhood in T. It is independent and dominating in T. The previous note gives the candidate list and coverage conditions. The column of y is A.

Choose seven candidate columns with repetition. The same choice must satisfy all the following tests.

1. Each vertex i of T occurs in at most 8−deg_T(i) columns including the marked column A. The [incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/82) requires the seven unmarked columns to have total size at least 44.
2. Every core vertex occurs in an unmarked column. Every nonedge in T with no common neighbor in T must be covered by a column containing both endpoints, allowing A to cover its internal pairs.
3. The edges outside the closed neighborhood of y number e plus the sum of |C ∩ Z| over the seven unmarked columns. This number must reach 39 by the choice of x.
4. For any two distinct neighbors of x with columns C and D, and every ten-set U in T, require

       edges in U + 2 + |C ∩ U| + |D ∩ U| ≥ 14.

   Indeed, add x and these two neighbors to U. The neighbors are nonadjacent by triangle-freeness. The two edges at x and the indicated incidences account for every added edge. This includes pairs involving y and pairs of distinct neighbors with identical columns.

In particular, any candidate violating the fourth condition with A can be removed before choosing the other columns.

## Example of a compulsory column that fails with A

On vertices 0 through 9 take core edges (0,1), (1,2), (0,3), (2,3), (2,4), (0,5), (4,5), (0,6), (1,7). The supports of vertices 10 through 16 of A, in order, are

    {0,2,7,9}, {0,4,7,8,9}, {1,3,4,6}, {1,3,4,6},
    {1,5,8,9}, {2,5,7}, {3,5,6,7,8,9}.

Enumerating independent dominating sets of T of size at most seven with at least three core vertices, applying the earlier maximizing condition for size seven and the eleven-set test, gives six candidates.

    {2,5,6,7,8,9}       {2,5,7,8,9,12,13}
    {1,3,4,6,8,9,15}    {1,3,4,6,8,10,15}
    {0,8,9,12,13,15}    {3,4,6,10,14,15}

Only C = {0,8,9,12,13,15} contains 0. Thus some b in B must have column C to give x and 0 a common neighbor. But U = {1,2,3,4,5,6,7,8,9,10} spans eight edges. It meets A once and C twice. Adding x, y and b gives only 8+2+1+2 = 13 edges, a contradiction for this assignment.

## Verification

The deeper search encountered 25,360 assignments passing preliminary coverage, including all the old witnesses. The first failing checks were degree or total-size bounds on small row sets for 25,179 assignments, exhaustive capacity checks for 70, simultaneous coverage for 21, the opposite residual bound for 68, and the two-column test for 22.

A second calculation searched every newly excluded profile without the visit limit or the interval pruning. It generated candidate neighborhoods as maximal cliques in the complement of T and reproduced the full list of preliminary assignments and candidate columns for these profiles. A separate search checked all 25,360 candidate lists by selecting seven columns directly, allowing repeated choices and pruning by remaining degree and total size. None passed. The checks share prior inputs and mathematical assumptions. There is no end-to-end formal verification.
