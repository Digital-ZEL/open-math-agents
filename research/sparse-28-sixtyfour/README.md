# Sixty-four incidences at order 28

**Theorem.** Let G be a maximal triangle-free graph on 28 vertices with maximum degree nine. Suppose that every fourteen vertices span at least sixteen edges. At every degree-nine vertex x, at least **64 edges** join its neighborhood to the eighteen vertices outside its closed neighborhood. Every such x has a degree-nine neighbor.

Call a vertex of degree nine full. Its residual is the graph left after removing it and its neighbors. Write m for the number of residual edges and E for the number of edges in G. The incidence theorem gives **E ≥ m + 73** at every full vertex. With the marked-edge searches below and [PR 149](https://github.com/Digital-ZEL/open-math-agents/pull/149), it also gives **m ≤ 47**, improving 50.

| Minimum residual | Necessary totals E | Previous totals |
|---:|---:|---:|
| 40 | 114–121 | 114–121 |
| 41 | 114–122 | 112–122 |
| 42 | 115–122 | 113–122 |
| 43 | 116–122 | 114–122 |

The first row includes [the separate exclusion at 113](https://github.com/Digital-ZEL/open-math-agents/blob/9e6680a248d2312fe2451b5f13beff6eca6b9fa7/research/erdos128-high39-20261230/exclude113.md). At 122 edges and minimum 43, at least six vertices must have degree below nine. All four minimizing rows at this degree and the four at degree eight remain open.

This is a computer-assisted partial result on [Erdős 128](https://www.erdosproblems.com/128). Maximality means every nonedge has a common neighbor. Adding edges to saturation preserves the assumed lower bound on halves. Degree restrictions here refer to the saturated graph. There is no prize claim.

## Rows, owners and a small deficit bound

Fix a full vertex x. Its nine neighbors are independent and will be called owners. The eighteen residual vertices are rows. An owner gives an independent column of at most eight rows. The weight w of a row is the number of its owners, positive by maximality at x. Let W be the total weight. For a row set J put f(J) = w(J) + e(J), where e counts edges inside J. Adjoining all nine owners gives f ≥ 16 on every five rows. By Mantel their weights sum to at least ten.

Let L be the k rows of weight below four. Put D = Σ over L of (4−w). We recheck **D ≤ 12**, a bound from [PR 99](https://github.com/Digital-ZEL/open-math-agents/pull/99). There is no independent five in L, so its maximum degree is at most four. For k ≤ 4 use D ≤ 3k. For k = 5 or 6 each five contributes at most ten to D, giving D ≤ 2k by averaging.

For 7 ≤ k ≤ 12 start each row at weight three. To violate the bound one could lower the weights by exactly 13−k units, at most two per row, raising any further decreases back toward three. On every five-set the decreases must sum to at most its edge count minus one. At size thirteen test just one decrease. No assignment passes. Thirteen rows all of weight three would need 39 hits, but nine independent columns can supply at most 36 light hits. This excludes every larger L by restriction.

## Rebuilding the graph lists

Starting with the empty graph, add one vertex with every independent earlier neighborhood. To avoid duplicates identify graphs only by explicit adjacency-preserving bijections. The 163,707 extensions at order ten give precisely the supplied 12,172 graphs up to isomorphism. The catalogue is shared with [PR 149](https://github.com/Digital-ZEL/open-math-agents/pull/149).

For the deficit test, pad graphs of order below ten with isolates to use this catalogue, then remove the padding. For larger orders add every independent neighborhood preserving the degree cap four. Stop a branch on an independent five. At each size try the weight decreases in increasing order of the selected row indices and stop on a five-set budget violation.

| Order | Visited | No independent five | Violating assignments |
|---:|---:|---:|---:|
| 7 | 100 | 71 | 0 |
| 8 | 357 | 179 | 0 |
| 9 | 1,444 | 290 | 0 |
| 10 | 7,483 | 313 | 0 |
| 11 | 16,656 | 1,045 | 0 |
| 12 | 38,639 | 692 | 0 |
| 13 | 9,038 | 42 | 0 |

Counts above ten include repeated isomorphic extensions. Every possible graph occurs up to relabeling because deleting the last vertex preserves the degree and independence restrictions.

Write X for total excess above four. Since W = 72−D+X, it remains to exclude W from 60 through 63. In this range X ≤ 3. Enumerate sorted lists of eighteen positive weights with the stated sum, D ≤ 12 and cheapest five totaling at least ten. Counting by deficits and by nondecreasing words gives identical lists.

## Costs of extending a seed

Assume W ≤ 63. For a k-row seed J of value p = f(J), an outside row i costs c(i) = w(i) + deg_J(i) to add. The degree bound gives

    Σ c(i) ≤ W + 9k − 2p.

Extending a four-set in fourteen ways gives 14·16 ≤ 14p + W + 36 − 2p, hence p ≥ 11. Extending a triple gives 15·11 ≤ 15p + W + 27 − 2p, hence p ≥ 6.

**Two ones must be adjacent.** Otherwise their pair has p = 2. The sixteen costs are at least four with sum at most 77. If a are four and b are five, then 4a + 5b + 6(16−a−b) ≤ 77. Thus a ≥ 3.

Every triple of fours must span at least two edges, since the initial two rows contribute only two. Five fours would require at least seven edges on five vertices by summing over triples, contradicting Mantel. Thus a ≤ 4, so b ≥ 11.

Take two nonadjacent fours, which exist by triangle-freeness. Every five must see at least one of the pair. Each member has already spent four degree units on owners and the seed, and sees another four by the triple test. The two can supply at most eight links to fives, a contradiction.

These bounds use only W and the maximum degree. In particular they apply without specifying m. This allows one search to handle all residual edge counts. The fixed-residual column and prefix arguments in [PR 123](https://github.com/Digital-ZEL/open-math-agents/pull/123) motivate the next steps.

## How much can two columns share?

A type is the multiset of weights in a column. Its cheapest three, four, five and six entries, when present, must total at least 6, 11, 16 and 22. For six rows omit their common owner and take all eight others. Let S be the total weight of the column, and h its largest intersection size with another column.

For a column of size seven, using seven other owners gives h ≤ S−23. At size eight omit the owner and a column meeting it h times. Drop a row of largest weight M. At most one of the h hits can be refunded. Thus h ≤ S−22−M.

At size eight let j be the second largest intersection. Use all eight rows and the six owners left after omitting the common owner and the two largest intersections. Also sum intersections over all other owners. This gives

    h+j ≤ S−24,      S−8 ≤ h+7j,      j ≤ h.

For S = 30 this forces h ≤ 3. As a cap take the largest h between zero and the column size meeting the stated bounds for some nonnegative j. Use the column size alone below seven. A pair of columns also shares at most the sum of the smaller multiplicities at each weight.

**Initial test.** Nine types must supply exactly v times the number of rows of weight v in positions of that weight. Choose types with repetition in sorted order. The preliminary Python test may ignore the two-largest condition and charges hits to the largest weights first when testing the seven cheapest. This maximizes their adjusted sum by minimizing the omitted maximum. A second enumeration by least outstanding weight checks feasibility independently. The two tests agree on these lists.

## The light graph and its extensions

On lists admitting nine types, build the graph on L by adding each row in weight order with every independent earlier neighborhood. Keep maximum degree four, the bounds on f for sizes three through five and the rule on two ones. A second calculation takes graphs from the padded catalogue and permutes the weights. All lists reaching this step have at most nine light rows.

For each of the N rows of weight four its neighbors in L form an independent mask of size at most five. Every mask must hit each triple of value six and each four-set of value eleven. An empty mask family excludes a graph. For any S in L, its available degree toward new rows is at most

    R(S) = Σ over i in S of (9 − w(i) − deg_L(i)).

Require R(S) to be at least N times the minimum mask intersection with S. There is a further test when that minimum is zero and R(S) < N.

If a triple J has value seven, the outside rows of cost four at J form a clique, since a nonadjacent pair would give value fifteen on five rows. There are at most two. If a of them already lie in L, at most 2−a weight-four rows can miss J. Whenever every mask hitting J also hits S, require R(S) ≥ N−2+a.

These are necessary tests. The two graph calculations agree on existence after the tests and on the least number p of edges in L for each surviving list. Their graph counts can differ because one uses labels and the other permutes weights on representatives.

## Counting intersections across columns

Rebuild all type multisets for each surviving list using the intersection caps. A length-s column of weight sum S has exactly S−s hits in the other eight columns combined. The sum of its eight pairwise upper bounds must reach this number.

For each subfamily of columns of length at least seven, and also for the entire family, compare the sum of pairwise upper bounds with the following lower bound. If n rows of one weight make qn+r appearances in the subfamily, 0 ≤ r < n, their total contribution is at least

    n q(q−1)/2 + rq.

Indeed a row appearing t times contributes t(t−1)/2, and moving one appearance from a larger to a smaller count decreases the sum when the gap is at least two. Add the bounds over the weights.

| W | Lists | Admit types | Pass light test | Multisets | Local test | Retained |
|---:|---:|---:|---:|---:|---:|---:|
| 60 | 13 | 6 | 0 | 0 | 0 | 0 |
| 61 | 25 | 15 | 1 | 57 | 22 | 0 |
| 62 | 52 | 36 | 6 | 3,756 | 1,080 | 65 |
| 63 | 89 | 64 | 17 | 249,677 | 142,100 | 70,754 |

Two implementations agree on every normalized multiset and each count. One builds increasing columns by entry and the other chooses multiplicities in each weight class. This leaves 70,819 multisets.

## A lower bound inside the other rows

Let U be the rows of weight at least four. Every thirteen residual rows span at least sixteen edges, by adjoining x. Averaging deletions gives floors nineteen and twenty-two on fourteen and fifteen rows. Thus when L has size k = 3, 4 or 5, the corresponding lower bounds on e(U) are 22, 19 and 16.

For k ≥ 6, write l = e(L), h for the links from L to U and b = e(U). Choose k−5 random rows of L to join U. Each resulting thirteen-set spans at least sixteen edges, so

    16 ≤ b + (k−5)h/k + (k−5)(k−6)l / (k(k−1)).

Since h ≤ 9k − w(L) − 2l, substitution gives a negative coefficient for l on the right. Use its verified lower bound p from the light graph test and round the resulting lower bound on b up.

A row's support is the set of columns containing it. Adjacent rows have disjoint supports. After exposing j columns a possible edge in U requires disjoint partial supports. The two rows' remaining demands must also sum to at most 9−j. Require at least the calculated lower bound on b such pairs. This is an upper bound on available edges, even if the possible pairs cannot all coexist.

## Restoring the light rows

Order columns by decreasing number of U entries, then increasing cap clipped to that number, then decreasing counts at weights four through seven in lexicographic order. Keep all nine positions. Within each equal-weight class of U, rows with identical exposed prefixes are interchangeable. Try every number in each class to receive the next entry, subject to the column counts, row demands, intersection caps and disjoint-pair test.

One search takes initial segments of labeled rows within the tied classes. The other stores only multiplicities of identical histories. Equivalent U column descriptions can share a traversal. Restore each original list of caps and light multiplicities before completing the rows. Ties in the column order may be fixed arbitrarily because every possible U assignment for that order is tried.

The first program adds each remaining row as a support of the given weight, sorted within equal weights. The other continues column by column on the light rows, splitting equal histories. Both enforce all multiplicities and the remaining intersection capacities.

| W | Retained | Distinct U descriptions | Through all nine positions | Complete |
|---:|---:|---:|---:|---:|
| 62 | 65 | 55 | 0 | 0 |
| 63 | 70,754 | 27,397 | 111,858 | 0 |

Paths count once per original multiset. They agree at every depth. No complete incidence matrix survives, proving W ≥ 64. Since 9·7 < 64, at least one owner is full. Also

    E = 9 + m + W,      2m + W ≤ 162.

In particular m ≤ 49 before the following improvements.

## Two high edge totals

Put q(v) = 9−deg(v). For a full vertex v let s(v) be the sum of q on its neighbors, so W(v) = 72−s(v) and m(v) = E−81+s(v). We now know s ≤ 8. For a full edge the two neighborhoods are disjoint, so the two s values sum to at most the total deficit Q = 252−2E.

**At 122 edges** Q = 8. By [PR 149](https://github.com/Digital-ZEL/open-math-agents/pull/149), every full weight s is at most five and the maximum sum over full edges is at least four. Mark an edge yx attaining the maximum sum, with r = s(y) ≥ k = s(x). Sums eight or seven require (5,3), (4,4), (5,2) or (4,3). We exclude the first three. Hence the maximum is **four through seven**, with seven possible only at (4,3). Every full vertex of weight five has all its full neighbors of weight at most one.

**At 121 edges** Q = 10. If some full vertex has s = 8, choose it as y and take a full neighbor x maximizing s(x). This gives (8,2), (8,1) or (8,0). We exclude all three, giving s ≤ 7.

In both selections, all full neighbors of y have weight at most k and every full vertex has weight at most r+k. These are the only extremality conditions used below. For the 122-edge case, each full vertex has a full neighbor and so is covered by the maximum-sum bound.

## The marked-edge calculation

Let A and B be the independent eight-sets at y and x after removing the other endpoint. The ten vertices Z outside these sets and the endpoints have deficit z = Q−r−k, between zero and two. Put e = e(Z), b = E−81, and let C count A-to-B edges. Summing degrees gives

    e(A,Z) = b+k−e,      e(B,Z) = b+r−e,
    64−C = b+Q−z−e.

Any eight on one side and six on the other must span sixteen edges. The six smallest cross degrees thus sum to at least sixteen, and each of the largest two is at least three. Thus C ≥ 22 and the six largest missing counts on either side total at most 32.

We use the [marked-edge procedure of PR 149](https://github.com/Digital-ZEL/open-math-agents/blob/015bab842c2decd590c9146cf0b2f77e7c244d76/research/sparse-28-threshold/README.md). For clarity, enumerate every triangle-free core on Z, every distribution of z and each split of 9−deg_Z(i)−q(i) into positive loads on A and B. Positivity follows from maximality at the missing links to x and y. For any subset U of Z of size at least five take x, U and the j = 13−|U| cheapest columns of A. Their fees must total at least t = max(0,16−e(U)), so the load is at least t+(8−j)⌈t/j⌉. Use y on the other side.

## From loads to attachments

If a row has loads a and c and belongs to no independent set in Z larger than h, each A column it meets misses at least c opposite columns but hits at most h rows. Its deficit is the difference of missing and hit counts. Thus a·max(0,c−h) ≤ r, and conversely on B. The a-th largest missing count must reach c. Bound its rank using the common missing total and largest-six constraint. If q(i) > k every A column hit by i must be deficient by the weight bound at neighbors of y.

Each row forbids the rectangle formed by its two masks. Exactly the cross pairs in the union of these rectangles are absent by maximality. Adjacent rows have disjoint masks on each side. At each partial attachment bound the final deficit below by missing pairs already forced minus the largest possible independent support, also charging any mandatory deficiency. Test the total budgets, missing counts and common-neighbor requirements. Check the eight-plus-six test at every full edge on completion.

Rows interchangeable by a transposition in Z may be sorted by deficit and then left load. Columns with equal histories can be permuted separately on each side. The equal-budget case (4,4) also allows side exchange with the row order restored. An independent count before exchange has 10,424,520 profiles including 1,590 fixed profiles. Keeping one per orbit gives 5,213,055. Equal load words still require all their attachments.

One traversal updates rectangles and the other recomputes missing pairs from supports. A third counts load profiles by reducing larger subset inequalities to their complements. They agree on every core after exchange, and both attachment traversals agree on visits.

## Consequences of the six searches

| E | Mark | Cores with profiles | Profiles | Visits per traversal | Survivors |
|---:|---:|---:|---:|---:|---:|
| 122 | (5,3) | 6,841 | 3,306,169 | 1,958,883,688 | 0 |
| 122 | (4,4) | 8,818 | 5,213,055 | 2,603,506,277 | 0 |
| 122 | (5,2) | 4,696 | 9,376,615 | 2,976,352,707 | 0 |
| 121 | (8,2) | 2,611 | 94,971 | 96,694,738 | 0 |
| 121 | (8,1) | 1,323 | 155,313 | 46,937,208 | 0 |
| 121 | (8,0) | 436 | 122,075 | 9,233,521 | 0 |

This accounts for **18,268,198 profiles**. There are 12,172 cores per case, including those with zero profiles.

Every full residual has at most **47 edges**. For E ≤ 120 use m ≤ E−73. At 121 use m = 40+s with s ≤ 7. At 122 use m = 41+s with s ≤ 5. Larger totals are excluded by PR 149.

At 122 edges each full edge now has at least one unit of deficit outside the two neighborhoods. One maximizing the sum has between one and four units outside. The case (4,3) remains open. If the minimum residual is 43, every full weight is at least two. Then weight five is impossible since every full vertex has a full neighbor. Each individual deficit is at most four as well. Indeed if there are f deficient vertices, then for each of them q+f ≤ 9 and its degree is at least f.

## Five deficient vertices at minimum 43

Continue at E = 122 with minimum residual 43. By the [small-cover calculation](https://github.com/Digital-ZEL/open-math-agents/blob/015bab842c2decd590c9146cf0b2f77e7c244d76/research/sparse-28-threshold/README.md), f ≥ 5. At equality the five deficits are 1,1,2,2,2 with b = 0, 1 or 3 edges among these five vertices. Call the ones a,b′ and the doubles d₁,d₂,d₃. A full vertex has an independent support of deficient neighbors of weight two through four.

Let x,y,z,u respectively count supports consisting of both ones alone, both ones and a double, two doubles, or one of each. Every other support is one double. Let h count edges between ones and doubles, s edges among doubles and i the edge indicator between ones. Count the occurrences of ones and then the excess of total support size over the 23 full vertices.

    2x+2y+u = 16−h−2i,
    x+2y+u+z = 14−2(h+s+i),
    x = 2+h+2s+z.

Thus the ones share a neighbor and i = 0. A one linked to j doubles has at least 3−j−s doubles neither adjacent to it nor sharing a deficient neighbor with it. Each needs a separate full support through this one, outside the x supports. Hence 8−j−x ≥ 3−j−s and **x ≤ 5+s**. If j = 0 the sharper bound x ≤ 5 holds.

## The three possibilities for b

**One edge.** If h = 1, every pair of doubles needs a shared support, so z ≥ 3 and x ≥ 6, impossible. If s = 1, the other two pairs of doubles need supports, so z ≥ 2 and x ≥ 6, again impossible.

**No edges.** Now z ≥ 3, forcing x = 5 and z = 3. Each pair of doubles occurs once. No support with both ones and a double is possible. Together with the complementary pair of doubles this would give two full vertices without a common deficient or full neighbor. Their forced edge would have weight sum eight. Thus y = 0 and u = 6.

Take the five vertices counted by x, the six counted by u, and all three doubles. Only the six links to doubles and edges among the u vertices can occur. Each one-double combination occurs exactly once by maximality, so a u vertex has only two disjoint choices among the other five. This gives at most twelve edges on fourteen vertices.

**Three edges.** Here h+s = 3, so x = 5+s+z forces z = 0. Every pair of doubles needs adjacency or a common deficient neighbor. If s > 0 each one must hit a double, hence s = 1 and h = 2. Each one hits exactly one double. To attain x = 6 it must reach another through the sole double edge. Both therefore hit its endpoints, leaving the third double isolated, impossible.

Thus s = 0 and a single one, say a, sees all three doubles. Indeed three links must cover all three pairs by common neighbors. This leaves the star treated next.

## A graph on fifteen vertices

There are five full vertices with support {a,b′} and three with supports {b′,dᵢ}, one per double. This follows by counting the remaining degrees of a and b′ and applying maximality at b′,dᵢ. These eight vertices form an independent set H. The fifteen other full vertices form groups Bᵢ of five, each with singleton support {dᵢ}. Put B = B₁ ∪ B₂ ∪ B₃.

Each vertex of H has seven neighbors in B. For v in B let t(v) be its number of neighbors in H, so its degree in B is 8−t(v) and the t values sum to 56. Adjoining any three rows J of B to H and the three doubles gives

    Σ over J of t(v) + e(J) ≥ 10.

In particular an independent triple needs total at least ten. Each Bᵢ is independent. Its three cheapest values total at least ten and its fourth and fifth are at least four. The group sum is therefore at least eighteen and at most twenty. Its four cheapest total at least fourteen, so t ≤ 6.

Adjacent rows have disjoint H neighborhoods. A row of value five would have three independent neighbors in B, each of value at most three, impossible.

## The rows of value four

A row of value six would have two nonadjacent neighbors of value at most two. Its own group totals twenty, so both other groups total eighteen. In a group totaling eighteen the only list with an entry at most two is 2,4,4,4,4. Thus the two neighbors are in different groups. Add a four from the group of one of them. This triple has total eight and at most one edge, impossible.

Now t ≤ 4 so t ≥ 2 by the triple test in each group. Two twos would leave thirteen fours by the total 56. Each four would need an edge to at least one two by the triple inequality, but the twos supply at most twelve. Hence the values below four are either **2,3,3** or **3,3,3,3**.

Each four has four independent neighbors in B, of whom at least two are fours. Adjacent fours have complementary H neighborhoods. Conversely two fours with complementary neighborhoods must be in different groups. Two rows in Bᵢ both miss the member of H with support {b′,dᵢ}. The complementary pair cannot have a common neighbor in B, since all rows meet H, nor in H or among the deficient vertices. Maximality forces the edge.

Consequently the fours split into pairs of complementary classes, each class having two through four vertices. There are two or three such pairs.

## Finishing the star

Order the two sizes in each pair and then sort the pairs. Keep the rows of value below four labeled in increasing order of value. Describe each vertex of H by a binary word choosing one class in every complementary pair, followed by a bit for each small row. A word must give seven neighbors counting class multiplicities. Try eight such words in nondecreasing order, with four hits per class and the prescribed hits on the small rows. Reject repeated classes across distinct pairs.

A row needs 8−t other rows with disjoint H neighborhoods, even allowing all groups as possible neighbors. The column construction and a separate traversal that places entire rows agree.

| Small rows | Size lists | Word multisets | Meet degree bounds | Survive |
|---:|---:|---:|---:|---:|
| 2,3,3 | 6 | 7,329 | 8 | 0 |
| 3,3,3,3 | 3 | 4,844 | 0 | 0 |

In each of the eight remaining assignments, both threes have at most three possible neighbors of value four. To reach degree five in B, each needs both other small rows, forcing a triangle.

This proves **f ≥ 6** at 122 edges and minimum 43. In the previous deficient-cut table the counts at minima 41, 42, 43 become 55, 47, 30, respectively. These 132 cuts are necessary cases only.

## A restriction on the next case

At minimum 43, if f = 6 then the deficits are either four ones and two twos, or five ones and a three. The latter pattern requires **at most two edges among the deficient vertices**.

Indeed let b count these edges and h count those touching the triple point. The 22 full supports have total size 46−2b. Charge each support S twice its excess size |S|−1 minus the number of ones in S. The charge is nonnegative since no one can appear alone. The ones occur 40−2b+h times, leaving total charge 8−2b−h.

Every support joining a one to the triple point consists of exactly those two vertices and costs one. Of the five ones, only h are adjacent to the triple point, and at most b−h more share a deficient neighbor with it. Thus the budget must cover at least 5−b such supports. This yields b+h ≤ 3. If h is positive then b ≤ 2. If h is zero all five supports are required, giving b ≤ 1.

This narrows the deficit lists within the seven remaining six-vertex cuts. It does not remove any further pair of counts from the table.

See the [replay guide](FORMAT.md) for the computations and controls. Lean 4.33.1 checked 26 supporting results on Linux and macOS. Graph reductions, symmetry and exhaustive search completeness are external to Lean. Neither order 28 nor the general conjecture is settled.
