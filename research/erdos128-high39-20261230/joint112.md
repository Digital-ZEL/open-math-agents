# No weight above four at 112 edges

Under the [112-edge hypotheses](endpoint112.md) at order 28, maximum degree nine and residual size 40 edges, **every row has weight at most four**. The seven candidate lists reduce to five. Their entries below four are 12233, 22223, 123333, 222333 and 1333333, with fours filling the eighteen positions. This does not decide existence.

## Joint intersections

Write a column type as the sorted weights on the column, and call a column large if its size is seven or eight. For a column C of size eight and two other distinct columns D and E, take the eight rows of C and the six owners other than the owners of C,D,E. The rows are independent. Counting the edges among these fourteen vertices gives

    |C ∩ D| + |C ∩ E| ≤ w(C) − 24.

In particular, if w(C) = 31 then at most one intersection can reach four.

Here is the full finite check for the two lists containing a five. The notation +5 replaces one filler four by a five.

1. Use the [type enumeration](endpoint112.md). Form all submultisets of up to eight weights, requiring the cheapest three through six, when present, to sum to at least 6,11,16,22 respectively, raising 6 to 7 for size three. Take nine types in nondecreasing order with repetition. Require each weight v to occur v times its row multiplicity.
2. Use the [intersection test](endpoint40.md) on every subfamily of at least two large columns. For clarity, the cap for a large column is the largest i for which decrementing its i largest weights and resorting leaves the cheapest seven summing to at least 23. Sum the smaller caps over all unordered pairs. Compare with the lower bound obtained by balancing occurrences separately for each weight. For n rows sharing a weight and qn+r occurrences in the subfamily, 0 ≤ r < n, add n q(q−1)/2 + rq. Reject when the lower bound exceeds the cap sum.
3. In the remaining multisets all large columns have cap three or four. The only cap-four types present are among 33444445, 24444445 and 34444444, each of weight 31. Thus pairs meeting in four form a matching among the cap-four columns. For every subfamily of k large columns with h of cap four, repeat the comparison with upper bound

       3 k(k−1)/2 + floor(h/2).

| List | Step 1 | Step 2 | Step 3 |
|---|---:|---:|---:|
| 13333333+5 | 26 | 1 | 0 |
| 2223333+5 | 2436 | 73 | 1 |

For instance the sole multiset after step 2 in the first row has large columns 33444444 once and 33444445 five times. Their fours, threes and five contribute lower bounds 39, 5 and 10 respectively, exceeding the joint upper bound 47.

## Equality for the second list

The sole remaining multiset is

    22345  23335  2444444  2444444  2444444  33444444  33444445  33444445  33444445

Over its seven large columns the numbers of occurrences of twos, threes, fours and fives are 3, 8, 39 and 3 on respectively 3, 4, 10 and 1 rows. The intersection lower bound is 0+4+57+3 = 64. The upper bound is 3·21+1 = 64 as well. Hence every weight class attains its balanced minimum. In particular **each three occurs exactly twice among the large columns**, since moving one occurrence from a larger count to a smaller one strictly lowers the pair sum whenever the counts differ by at least two.

Consider the column of type 33444444. Its intersections with the other eight columns sum to 2·2+6·3 = 22, counting the other occurrences of each of its rows. Its six intersections with large columns contribute at most 18 by its cap of three. The small columns together contribute at most three, since each of its two threes has one small occurrence and only one four occurs anywhere in the small columns. This gives at most 21, a contradiction.

Two enumerations agreed on the type counts and the remaining multiset. The argument uses only necessary conditions.
