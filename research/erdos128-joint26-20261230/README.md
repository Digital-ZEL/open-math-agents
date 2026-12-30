# Seven simultaneous supports for Erdős 128 at order 26

The seven supports on one side of a marked edge must realize the same ten loads together. Enforcing this requirement removes **118,038 more profiles** from the [previous count](https://github.com/Digital-ZEL/open-math-agents/blob/2c294ebaad22617a6ce5a2058c604aa3e886ff13/research/erdos128-deficit26-20261230/README.md). Two more cores lose all their profiles.

| Core edges | Profiles before | Profiles left | Cores before | Cores left |
|---:|---:|---:|---:|---:|
| 8 | 355,718 | 343,248 | 186 | 186 |
| 9 | 514,303 | 483,549 | 393 | 393 |
| 10 | 508,974 | 462,136 | 746 | 746 |
| 11 | 291,963 | 263,987 | 1,249 | 1,247 |
| Total | 1,670,958 | 1,552,920 | 2,574 | 2,572 |

These counts concern a necessary condition for a hypothetical counterexample. Order 26 and [Erdős 128](https://www.erdosproblems.com/128) remain open in this work.

## Joint condition

Retain the hypotheses and enumeration of the previous note. In a maximal triangle-free graph with at least 14 edges on every 13 vertices, choose a degree-eight vertex x minimizing the number of edges outside its closed neighborhood, here 39. Choose a degree-eight neighbor y maximizing the edge count e in the ten vertices Z outside both open neighborhoods. Put A = N(y) ∖ {x}. Each of its seven vertices has an independent set of neighbors in Z, called its support. The load aᵢ counts supports containing i.

For each profile start with the family P of supports surviving the earlier single-support test on A. This tests each independent set of size 12−e through 7 by fixing its intersection with each subset of Z and balancing the remaining six intersection sizes. A genuine assignment must choose seven members of P, allowing repetitions, whose indicator vectors sum to a.

For any subset U of Z write s for the sum of its loads. Let l and h be the smallest and largest intersection sizes with U among the current members of P. In a valid assignment every selected member W must satisfy

    s − 6h ≤ |W ∩ U| ≤ s − 6l.

The other six members contribute the remainder. Remove any member violating either bound. Repeat over all subsets until the family stabilizes or becomes empty. By induction this preserves every valid assignment. The interval test excludes 110,530 profiles.

For the remaining profiles, construct seven columns of ten bits, one row at a time. In row i place exactly aᵢ ones. Keep only prefixes extendible to a member of P. Within a group of identical column prefixes the positions of the ones are interchangeable, so try every possible number of ones in each group summing to the required load. Split groups according to the new bit. This covers every multiset by induction on the rows. At depth ten each column belongs to P and the loads hold exactly. A further 7,508 profiles admit no such multiset.

## A contradiction by hand

Take Z numbered 0 through 9 with edges (0,1), (1,2), (0,3), (2,3), (0,4), (2,4), (0,5), (0,6). Consider the loads (2,1,1,2,3,4,4,4,4,6). This profile passes the interval test.

Remove vertex 0 from Z to form U. These nine vertices span three edges and have total load 29. Take U, both x and y, and any two vertices of A. Among these 13 vertices there are three edges within U, the edge xy and two edges to y from A. The two supports must therefore contribute at least eight incidences into U.

If one support contributes d ≤ 3, each of the other six contributes at least 8−d. The total is at least 48−5d ≥ 33, contradicting 29. Thus every support meets U at least four times.

A support containing 0 must avoid 1, 3, 4, 5 and 6 by independence. Its only possible members in U are 2, 7, 8 and 9. It must contain all four. In particular a₀ ≤ a₂, contradicting 2 > 1.

## Scope of the computation

A second calculation checked the seven supports for every retained profile against the original family and loads. For each rejected profile it searched the original family directly, without interval deletions, by splitting groups of identical prefixes. All decisions agreed. Both calculations use the same prior profile list and mathematical assumptions.

A surviving multiset may still violate the lower bounds on the sums of the cheapest intersections when its seven actual supports are used together. Enforcing those bounds simultaneously is a further test. No graph completion or formal verification of the enumeration is claimed.
