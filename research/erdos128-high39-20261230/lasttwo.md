# No two sixes in the 39-edge residual

In the [order-28 setup](README.md), suppose the maximum degree is nine and the eighteen vertices T outside the closed neighborhood of a degree-nine vertex span 39 edges. **At most one row has degree six in T.** By the [previous reduction](adjacent.md) it remains to exclude two sixes, two fives and fourteen fours. Assume this degree list. Write H for the four high rows, B for the fourteen fours and e for the number of edges in H.

## Large columns

The score s(C) of a column C is the sum of d(v)−4 over its rows, with d measured in T. Call columns of size at least seven large. By the column caps a column through a six must have size four or eight, and its other rows have degree four. A size-seven column has score at most one and a size-eight column has score at most two.

Let C be large, of size k, and D a column of another owner, of size t. Then

    |C ∩ D| + s(C) ≤ k+t−10.

Indeed delete any seven rows R of C and adjoin x and the two owners to the eleven remaining rows. Requiring sixteen edges gives

    39−d(R) + 2 + k−7 + t−|R ∩ D| ≥ 16.

If k = 7 take R = C. For k = 8 omit a four outside D if possible. If all fours of C lie in D, the intersection has size at least 8−s(C). Omitting a four then gives d(R)+|R ∩ D| ≥ 35, above the bound 18+k+t ≤ 34. This proves the inequality. In particular large columns cannot repeat.

## If a six occurs in a size-four column

Let D be such a column. Its degree sum is 18. As in the [cubic remainder argument](sixtyfour.md), deleting D leaves a cubic graph on fourteen vertices. A full (size-eight) column of score two would have to be disjoint from D by the intersection inequality, giving an impossible independent eight-set in that cubic graph.

Consequently both sixes occur only in size-four columns. They are adjacent and each has positive weight. As there are at most ten missing positions across the nine columns, there are exactly two such columns, each six has weight one, and the other seven columns have at most two missing positions in total.

Let Q be the total weight of the two fives. Sum the five-row inequality on H together with each individual row of B. The weight on B is W−2−Q and there are 22−2e edges from H to B. Hence

    14(14−Q−e) ≤ W−2−Q + 22−2e,
    13Q ≥ 176−12e−W ≥ 64,

since e ≤ 4 and W ≤ 64. Thus Q ≥ 5. At most two nonfull columns outside the two size-four columns occur, each containing at most one five. We therefore need at least three full columns of score one.

Each such column meets D exactly once, by the intersection inequality and the impossibility of an independent eight-set after deleting D. Its seven remaining rows form an independent side of a bipartition of the cubic remainder, since their 21 incident edges exhaust its edges. They avoid the other six. Each connected cubic bipartite component has at least six vertices, so there are at most two components. Avoiding the other six fixes the choice of side on its component, leaving at most two possibilities overall. Two columns cannot give the same side since they would meet in at least seven rows. This contradicts the required three.

## If both sixes occur only in full columns

We give a finite check. First enumerate H and the multiset of fourteen neighborhoods in H of the rows of B as in [the mask calculation](adjacent.md), with p = 4. Keep the two sixes on the first two labels. Up to relabeling within each degree class there are six graphs H after the deletion tests. Require exact occurrence counts d(i)−deg_H(i) in the masks. There are 290 multisets before the triple tests and 73 afterward.

The following counts specify the remaining graphs. Labels 0,1 are the sixes and 2,3 the fives. An entry ij denotes an edge.

| Edges of H | Mask multisets |
|---|---:|
| 01, 12, 23 | 6 |
| 01, 02, 13 | 51 |
| 01, 02, 13, 23 | 16 |

Each six has at least four neighbors in B. Two full columns through the same six would select two seven-sets among at most ten available fours. They would meet in at least five rows counting the six, above the bound four. Thus each six occurs exactly once.

A full column through a six has degree sum 34 and weight sum at least 30. By the [full-column bound](README.md), W ≥ 64. At least five columns are large, since four of size eight and five of size six give only 62 positions.

## Reproducing the completion check

Give rows with equal masks separate fixed labels. Apply the forced edges from the triple tests: two fours missing the same triple J of H with more sixes than internal edges must be adjacent. Reject triangles and degree excesses. A row v of B with mask M(v) needs final degree 4−|M(v)| inside B.

1. List independent subsets of the partial graph of sizes seven and eight, of score at most one and two respectively. A candidate's B-part must have total required internal B-degree at most 17+e, the number of edges in B.
2. Select one full column for each six. Then extend by unordered choices of large columns avoiding the sixes, in increasing index order. Require the large-column intersection inequality in both directions on every pair.
3. At each stage test whether T can be completed. Forbid edges within every selected column. New edges may only join unfinished, nonadjacent rows in B with disjoint masks and no common neighbor. If a row lacks enough available partners, reject. Otherwise pick an unfinished row and try all sets of available partners of the size needed to fill its degree, rejecting triangles. Recurse, stopping at the first completion for that family. Test each extended family afresh, since one completion of a smaller family need not work for a larger one.

Count each completable family once per mask assignment. The initial pair is distinguished by its two sixes. No requirement on the remaining unchosen columns is used.

| Selected large columns including the initial pair | Completable families |
|---:|---:|
| 2 | 53,330 |
| 3 | 778,458 |
| 4 | 708,399 |
| 5 | 0 |

A separate traversal branching on inclusion or exclusion of individual edges gave the same counts for each of the 73 mask assignments. The required five large columns are impossible. This completes the computer-assisted exclusion.

The three remaining lists, written as counts of sixes, fives, fours and threes, are (1,4,13,0), (1,5,11,1) and (0,6,12,0). The 39-edge case remains open.
