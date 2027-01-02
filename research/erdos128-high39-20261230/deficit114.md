# Four possibilities at maximum deficit for 114 edges

Let G be maximal triangle-free of order 28, maximum degree nine, with 114 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x leaving 40 edges on the eighteen rows T outside its closed neighborhood. Use [owner weights](endpoint40.md) w on T.

**D = Σ max(4−w,0) ≤ 11.** At equality the only remaining possibilities in this reduction are as follows. Digits give individual weights. Fill unused positions with fours.

| Below four | Above four |
|---|---|
| 2222333 | 556 or 5555 |
| 223333333 | 556 or 5555 |

In particular every weight is at most seven, and seven requires D = 10 with no other weight above four. This computer-assisted necessary condition leaves existence open.

## Costs at W = 65

The sum W is 114−9−40 = 65. Use f(S) = w(S)+e(S), where e counts induced edges and d denotes degree sum in T. As [before](endpoint40.md), d−e is bounded by 8,12,18,21,24 at sizes one through five. Every five rows have f ≥ 16. Summing over extensions of four rows gives 224 ≤ 13f+65+21, hence f ≥ 11.

For a triple J with p = f(J), outside costs c(i) = w(i)+deg_J(i) sum to at most 83−p. Each is at least 11−p, hence p ≥ 6. At six the costs are at least five with total excess at most two. At seven they are at least four, the fours form a clique by the five-row bound, and positive excess above five totals at most three since there are at most two fours.

For a pair P of value p ≤ 3 the analogous sixteen costs sum to at most 77−p and each is at least 6−p. By the [Ramsey argument](pair112.md) at most five costs are at most four. Weights are positive by maximality.

* At p = 2 the minimum sum 75 forces five fours and eleven fives. The fours must form a clique by f ≥ 11 on four rows, impossible.
* At p = 3 at most one three is possible since two would give f ≤ 10 on four rows. The minimum sum 74 forces one three, four fours and eleven fives. Every four must see the three by the four-row bound. The fours are then independent, contradicting the five-row bound on P and three of them.

Thus f ≥ 4 on pairs. In particular there is at most one weight one.

## Reproducible split

The [deficit bound](https://github.com/Digital-ZEL/open-math-agents/pull/105) gives D ≤ 12. Excess above four is D−7. Enumerate sorted positive lists of length eighteen and sum 65 with at most one one and cheapest five summing to at least ten by Mantel. At D = 12 and 11 there are 77 and 50 lists respectively.

For the following 22 lists use the [column tests](rows112.md) with the current multiplicities. The light part consists of eleven or twelve threes, or is 2333333333 or 223333333. Take nine types of sizes zero to eight with total use of each weight equal to its value times its multiplicity. Test the cheapest three through six entries when present against 6,11,16,22. For a whole column of size three require seven, since at six the [single-owner floor](README.md) gives d ≤ 13 and cost sum at most 65−6+13 < 75.

| Light part | Above four admitting types | Type multisets for 66 | After intersections for 66 |
|---|---|---:|---:|
| Eleven or twelve threes | None | — | — |
| 2333333333 | 66 | 1 | 0 |
| 223333333 | 66, 556, 5555 | 593 | 0 |

For 66 compare the balanced lower bound on total pair intersections with the sum of the smaller caps over all pairs, for every subfamily of columns of size at least seven, as in step 2 of the linked tests. Leave 556 and 5555 in the last row as candidates.

On the other 105 lists use steps 1–4 of the [light graph enumeration](deficit113.md) with these changes.

* Use the cost limits above, allowing positive excess two at six and three at seven. Include the base excess above five from rows heavier than four. At six a weight-four row must hit J at least once, allowing all three hits. At seven retain the same miss rule and clique test. Keep the singleton and pair capacity tests unchanged.
* To reduce labeling, encode each new row's earlier neighbors by a mask with bit zero for the first row. For consecutive equal weights require the newer mask restricted to rows strictly before the older row to be at least the older mask. A lexicographically least sequence of numeric masks under weight-preserving permutations satisfies this by swapping adjacent equal weights if violated.

Only 2222333 with 57, 66, 556 or 5555 survives this part. For each there are 74 graphs after the five-set, degree and mask tests, two after all tests. Two implementations agree. Without mask ordering the counts are 490 and 24. In each survivor a two v sees an independent triple J of twos and each three sees a different pair of J. These are all nine light edges.

## Eliminating 57 and 66

Both lists have nine rows of weight four. As in the [matched groups argument](deficit113.md), each such row must meet J by the cost floor and must meet the independent set of v and the three threes by its f value of eleven. Triangle-freeness forces exactly one neighbor in J and exactly the three missing that neighbor.

The two heavy rows already contribute two units of excess above five. Thus 65−6+d(J) = 77, neither heavy row sees J and d(J) = 18. Each pair in J has degree sum at most twelve, so each degree is six. Removing the three light neighbors of each leaves exactly three weight-four neighbors in each group.

Deleting J leaves 22 edges on fifteen rows. The [thirteen-row degree argument](endpoint112.md) gives fourteen degrees three and one degree two. Each three already sees three weight-four rows and is saturated. A heavy row of weight at least six cannot see any weight-four or heavier row since they share an owner. Its only possible remaining neighbor is v, contradicting minimum degree two. This eliminates both lists and proves the claim.
