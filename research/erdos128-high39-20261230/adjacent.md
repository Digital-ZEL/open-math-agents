# Two sixes force just four high rows

In the [39-edge residual at order 28](README.md), suppose two rows have degree six. Then **the other degrees must be two fives and fourteen fours**. In particular there are at most four degree lists left after the [six-row upper bound](sixmax.md).

| Sixes | Fives | Fours | Threes |
|---:|---:|---:|---:|
| 2 | 2 | 14 | 0 |
| 1 | 4 | 13 | 0 |
| 1 | 5 | 11 | 1 |
| 0 | 6 | 12 | 0 |

This computer-assisted argument gives necessary conditions only. It treats the two cases with six high rows and two sixes, and the case with five high rows and two sixes.

## Counting degree-four rows

Write H for the p rows of degree at least five, S for the two sixes and B for all remaining rows. Degrees d refer to the residual T. The sixes are adjacent by the two-row deletion bound. We use d(U) for a degree sum and e(U) for the number of edges inside U.

Here is the enumeration in detail.

1. Fix the first two labels as S. Try every triangle-free graph H with the edge on S and impose d(U)−e(U) ≤ 7,11,17,20,23 for sizes 1 through 5 respectively. Keep one representative under permutations preserving S as a set.
2. A four has an independent neighborhood M in H of size at most four. For every four-set U in H require

       e(U) + |M ∩ U| ≥ 1 + |S ∩ U|.

   This follows by deleting the four with U.
3. For each triple J of H with |J ∩ S| > e(J), all fours missing J are pairwise adjacent. Indeed a nonadjacent pair with J would remove at least 15+8+1 edges. Thus at most two fours can miss J. If two do, their masks must be disjoint by triangle-freeness.
4. Starting with the empty multiset append masks in nondecreasing order with repetition. Apply the triple tests and keep the number of occurrences of each i in H at most d(i)−deg_H(i). These tests persist under taking submultisets.

| p | Labeled H | Representatives | Eight masks | Nine masks | Ten masks |
|---:|---:|---:|---:|---:|---:|
| 6 | 474 | 16 | 112 | 3 | 0 |
| 5 | 90 | 10 | 18,682 | 11,696 | 5,782 |

The mask counts are summed over representatives. When p = 6 the exceptional degrees are either (2) or (3,3), requiring eleven or ten fours. Neither is possible.

When p = 5 there are 2,161 choices at eleven masks and 607 at twelve. We need twelve fours and one three. After the twelve masks, the remaining capacities in H must be zero or one, with the ones forming the independent mask of the three. Require its size at most three and apply the four-set test with the initial 1 on the right replaced by 0. This leaves **81 mask assignments**, all with H a five-cycle.

## How many full columns are required?

Let the score of a column be the number of fives plus twice the number of sixes it contains. The five high rows have weight sum at least 16−5 = 11 by adjoining all owners. Each six belongs to at least one column. Thus the scores sum to at least 13.

Column sizes 0 through 7 have respective score bounds 0,0,1,1,3,2,1,1 by the column caps, using that the cycle has independence number two. A singleton is impossible. Full columns have score at most two. For W = 62, a full column has score at most one since its degree sum is 32 plus its score minus the indicator of the three, and its weight sum is at least 30. The two sums together are at most W by the [full-column bound](README.md).

If there are f ≤ 3 full columns, the other 9−f columns have at most 10−(9−f) = 1+f missing places beyond one per column. Starting from a score bound of one at size seven, an increase by one requires at least two extra missing places, an increase by two at least three.

* For f ≤ 1 the total is at most 9−f+1+2f ≤ 11.
* For f = 2 and W = 62 the total is at most 7+2+2 = 11. For W ≥ 63 there are at most two extra missing places, giving at most 7+1+4 = 12.
* For f = 3 the six nonfull columns have at most four extra missing places, giving score at most 6+2 = 8. The three full columns must therefore score at least five together.

## Completing the thirteen remaining rows

For each of the 81 assignments give all rows distinct fixed labels, including rows with identical masks. Add the forced edges of step 3. For a vertex v of B its prescribed internal degree is b(v)=d(v)−|M(v)|. The required number of edges inside B is 39−27+5 = 17.

Enumerate candidate full columns by taking independent eight-sets in this partial graph of score at most two. For X the part of a candidate in B require the sum of b over X to be at most 17 by independence. Two candidates must pass the [two-owner test](pairs.md) in both directions, with upper bound 34 on the seven largest augmented degrees. Repeats are impossible here, since the seven largest degrees sum to at least 28.

Test unordered triples of different pairwise compatible candidates. For each family forbid all edges within any member and test for a triangle-free completion inside B. Only join nonadjacent unfinished vertices with disjoint masks and no common neighbor. Reject any remaining degree exceeding the number of available partners. Pick one available pair at an unfinished vertex and branch on including or excluding that edge. Succeed when every degree is filled. Count each family once regardless of the number of completions.

| Test | Count |
|---|---:|
| Compatible triples before testing completion | 760,325 |
| Triples admitting a completion | 66 |
| Of these, triples scoring four | 66 |
| Choices of a completable triple and a fourth pairwise compatible candidate | 1,194 |
| Such choices admitting a simultaneous completion | 0 |

For each completable triple try every other candidate as a fourth, then repeat the completion test with all four columns fixed. As a cross-check, a separate search selecting all missing neighbors of one vertex at a time also found 66 completable triples, all scoring four, and no completable four-set.

So four full columns cannot occur, and three would fall short of the required score. This excludes p = 5 with two sixes and proves the claimed reduction.
