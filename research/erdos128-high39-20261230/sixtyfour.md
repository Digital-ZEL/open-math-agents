# At 64 incidences, seven high rows force a six

Use the [order-28 residual setup](README.md) with 39 edges. If p = 7 and W = 64, then **one high row has degree six**. Equivalently, if all seven have degree five, G must have at least 113 edges. This is a computer-assisted necessary condition.

Suppose all seven have degree five. Then there are ten degree-four rows and one degree-three row. As in [the previous calculation](seven.md), the high weight sum q is at least 17. Record a column as (k,h,b), its size, number of high rows and indicator of containing the three.

Two types cannot coexist.

* Let D have type (4,3,1). Its degree sum is 18. Removing D leaves 21 edges on fourteen rows. Any twelve of those rows span at least fifteen edges by adjoining x and the owner of D. Averaging gives at least eighteen on any thirteen, so the fourteen rows have maximum degree three and are cubic.
* Let C have type (8,2,0). Remove seven of its rows including both fives and as much of its intersection with D as possible. This removes 30 edges. The eleven remaining rows, x and the two owners span 9 + 2 + 1 + 4 − |C ∩ D| edges. Thus the two columns are disjoint. But C would be an independent eight-set in the cubic graph, requiring 24 edges to the six remaining rows of total degree 18.

## Reproducing the finite check

Let w be the weight of the three and F the number of degree-four rows with weight five. Try w from 1 to 6 and F from 0 to 10. Use the following multiset calculation, keeping f, the number of these F rows in a column, until the last step.

1. Try 0 ≤ k ≤ 8, 0 ≤ h ≤ min(k,4), b in {0,1}, and 0 ≤ f ≤ F. Set a = k−h−b and require 0 ≤ a−f ≤ 10−F. Form the degree list of h fives, a fours and b threes. Apply the [column and independent deletion caps](README.md). The largest h left is three.
2. For k = 8 require 32+h−b+22+B ≤ 64, where B is the sum of the two largest entries among two fours, f fives and b copies of w. This is the previous full-column test.
3. Take nine surviving quadruples in nondecreasing lexicographic order, allowing repetition. Require sums of k,b,f to be 64,w,5F respectively. With q the sum of h, require q ≥ 17 and

       5F + (10−F) ≤ 64−q−w ≤ 5F + 4(10−F).

   The middle expression counts incidences on the ten degree-four rows. For a recursive enumeration, subtract each quadruple from the required totals and accept only if every remaining total is zero after nine selections.
4. Drop f and deduplicate the resulting multisets of triples across all choices of w,F.

There are six lists. For an explicit check, abbreviate the types (4,3,1), (4,2,0), (4,2,1), (8,1,0), (8,1,1), (8,2,0), (8,2,1) by D, A, B, E, J, C, K respectively. The entries are multiplicities.

| q | D | A | B | E | J | C | K |
|---:|---:|---:|---:|---:|---:|---:|---:|
|19|1|1|0|0|0|3|4|
|19|1|0|1|0|0|4|3|
|19|2|0|0|1|0|3|3|
|19|2|0|0|0|1|4|2|
|20|2|0|0|0|0|5|2|
|20|2|0|0|0|0|4|3|

Every list contains both D and C, proving the exclusion. The two seven-high-row lists with a six remain under consideration at W = 64. The argument does not cover W above 64.
