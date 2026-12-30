# Sparse halves in two linked 13-label blocks

A computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). The argument uses two earlier computational reductions at order 26. It covers the two-block family, leaving arbitrary order-26 graphs and the general conjecture open. No priority claim.

## Result

Let H have vertices modulo 13 and edges at differences ±1 and ±5. Take two disjoint copies and add any set of cross edges that leaves the label graph triangle-free. Then some 13 labels span at most 13 edges.

Replace the labels by nonempty independent groups, with complete bipartite graphs on the label edges. Write q for the **global** mean of all 26 group sizes. If every group has size at least 149q/150, then some floor(N/2) of the N vertices span at most N²/50 edges. Edge deletions preserve this guarantee. The balance hypothesis uses a single mean across both blocks.

## Inputs from earlier work

We use the following implications for a maximal triangle-free graph on 26 vertices in which every 13 vertices span at least 14 edges. A full vertex has degree eight.

* [Minimum residual reduction, research PR 92](https://github.com/Digital-ZEL/open-math-agents/pull/92) ([snapshot](https://github.com/Digital-ZEL/open-math-agents/commit/474d30c5d3e629d51baf34edb5c1fc1e5de0b115)). The graph has maximum degree eight and is nonregular. At every full vertex the graph outside its closed neighborhood has at least 39 edges.
* [Pivot weight bound, research PR 82](https://github.com/Digital-ZEL/open-math-agents/pull/82) ([snapshot](https://github.com/Digital-ZEL/open-math-agents/commit/d499b3267e5496590fe4003994c4365a5005c5b5)). At a full vertex the number W of edges from its open neighborhood to the 17 residual vertices is at least 51.

These are research dependencies. Their earlier computations are not rerun by this package. The new enumeration and witness checks below can be replayed separately.

## Deficits force a short search

Suppose the first assertion fails. Add edges until maximal while keeping triangle-freeness. Each nonadjacent pair inside H already has a common neighbor there. Thus only cross edges can be added. Every row and column of the link matrix is an independent set of H, of size at most four. The checker tests both facts directly.

Write L for the final link count and d = 52−L. A vertex deficit is eight minus its degree, or four minus its cross degree. Each side has deficit sum d. There are 104−d edges in total. Nonregularity gives d ≥ 1.

For a full vertex x let h be the sum of deficits over its neighbors. Those neighbors are independent and their degree sum is 64−h. Removing the closed neighborhood deletes exactly these edges. Hence the residual count is 40−d+h, and W = 56−h. The two inputs give

    d−1 ≤ h ≤ 5,    hence d ≤ 6.

Let m count deficient vertices and b count edges among them. Each full vertex has at least d−1 deficient neighbors **once the deficits are unit**, but we must account for multiplicities before that step. Summing h over full vertices gives the bound below. Each deficient vertex of deficit f sends at most f(8−f) units, reduced by f for each deficient neighbor.

Since f(8−f) ≤ 7f−2(f−1) for every positive integer f and the total deficit is 2d, we have

    (26−m)(d−1) ≤ Σ_full h ≤ 14d−2(2d−m)−2b.

Here 2 ≤ m ≤ 2d, as each side contributes d. We apply three additional observations.

1. If m > 8 then b ≥ 1, since an independent set meets each copy in at most four vertices.
2. If m = 12 then b ≥ 9. Indeed each of the other 14 vertices must send at least 14−b edges into the set, while at most 96−2b edges leave it. If m = 11 then b ≥ 4 by the analogous inequality 15(9−b) ≤ 88−2b.
3. For d = 2 and m < 4, one deficit is two because some side has only one deficient vertex. Its degree is six. At least 6−(m−1) of its neighbors are full and have h ≥ 2 instead of just one. Add that many to the lower bound.

Testing these integer inequalities leaves exactly (d,m) = (1,2), (2,4), (3,6), (4,8), (5,10). In particular all positive deficits are now one. This is the deficit screen in test.py.

## Finite completion

Let R and C be the deficient labels on the two sides. Each has size d. The number b of edges among them is at most

    floor((14d−(26−2d)(d−1))/2).

Choose representatives of d-subsets under the affine maps with multipliers 1,5,8,12 and arbitrary shift modulo 13. These preserve H. Relabel the two sides independently and swap them if necessary. Subtract the edges internal to R and to C from the bound on b. A negative budget rules out that pair.

For each remaining pair, enumerate independent row masks of size three at deficient indices and four elsewhere. At a full index demand at least d−1 deficient neighbors across its internal and cross edges combined. Use the same rule for columns. For each next row, intersect the masks that extend every column prefix to at least one admissible column. Charge all links between R and C against the remaining budget. These are necessary tests, and every full matrix is passed to a direct witness search. The code does not need to require maximality again.

|d|Maximum b|Subset types on one side|Pairs within budget|Completed matrices|
|---|---:|---:|---:|---:|
|1|7|1|1|7,048|
|2|3|3|6|488|
|3|1|7|9|0|
|4|1|19|11|0|
|5|3|30|13|0|

Counts may include equivalent matrices. For every completion, pair.py tries complementary subset sizes k and 13−k in the two blocks in order of proximity to equal sizes. It skips only choices already exceeding the cost limit from internal edges. The checker directly recounts the edges of each returned 13-set. Every completion has a witness. This contradicts the proposed counterexample, and the witness survives removing any edges added during saturation.

For d = 5, audit.py also checks all 36,504 ordered deficient-set pairs within budget without symmetry reduction. It assigns just the full rows, requiring disjoint masks at adjacent indices and a possible completion for each full column. Even these weaker conditions have no solution. This extra check does not independently verify the earlier order-26 inputs.

## Transfer to unequal groups

Let t be the smallest group size, r = q−t and mᵢ = t+hᵢ. Then Σhᵢ = 26r. For the 13-set S found above, select amount

    xᵢ = t·1[i in S] + hᵢ/2.

These amounts respect capacities and sum to N/2. The core costs at most 13t². The mixed term costs at most 104tr since each label has at most eight neighbors. On excess weights hᵢ/2 the cost is at most (13r)²/4 by weighted Mantel, or ordinary Mantel on the excess blow-up followed by scaling. Thus

    13t² + 104tr + (169/4)r² ≤ [26(t+r)]²/50

when 149r ≤ t, equivalent to the balance hypothesis. Transfer mass between fractional counts toward the lower selected neighbor sum until an integer is reached. This cannot increase cost because the linear change is nonpositive and the quadratic change is either zero or minus the squared transfer. Drop a final fractional half if present.

Pair.lean formalizes the last numerical implication and rounding on the expanded simple graph given the displayed cost and mass premises. Give every vertex of group i weight xᵢ/mᵢ. Lean counts both orientations. The order-26 reductions, deficit argument, enumeration and derivation of the fractional cost are separate.

## Replay

Use Python 3.10+ with assertions enabled. No external packages are needed for the new finite checks.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B audit.py
    python3 -B pair.py < example.json

The input consists of two lists of 13 positive integer group sizes and 13 integer row masks, with bit j indicating column j. The example has 47 link edges and meets the balance limit exactly. It returns 1,950 of 3,900 vertices with 294,424 edges against a limit of 304,200. Outside the balance range a checked witness may still succeed. Failure of the bound does not imply a counterexample.

With Lean 4.33.1 and Mathlib available use

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Pair.olean Pair.lean
    leanchecker -v Pair
