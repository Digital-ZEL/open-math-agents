# Exactly six high rows in the 39-edge residual

In the [order-28 setup](README.md) with maximum degree nine and 39 residual edges, the [three remaining lists](lasttwo.md) reduce to two. We exclude one six, four fives and thirteen fours by a computer-assisted argument. Degrees here are measured in the eighteen-row graph T.

Let H consist of the five high rows, B of the thirteen fours, and e count edges in H. Deletion of H gives e ≥ 26−23 = 3, and Mantel gives e ≤ 6. Counting hits of the nine columns on H with multiplicity gives

    q = w(H) ≥ 16−e ≥ 10.

By the [column caps](README.md), a column containing the six or two fives has size four or eight and all its other entries are fours. Write s(C) for the sum of d(v)−4 on C. For any large column C (size at least seven) and another column D we use the [intersection inequality](lasttwo.md)

    |C ∩ D| + s(C) ≤ |C| + |D| − 10.

## A size-four column through the six is impossible

Suppose D is such a column. Its degree sum is 18, so deleting D leaves a [cubic graph](sixtyfour.md) on fourteen vertices. No full column (size eight) of score two can occur. It would be disjoint from D by the intersection inequality and would give an independent eight-set in a cubic graph of order fourteen.

At most two size-four columns occur since 72−W ≤ 10. Only a second size-four column can give two hits on H, so q ≤ 10. Equality requires this second column through two fives and seven other columns each through one five. Indeed a further hit on the six would need another size-four column or a full column of score two. The seven columns have at most two missing places altogether, and a size-six column cannot contain a five by the cap 24. Thus all seven are large.

Each of these seven meets D in exactly its size minus seven rows, by the intersection inequality and the cubic independence bound. The remaining seven rows are independent in the cubic graph and account for all 21 edges. They form one side of a bipartition. Each connected cubic bipartite component has at least six vertices, so there are at most two components and at most four choices of side. Equal sides would give intersection at least seven, impossible. This contradicts the required seven columns.

## A full column through the six

The six has positive weight, so it occurs in a full column C. It has at most three neighbors in H. Otherwise the four fives are independent and each row of B must meet them by the five-row deletion bound (24 exceeds 23). But a neighbor of the six in B cannot meet any of them by triangle-freeness. Thus at least three rows of B are adjacent to the six. Two full columns through the six would each choose seven of at most ten available fours, giving intersection at least five including the six, above the cap four.

By the [full-column bounds](README.md), W ≥ d(C)+w(C) ≥ 34+30 = 64. Thus at least five columns are large since four full and five of size six give only 62 positions. A size-four column through two fives would leave a cubic graph as above and force C disjoint from it, again impossible. Consequently at least q−9 ≥ 7−e full columns contain two fives. Call these doubles. Since 1 ≤ 7−e ≤ 4, we may select five large columns including C and at least 7−e doubles.

## Reproduction of the finite check

1. Enumerate the 1024 labeled graphs H with the six at label zero. Keep triangle-free graphs satisfying d(U)−e(U) ≤ 7,11,17,20,23 for subsets of sizes one through five respectively. There are 312 labeled graphs and 24 up to permutations fixing zero.
2. For each representative choose an unordered multiset of thirteen independent neighborhoods M in H of size at most four. Require each i to occur d(i)−deg_H(i) times. For each M and four-set U in H require e(U)+|M ∩ U| ≥ 1+1[0 in U], by deletion with the corresponding four. Give repeated masks distinct fixed labels.
3. For each independent triple of H containing zero, join any two rows of B both missing that triple. Otherwise deleting those five rows removes 24 edges. Reject triangles and degree excesses. The surviving multiset counts for e = 3,4,5,6 are respectively 3662, 2394, 892, 116.
4. List independent sets in this partial graph of size seven with score at most one or size eight with score at most two. Start with C through zero. Extend with other candidates avoiding zero, in a fixed order with all doubles first. Enforce the intersection inequality in both directions on each pair. At depth j including C require at least min(j−1,7−e) doubles. This tests every required family in sorted order.
5. For each prefix forbid edges within selected columns. Test existence of a triangle-free completion inside B with final degrees 4−|M|. Choose an unfinished row and try every set of eligible partners filling its remaining degree. Partners must be unfinished nonneighbors with disjoint masks, no common neighbor with the row and no forbidden pair with it. Reject edges among partners. Recurse until complete or all choices fail. Test each longer prefix afresh, allowing different completions.

Count each completable prefix once per multiset, without identifying symmetries of the labeled rows.

| Selected columns | Completable prefixes |
|---:|---:|
| 1 | 99,018 |
| 2 | 365,920 |
| 3 | 386,067 |
| 4 | 115,503 |
| 5 | 0 |

A second search branching on inclusion and exclusion of individual edges agreed for each of the 7,064 inputs. This excludes the required five columns.

The remaining lists are six fives and twelve fours, or one six, five fives, eleven fours and one three. Realizability remains open here.
