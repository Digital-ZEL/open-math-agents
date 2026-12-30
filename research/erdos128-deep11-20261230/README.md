# A subset bound for eleven-edge cores in Erdős 128

A deeper search excluded **5,183 of the 6,103 open profiles** on eleven-edge cores in the [previous calculation](https://github.com/Digital-ZEL/open-math-agents/blob/58a714a1436975993cda0c40c8f1e947977dbe35/research/erdos128-eleven26-20261230/README.md). All open profiles on 480 cores were eliminated. Each of the 920 remaining profiles in this group reached the new search limit.

The counts are conditional on the earlier reductions and input list. This is partial progress. Neither order 26 nor [the general problem](https://www.erdosproblems.com/128) is settled here.

| Core edges | Profiles before | Profiles open | Cores open |
|---:|---:|---:|---:|
| 8 | 130,418 | 130,418 | 186 |
| 9 | 179,536 | 179,536 | 390 |
| 10 | 143,610 | 143,610 | 743 |
| 11 | 6,103 | 920 | 224 |
| Total | 459,667 | 454,484 | 1,543 |

Only the eleven-edge group was revisited.

## A necessary inequality

As in the previous calculation, suppose a maximal triangle-free graph on 26 vertices has at least 14 edges on every 13 vertices. Its maximum degree is eight. Call a degree-eight vertex full. For a full vertex v let m(v) count the edges outside its closed neighborhood. Choose x minimizing m, with m(x) = 39, and a full neighbor y maximizing the edge count in the ten vertices Z outside both open neighborhoods. Here Z spans eleven edges.

Let A = N(y) ∖ {x}, B = N(x) ∖ {y}, and let T be the induced graph on A ∪ Z. Both A and B are independent of size seven. A profile fixes Z and the numbers of neighbors in A at the ten core vertices. An assignment of the seven supports on A fixes T. For each b in B let its column be the set of its neighbors in T.

For a fixed assignment let P be the list of possible columns after the earlier tests, including the test against the marked neighbor y. A genuine completion must choose seven columns from P with repetition. If P is empty there is no choice. Otherwise for any subset J of Z define

    R(J) = sum of 8 − deg_T(i) over i in J,
    h(J) = max |C ∩ J| over C in P.

Then a necessary condition is

    R(J) − 2 ≤ 7 h(J).

Indeed the sum of the degrees in the whole graph over Z equals m(x)+m(y). Core edges contribute twice and edges to A or B contribute once. Since m(y) ≥ 39, the total deficit from degree eight over the ten vertices is at most 80−39−39 = 2. Thus J requires at least R(J)−2 incidences with B. Each of the seven columns supplies at most h(J). The proof does not require the columns to be distinct.

## A three-vertex obstruction

Number Z from 0 through 9. Its edges are (0,1), (0,2), (1,3), (2,3), (2,4), (0,5), (4,5), (1,6), (4,6), (0,7), (0,8). The supports of vertices 10 through 16 of A, in order, are

    {0,3,4,9}, {1,4,7,8,9}, {2,5,6,9}, {2,5,7}, {3,5,6,8}, {3,6,7,8,9}, {7,8,9}.

To reproduce the column list, enumerate independent dominating sets C in T with at most seven members and at least one member of Z. For a seven-set require the sum of its degrees in T to be at least 28, by maximality of the chosen core edge count. Keep C only when both tests hold.

- For each eleven-set S in T require at least 14 from the edges in S plus 1 plus |S ∩ C|.
- For each ten-set U in T require at least 14 from the edges in U plus 2 plus |U ∩ A| plus |U ∩ C|.

These correspond to adjoining x and b, and to adjoining x, y and b respectively. Ten columns remain. For J = {1,3,6}, eight intersect J only at 1, one only at 3 and one only at 6. Thus h(J) = 1. The three capacities are 4, 3 and 3. Even after allowing both deficit units, at least eight incidences are needed, while at most seven are possible. This rules out the assignment. Rejecting its entire profile requires checking every alternative.

## Search and verification

We increased the limit from 18,000 to 90,000 internal prefix visits per profile. Across this run 32,439 assignments passed the preliminary coverage checks. After the marked-neighbor test, 24,570 failed coverage and another 4,573 had no full column. Every remaining assignment failed the subset inequality. The following counts give the smallest size of a violating subset found by searching in increasing order.

| Subset size | Assignments |
|---:|---:|
| 3 | 549 |
| 4 | 2,621 |
| 5 | 1 |
| 6 | 125 |
| Total | 3,296 |

The six-vertex limit is an observation about these assignments. The inequality itself holds for all subsets in any completion under the stated assumptions.

A separate enumeration without the visit limit or interval pruning reproduced the preliminary assignments and column lists for every newly excluded profile. Direct counts on ten-sets agreed with the marked-neighbor test. We checked the subset certificates against the directly filtered lists and separately searched seven-column choices with repetition and degree pruning. No assignment tested passed all the required conditions. The two calculations share prior inputs and mathematical assumptions. There is no end-to-end formal verification. All cutoffs remain open.
