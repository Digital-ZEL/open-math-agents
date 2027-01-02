# Excluding a six among seven high rows

In the [order-28 degree-nine setup](README.md), assume the residual has 39 edges. **If seven rows have degree at least five, then all seven have degree five.** This computer-assisted reduction eliminates two of the ten degree lists, for every W. Combined with [the 64-incidence argument](sixtyfour.md), seven high rows now require W ≥ 65.

## How many full columns are needed?

Assume one six and six fives. The exceptional low degrees L are either (2) or (3,3). The [seven-row bounds](seven.md) give W ≥ 64 and at least 17 high incidences. A column of size k costs 8−k missing places. There are at most eight missing places in total.

Each full column contains at most two high rows, and if it contains the six it has no other high row. This follows from the bound 26 on its six largest degrees, since at most two degrees are below four.

* For L = (2), a nonfull column has at most 8−k high rows. At size seven the six largest degrees permit at most one high. At size six three highs would give at least 25. At size five four highs would give at least 22. Smaller sizes are immediate. Thus at least five full columns are needed to reach 17 hits.
* For L = (3,3), suppose there are at most two full columns. Every nonfull column has size six or seven, since at least seven columns pay at least one missing place each. Each has at most two high rows and a column containing the six has at most one, by the caps 24 and 25. To reach 17, one column must contain just the six among high rows and the other eight must each contain two fives. In either situation every nonfull column needs both threes by the same caps. This requires at least seven hits on each three, exceeding its capacity six. Thus at least three full columns are needed.

For full columns C,D of different owners and any seven-set R in C, deleting R leaves eleven rows. Adjoin x and both owners. The fourteen-set condition gives

    39 − d(R) + 2 + 1 + 8 − |R ∩ D| ≥ 16.

Thus the **seven largest entries** among d(i)+1[i in D] for i in C must sum to at most 34. Test both directions.

If two full columns coincide, the seven largest degrees in that column sum to at most 27. This is possible only with two threes and no high row. In that case the other seven columns must supply all 17 high hits. Each can have at most three high rows (four fives already violate the size-dependent caps after filling the remaining places with the smallest available degrees). Each column with three high rows has size at most five and costs at least three missing places. Thus at most two such columns are available, giving at most 2·3 + 5·2 = 16 hits. This excludes repetition.

## Finite check

Here is a reproduction recipe. The counts below do not identify isomorphic completions. Fix one representative of each of the 39 seven-vertex graphs H in the [earlier enumeration](README.md). Mark each possible location of the six separately, even when equivalent by symmetry. Use only the deletion inequalities on sets of one through five high rows at this step. This leaves 76 marked graphs.

Let B consist of the eleven remaining rows, with the prescribed degrees, ordinary fours first. For each L separately proceed as follows.

1. For each row v of B enumerate its possible neighborhoods M in H. Require independence, size at most d(v), and for every four-set U in H require

       d(U)+d(v)−e(U)−|M ∩ U| ≤ 23.

   Choose an unordered multiset of masks for each degree class in B. Require each i in H to occur exactly d(i)−deg_H(i) times. Give the masks fixed labels within their classes, retaining separate vertices for repeats.
2. For any independent triple of H containing the six, join every two ordinary rows both missing the triple. Otherwise deleting the five vertices removes 6+5+5+4+4 = 24 edges. Reject triangles and degree excesses.
3. Complete B to its required degrees using triangle-free edges. For a direct search choose an unfinished vertex, try every subset of eligible unfinished nonneighbors of size equal to its remaining degree, join to that subset and recurse. Exclude common-neighbor pairs and subsets spanning an edge. For each completion list independent eight-sets with the full-column high restrictions. Look for five or three distinct sets respectively satisfying the two-way test on every pair.

The following faster order of the last step gives more intermediate checks. Before completing B, list independent eight-sets in the partial graph with the same high restrictions. Select the required number as an unordered family. Forbid new edges within each selected column and use the same completion recursion. This reordering is valid because a final independent set is independent at every earlier stage.

For the counts below use these additional pruning rules. A potential new B-edge joins two distinct unfinished nonadjacent vertices with no common neighbor. At each column selection, delete the newly forbidden pairs and reject if any vertex has fewer potential edges than its remaining degree. For a single candidate column also require the sum of final internal B-degrees on its B-part to be at most the total number of edges in B, since that part is independent. The final internal B-degree of v is d(v)−|M(v)|. In the table, count column families before trying the remaining edges.

| Stage | One two | Two threes |
|---|---:|---:|
| Mask multisets | 5,188 | 79,776 |
| After forced edges, triangle and degree tests | 524 | 14,875 |
| With at least three individually eligible columns | 281 | 5,976 |
| Families of the required size passing all pair and capacity tests | 0 | 7,418 |
| Families admitting a completion | 0 | 0 |

The computation is a finite necessary-condition search, without a formal proof. The all-five high pattern with W ≥ 65 and the cases with fewer high rows are separate.

**Correction.** The initial revision subtracted one too many in the two-owner inequality. The corrected cap of 34 requires the separate repetition argument above and increases the final family count from 736 to 7,418. The corrected search still has zero completions.
