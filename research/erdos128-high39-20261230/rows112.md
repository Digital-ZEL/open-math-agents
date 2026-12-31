# Excluding 22223 by counting pairs of rows

In the [112-edge case](endpoint112.md) at order 28, maximum degree nine and residual edge count 40, the [four candidate lists](pair112.md) reduce to **123333, 222333 and 1333333**, with fours filling all unlisted positions. We exclude 22223 without using the edges among its light rows.

Suppose there are four twos, one three and thirteen fours. Let B be the thirteen rows of weight four. Adjoining the pivot x shows that **B spans at least sixteen edges**. We count how many pairs in B could be edges.

## Column data

Use the [column type and intersection tests](endpoint40.md) with these multiplicities. For reproducibility:

1. Form sorted submultisets of the weights of lengths zero through eight. Keep those whose cheapest three, four, five and six entries when present sum to at least 6, 11, 16 and 22 respectively. Raise the first threshold to seven for length exactly three. Enumerate nine types in nondecreasing order with repetition, using 8 twos, 3 threes and 52 fours in total. This gives 151 multisets.
2. Call columns of size seven or eight large. For each large type find the greatest i such that subtracting one from its i largest entries and resorting leaves the cheapest seven summing to at least 23. This caps its intersection with any other column. For every subfamily of at least two large columns, sum the smaller caps for all pairs. Reject if the sum is below the following lower bound. For each weight with n rows and qn+r occurrences in the subfamily, 0 ≤ r < n, add n q(q−1)/2 + rq.

Two enumerations gave the same 20 remaining multisets. Every large column in them consists of one two or three followed by six or seven fours. Its cap is three for a two and four for a three. Thus **any two large columns share at most three rows of B**. In the only case where both caps are four they already share the unique three.

## Counting the possible edges

For a pair in B let m count the large columns containing both rows. If m is positive, the pair cannot be an edge by independence. For every nonnegative integer m,

    1[m = 0] ≤ 1 − m + binom(m,2).

For each large column C put b(C) = |B ∩ C|. Summing m gives X = Σ binom(b(C),2). Summing binom(m,2) counts rectangles in the incidence matrix, so it also equals

    Y = Σ over unordered large column pairs C,D of binom(|B ∩ C ∩ D|,2).

Since binom(j,2) ≤ j for j from zero to three, Y is at most the sum of these intersections in B. This is at most three times the number of column pairs. The intersection sum also equals the sum of binom(r,2) over rows in B, where r is the number of large columns containing that row. Each r is at most four. When the b values sum to 52 all thirteen r are four, and for 51 just one drops to three.

| Columns with six fours | Columns with seven fours | Multisets | X | Upper bound on Y | At most 78−X+Y edges |
|---:|---:|---:|---:|---:|---:|
| 3 | 4 | 14 | 129 | 63 | 12 |
| 4 | 4 | 3 | 144 | 78 | 12 |
| 5 | 3 | 3 | 138 | 75 | 15 |

All rows of the table contradict the required sixteen edges. This excludes 22223. The other three lists remain necessary candidates only.
