# At 113 edges the weight deficit is at most ten

Suppose G is maximal triangle-free on 28 vertices with maximum degree nine, 113 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x whose closed neighborhood leaves 40 edges on the eighteen rows T. With the [owner notation](endpoint112.md), **the total deficit D = Σ max(4−w,0) is at most ten**. Thus above four one can have only a single five, a single six, two fives or nothing. This computer-assisted reduction leaves existence open.

## Adjusted bounds

The weight sum is now W = 113−9−40 = 64. Use f(S) = w(S)+e(S), with e counting induced edges and d denoting degree sum in T. The bounds on d−e for one through five rows are 8,12,18,21,24. Every five rows have f ≥ 16. Summing over extensions of four rows gives 224 ≤ 13f+64+21, hence f ≥ 11.

For a triple J with p = f(J), set c(i) = w(i)+deg_J(i) on the fifteen other rows. Their sum is at most 82−p, and each is at least 11−p, so p ≥ 6.

* At six all costs are at least five with total excess at most one.
* At seven the costs are at least four. Any two fours must be adjacent, so at most two occur. The sum of positive excesses above five is at most two.

For a pair of value p the analogous sixteen costs sum to at most 76−p. The [pair argument](pair112.md) still gives p ≥ 4. At p = 2 the lower bound is 75 against 74, and at p = 3 it is 74 against 73. Weights are positive by maximality.

## Finite reduction to two lists

The [earlier deficit bound](https://github.com/Digital-ZEL/open-math-agents/pull/105) gives D ≤ 12. Assume D is 11 or 12. Excess above four equals D−8. Enumerate sorted positive lists of length eighteen and sum 64, with at most one entry of one and the cheapest five summing to at least ten by Mantel. There are 30 for D = 11 and 55 for D = 12.

Use the [column type test](rows112.md) with these multiplicities. Take nine types of sizes zero through eight, with total use of weight v equal to v times its multiplicity. Require the cheapest three through six when present to sum to at least 6,11,16,22 respectively. For a whole column of size three require seven, since the [single-owner floor](README.md) gives d ≤ 13 and at p = 6 the cost sum would be at most 64−6+13 < 75. There are 57 lists admitting types.

In the following shorthand list the weights below four, then after a plus sign the weights above four. Fill the remaining positions with fours. Two lists can be discarded immediately by step 2 of the [column intersection test](rows112.md): 223333333+56 and 223333333+555 have respectively 35 and 1552 type multisets, all rejected. The test compares balanced lower bounds against the sum of pairwise caps on every subfamily of columns of size at least seven.

For the other 55 lists write L, B, H for rows below, at and above four, and N = |B|. Use the following labeled enumeration.

1. Add the rows of L in weight order with each independent neighborhood in previous rows. Keep maximum degree at most four since five independent light rows violate f ≥ 16. Check f on every set of size two through five against 4,6,11,16.
2. For triples in L with p = 6 or 7 check the adjusted bounds above on the other light rows, adding the base excesses above five from H to the excess test. For p = 7 let Z be the other light rows of cost four and require them to form a clique of size at most two.
3. Enumerate the independent subsets M of L possible as neighborhoods of a row of B. Require f(U)+|U ∩ M| ≥ 12 for each four-set U in L. For each triple J of value six require one or two hits. For value seven a miss requires Z ⊆ M. Reject an empty family.
4. For every singleton or pair S in L let

       R = min(Σ over S of (9−w(i)), b + e(S)) − Σ over S of deg_L(i),

   where b is 8 or 12 respectively. This bounds edges to B. Require R ≥ N times the minimum of |S ∩ M|. For each triple J in step 2, if every M meeting J also meets S, require R ≥ N−a, where a = 0 at six and a = 2−|Z| at seven. At most a rows of B can miss J.

Only 2222333+56 and 2222333+555 remain. For each, 490 labeled graphs pass the five-set and maximum degree tests before the other restrictions, and 24 pass all steps. In all 24 an independent triple J of twos is joined to the fourth two v. Each three sees a different pair of J. These nine edges are all the light edges. The count is four choices of v times six bijections.

## Structure after deleting J

Write A for v and the three threes, an independent four-set. Every row of B must meet both J and A, by the cost floor at six and f(A) = 11. It cannot meet v by triangle-freeness. It must therefore see exactly one member of J and the unique three missing that member. Call these three matched pairs the groups, with each B row assigned to the corresponding group.

The graph R' on T outside J has 22 or 23 edges, since the cost sum is between 75 and 76 and equals 64−6+d(J). In R' each pair has degree sum at most |E(R')|−16 plus its adjacency indicator by the thirteen-row floor. At 22 edges the [degree argument](endpoint112.md) gives fourteen threes and one two. At 23 edges the maximum is at most four: a maximum of t ≥ 5 gives degree sum at most t+t(8−t)+(14−t)(7−t) < 46. The fours form a clique, so there are at most two and at most one vertex has degree below three, necessarily two. In particular v sees at least two rows of H since these are its only possible neighbors in R'.

Each group has between two and four B rows. Indeed d(J) is 17 or 18 and each pair sums to at most twelve. At 17 each degree lies between five and seven and no H row meets J since every cost equals five. At 18 the degrees are all six and at most one edge joins J to H. Subtract three light neighbors per member of J.

## Restricting the columns

For a type with a twos, b threes, d fours and h higher entries, mark its possible roles as follows. Put F(0),F(1),F(2),F(3) equal to 9,7,4,0.

* With v require a = 1, h ≤ |H|−2 and d ≤ F(b).
* Without v require a ≤ 3. If a and b are both positive require a = b = 1. Require d ≤ F(max(a,b)).

Indeed distinct groups represented by light members exclude their B rows by independence, and a member of J can coexist with only its matched three. Require two columns capable of the first role with all others capable of the second. Then apply the earlier intersection test.

| List | Type multisets after roles | After intersections |
|---|---:|---:|
| 2222333+56 | 80 | 0 |
| 2222333+555 | 41982 | 7282 |

## Assigning the fours and fives

In the last case B has eight rows and H has three. The independent set A has degree sum at most thirteen in R' since at most one of its members can have degree four. Exactly eight of its incident edges go to B. The degree sum of H in R' is at least eight. H is independent since two fives share an owner. Hence at least three edges join H to B.

At least ten edges lie in B ∪ H. Indeed, writing e for this count and h for the edges from L to its complement gives e+h = 31. Adjoin x and two light rows to B ∪ H and sum to obtain 21e+6h+9 ≥ 336. Also each B row needs at least one neighbor within B ∪ H and at least seven of them need two, by their degrees in R' and their single neighbor in A.

Repeat the [prefix search](exclude112.md), now keeping separate groups of equal prefixes for the fours and fives. Process columns by decreasing length then decreasing lexicographic type. For each group choose how many receive a one, meeting both type counts and requiring each row still able to reach its weight. Check intersections on B ∪ H against the smaller caps, using twelve for columns shorter than seven. Equal columns retain separate positions.

After j columns a possible edge needs disjoint prefixes with weights r,s and

    (w(i)−r) + (w(k)−s) ≤ 9−j.

Count possible edges using only this test. Require at least ten in total, at least three across B,H and the individual B requirements above. Two implementations, splitting groups and selecting subsets within each weight class, agreed on the number of passing paths.

| Columns assigned | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Paths | 7282 | 23592 | 101042 | 85929 | 28677 | 4240 | 0 |

This excludes both high deficits and proves the claimed bound.
