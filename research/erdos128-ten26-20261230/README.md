# At least 99 edges in a hypothetical order-26 counterexample

Assume a maximal triangle-free graph G on 26 vertices has at least 14 edges on every 13 vertices. Under the prior reductions for [Erdős 128](https://www.erdosproblems.com/128), **G has at least 99 edges**. At equality its degree-seven vertices induce a matching of size three and four isolated vertices. The other sixteen vertices induce a 4-regular graph.

This conditional argument uses the [maximum degree and minimum residual bounds](https://github.com/Digital-ZEL/open-math-agents/pull/92) and the [pivot incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/82). It applies without assuming a decomposition into two particular blocks. The subsequent ten-edge search is separate. Order 26 and the general problem remain open here.

## Degree accounting

Write the edge count as 104−d. A full vertex has degree eight, the maximum. Put f(v) = 8−deg(v), let L be the vertices of positive deficit, m = |L| and b the number of edges inside L. The sum of deficits is 2d.

For a full vertex v write h(v) for the sum of deficits over its neighbors. Those neighbors are independent, so deleting the closed neighborhood removes exactly 64−h(v) edges. The minimum residual edge count over full vertices is 39. The number of edges between the neighborhood and the residual vertices is 56−h(v), at least 51. Hence

    min h = d−1,     d−1 ≤ h(v) ≤ 5,     1 ≤ d ≤ 6.

Sum h over full vertices. Each vertex of L contributes its deficit once per full neighbor. Each edge inside L costs at least two units, giving

    (26−m)(d−1) ≤ Σ_full h ≤ Σ_L f(8−f) − 2b ≤ 14d − 2(2d−m) − 2b.

The last step uses f(f−1) ≥ 2(f−1). Here are the possibilities left by this inequality alone, with b nonnegative and m ≤ 2d.

| d | m | Upper bound on b in the same order |
|---:|---|---|
| 1 | 1, 2 | 0, 1 by simplicity |
| 2 | 2, 3, 4 | 0, 1, 3 |
| 3 | 6 | 1 |
| 4 | 8 | 1 |
| 5 | 9, 10 | 0, 3 |
| 6 | 10, 11, 12 | 0, 3, 7 |

For d = 2 and m ≤ 3, a vertex of deficit f ≥ 2 has at least 9−f−m full neighbors, each contributing at least f−1 above the baseline one. For m = 2 or 3 this exceeds the slack of zero or three respectively. Thus d = 2 requires m = 4.

For d = 6 and m = 12, adding each full vertex to L gives 14(14−b) ≤ 84−2b, impossible for b ≤ 7. For m = 11 add two full vertices. They have at most one edge between them. Averaging their incidences into L gives 15(13−b) ≤ 2(76−2b), impossible for b ≤ 3.

For (d,m) equal to (6,10) or (5,9), equality holds throughout the deficit bound. Thus L is independent, every full vertex has h = d−1 and some vertex of L has deficit two, since equality requires f ≤ 2. Its six neighbors are full and independent, each with at most d−2 neighbors in L. Add any 13−m of them to L. The edge count is at most (13−m)(d−2) = 12 in both cases, a contradiction.

This excludes d = 6 entirely. For 2 ≤ d ≤ 5 all positive deficits are one. For d = 1 the argument allows one deficit of two or two unit deficits.

## Structure at 99 edges

Now d = 5. There are ten vertices in L, all of degree seven. The sixteen full vertices have four or five neighbors in L. Exactly 6−2b have five, since the total is 70−2b. At least ten have four. Among these take an independent triple, which exists in any triangle-free graph on at least six vertices by R(3,3) = 6. Adding it to L gives b+12 ≥ 14.

If b = 2, choose a vertex v incident with exactly one of those two edges. Of its six full neighbors, at least four have four neighbors in L because only two full vertices have five. Take four such neighbors together with L minus v. They are independent and the resulting 13 vertices span 1+4·3 = 13 edges. Thus b = 3 and all full vertices have four neighbors in L, leaving four full neighbors each.

No vertex v in L can meet two or more edges of L. Otherwise it still has at least four full neighbors since b = 3. Four of them with L minus v span at most 1+4·3 edges again. Hence the three edges form a matching.

There is also an exact common-neighbor condition. Let P be the six matching endpoints. Two nonadjacent endpoints v,w share at most two full neighbors. Otherwise take five of the six full neighbors of v including three shared ones. Together with L minus v,w they span at most 1+5·3−3 = 13 edges. Adjacent endpoints share none.

For a full vertex u put t(u) = |N(u) ∩ P|. The sum of t is 36. The twelve nonadjacent pairs in P give

    24 = 2·36−3·16 ≤ Σ_full binom(t(u),2) ≤ 12·2 = 24.

Here binom(t,2) ≥ 2t−3 for integers, with equality only for t = 2 or 3. Thus **each nonadjacent endpoint pair shares exactly two full neighbors**, and precisely four full vertices meet three endpoints while twelve meet two.

## Consequence for the search

Use the [notation of the eleven-edge reduction](https://github.com/Digital-ZEL/open-math-agents/pull/103). At a minimizing full vertex x, choose a full neighbor y maximizing the core edge count. Write A = N(y) ∖ {x}, B = N(x) ∖ {y}, and T for the 17 vertices outside the closed neighborhood of x. The core Z is T minus A. Each b in B gives a column C consisting of its neighbors in T.

The edges split into 39 inside T, eight at x, seven from y into T and the seven column sizes. Thus **the column sizes sum to at least 45**, and at least three columns have size seven, counting repetitions. At equality exactly three have size seven and four have size six by the degree structure above.

## Ten-edge computation using the earlier, weaker bound of 44

We revisited the 143,610 open profiles with ten edges on Z. These are 143,308 earlier cutoffs plus 302 subsequent cutoffs in the [joint column search](https://github.com/Digital-ZEL/open-math-agents/blob/8816187109d8b00763b15b2cd3a6da04eab495a6/research/erdos128-columns26-20261230/README.md). We checked profile identities by core index and ordered load vector back to the original 565,862 ten-edge profiles. The seven neighborhoods in Z of members of A have prescribed row sums totaling 29.

Enumerate the seven supports up to permutation, allowing repeats, with the previous independence and intersection tests. Stop a profile if more than 6,000 internal prefix visits would be needed. For each completed assignment apply the [forced cross-edge and coverage tests](https://github.com/Digital-ZEL/open-math-agents/blob/a7519728ba1e8f53979e9fded6287a357f527dd0/research/erdos128-cross26-20261230/README.md). For every candidate column require that adding x, y and its vertex in B to any ten vertices in T gives at least 14 edges. Test simultaneous coverage, capacity and the corresponding ten-set inequalities for pairs of columns.

**86,147 profiles were exhausted and excluded.** A second traversal without the visit limit split groups of equal prefixes and independently generated maximal independent sets by complement cliques. On the exhausted profiles it reproduced all 1,450 preliminary assignments reaching the marked pair test and their candidate lists. Direct ten-set counts and a separate enumeration of seven-column multisets found no completion among them. The traversals share the previous inputs and reductions. The computation has no end-to-end formal verification.

Every cutoff remains open, even when all assignments visited before the cutoff failed.

| Core edges | Open profiles | Open cores |
|---:|---:|---:|
| 8 | 130,418 | 186 |
| 9 | 179,536 | 390 |
| 10 | 57,463 | 722 |
| Total | 367,417 | 1,298 |
