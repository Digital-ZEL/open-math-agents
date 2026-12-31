# At least 112 edges when the residual has 39

In the [order-28 setup](README.md) with maximum degree nine and 39 residual edges, **W ≥ 64**. Hence G has at least 9+39+64 = 112 edges. This computer-assisted necessary condition uses the [last degree list](sixfives.md), one six, five fives, eleven fours and one three.

Let S and L be the weights of the six and the three, respectively. Let q be the total weight of the six high rows. As in the preceding note, summing the five-row inequality over the high rows gives 5q+4e(H) ≥ 96, so q ≥ 12. Every five high rows have weight at least ten by Mantel.

## Finite calculation

Test W = 62 and 63 separately. Represent a column by (k,s,f,l), where k is its size, s and l indicate the six and three, and f counts fives. Fill its other positions with fours. For each size 0 through 8 try all submultisets of the degree list. Apply the [original caps](README.md) on the largest min(k,6) degrees and on each of the largest one through five degrees when present, using independence.

Enumerate nine types with repetition in nondecreasing order, requiring total size W. Take S, L and q to be the sums of s, l and s+f respectively. Require 1 ≤ S ≤ 3, 1 ≤ L ≤ 6 and q ≥ 12. Use these successive tests, counting type multisets once each.

1. For each full column require

       32+2s+f−l + 22+4+max(4,lL) ≤ W.

   Indeed d(C)+w(C) ≤ W, the six smallest weights sum to at least 22 and the two largest are each at least four.
2. Call a full column tight if 32+2s+f−l+30 = W. Its weight sum is exactly 30, and no weight exceeds four. Try all sorted lists of five weights in 1 through 4 summing to q−S. Together with S the five smallest of these six high weights must sum to at least ten. For each tight column form a trial list containing S if s = 1, L if l = 1, the f largest weights from the list of five, and fours in all remaining places. Require its six smallest entries to sum to at least 22. These replacements can only increase the sum. Keep the multiset if one choice of the five weights passes every test simultaneously.
3. If W−q−L > 44, at least one of the eleven degree-four rows has weight five. Such a row requires five columns that are not tight. In this case allow at most four tight columns.

| W | After 1 | After 2 | After 3 |
|---:|---:|---:|---:|
| 62 | 0 | 0 | 0 |
| 63 | 442 | 51 | 1 |

These counts also result from first partitioning 72−W into nine deficits from zero through eight and then enumerating unordered types separately within each size.

## The last multiset

The only survivor consists of one (4,1,1,1), five (7,0,1,0) and three (8,0,2,1). The size-four column D has degree sum 18. By the [cubic remainder argument](sixtyfour.md), deleting D leaves a cubic graph on fourteen rows.

For any of the five size-seven columns C, deleting C removes 29 edges. Adjoin x and the two owners of C and D to the eleven remaining rows. This gives

    39−29+2+4−|C ∩ D| ≥ 16.

Thus C avoids D. Its seven independent vertices account for all 21 edges of the cubic graph, so they are a side of a bipartition. Each connected cubic bipartite component has at least six vertices, leaving at most two components and at most four choices of side. Two of the five columns must coincide. But deleting their common seven rows and adjoining x and their two owners gives only 39−29+2 = 12 edges, a contradiction.

The case W ≥ 64 remains open here.
