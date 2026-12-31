# Excluding 112 total edges at residual 40

Suppose G is maximal triangle-free on 28 vertices, has maximum degree nine and every fourteen vertices span at least sixteen edges. Suppose a degree-nine vertex x leaves 40 edges on the eighteen rows T outside its closed neighborhood. **G cannot have 112 edges.** This is a computer-assisted exclusion for this residual, with higher totals left open.

Assume 112 edges. By the [common-neighbor reduction](wedge112.md) the rows of weight below four form a set L of weights 123333 or 1333333, and all other rows B have weight four. Write p, e, h for the edge counts within L, within B and between the two sets, so p+e+h = 40.

## How many pairs must be available?

In both cases p ≥ 6. Sum the [five-row inequality](endpoint112.md) over five-subsets of L. For the six-row list this gives 5·15+4p ≥ 6·16. For the seven-row list it gives 15·19+10p ≥ 21·16.

* For 123333, adjoin x and one row of L to the twelve rows of B. Summing gives 6e+h ≥ 96, hence 5e ≥ 56+p and e ≥ 13.
* For 1333333, adjoin x and two rows of L to the eleven rows of B. Summing gives 21e+6h+p ≥ 336, hence 15e ≥ 96+5p and e ≥ 9.

Each row of B belongs to four of the nine owner columns. Two such rows can be adjacent only when their sets of columns are disjoint. It suffices to assign the fours to columns, allowing all disjoint pairs to count as possible edges and ignoring which light rows realize the types.

## Finite enumeration

Use steps 1 and 2 of the [column data calculation](rows112.md), changing the weight multiplicities. For clarity, form column types as sorted submultisets of the eighteen weights of lengths zero through eight. Test cheapest three through six when present against 6,11,16,22, raising 6 to 7 for length three. Enumerate nine types with repetition in sorted order, requiring each weight v to occur v times its multiplicity.

For each type of size at least seven use as cap the greatest number of its largest weights that can be decremented by one while still leaving the cheapest seven after resorting with sum at least 23. For every subfamily of at least two such columns, sum smaller caps over pairs. Reject if this is less than the sum over weights of n q(q−1)/2 + rq, where qn+r occurrences are assigned to n rows of that weight with 0 ≤ r < n. For smaller columns use a trivial cap of twelve in the next search.

| List | Required occurrences of weights 1,2,3,4 | Type multisets | After intersection test |
|---|---|---:|---:|
| 123333 | 1,2,12,48 | 1890 | 337 |
| 1333333 | 1,0,18,44 | 95 | 7 |

Process each surviving multiset in decreasing order of (length, lexicographic type). Keep even equal columns in separate positions. At depth j each row of B has a binary prefix recording membership in the first j columns. Start with all prefixes empty.

1. Group equal prefixes. For the next column choose in each group of size g any number from zero through g, requiring these numbers to sum to the number of fours in that type. Append a one to that many rows and zero to the rest. Only the counts matter since rows with the same prefix can be permuted freely.
2. Require that the number of shared rows of B with each earlier column be at most the smaller of their caps. After advancing j by one, each prefix weight r must satisfy r ≤ 4 ≤ r+9−j.
3. Count unordered pairs of rows whose prefixes are disjoint and whose prefix weights sum to at least j−1. Reject if fewer than the required 13 or 9 pairs remain. Indeed to finish disjointly, two rows of prefix weights r,s need 8−r−s distinct positions among the remaining 9−j.
4. Recurse for each passing choice. Stop at depth nine or when there are no choices.

Here are the numbers of passing prefixes summed over type multisets. Count every path separately with no merging across multisets and no quotient by permutations of equal columns.

| List | j=1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 123333 | 337 | 1165 | 8060 | 129319 | 453745 | 457973 | 0 |
| 1333333 | 7 | 20 | 95 | 1038 | 3566 | 54 | 0 |

Two searches agreed at every depth, one choosing subsets of labeled rows ordered within equal prefixes and one splitting groups by integer counts. As a control, lowering the threshold for 1333333 to six pairs lets the grouped search reach 4968 leaves. With the required thresholds both lists fail before the last two columns. This proves the exclusion.
