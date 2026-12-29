# Two fewer edge counts at degree eight

**Result.** In a maximal triangle-free counterexample to [Erdős 128](https://www.erdosproblems.com/128) on 26 vertices with maximum degree eight, removing a degree-eight vertex and its neighborhood leaves at least **36 edges**. The proof excludes 34 and 35 by counting. It does not enumerate the residual graphs.

Together with the [previous cut and weight checks](https://github.com/Digital-ZEL/open-math-agents/pull/69), this leaves the following necessary ranges for a maximal counterexample. Neither range asserts existence.

| Maximum degree | Residual vertices | Residual edges |
|---:|---:|---:|
| 8 | 17 | 36–44 |
| 9 | 16 | 30–42 |

**Setup.** Assume every thirteen vertices span at least fourteen edges. Let v have degree eight, let A be its independent neighborhood and let T be the remaining seventeen vertices. Write M for the number of edges of T. Degrees below are internal to T unless explicitly stated otherwise. For each u in A the column Cᵤ is its set of neighbors in T. Each column is independent and has size at most seven. For i in T let wᵢ count the columns containing i. Maximality on the missing edge vi gives wᵢ ≥ 1.

For each five-set F in T we have Σ wᵢ + e(F) ≥ 14 by adjoining A. There are at most eight weights at most two. Otherwise choose four independent vertices among nine such vertices using R(3,4) ≤ 9. Each other one must see all four, forcing an independent five-set of cost at most ten. If at least five weights are at most two, at most two of them equal one, since five vertices span at most six edges by Mantel’s theorem. With fewer than five, their total deficit from three is at most eight. In either case

    Σ min(3,wᵢ) ≥ 3·17 − 10 = 41.

This inequality also holds if we replace the truncated weights by the full weights on any subset of T.

## What an independent column can remove

Adjoining v shows that every twelve vertices in T span at least fourteen edges. As proved in the previous reduction, the floors at sizes 13 through 17 are 17, 20, 25, 30 and 34. To recall the two improvements over ordinary averaging, 24 edges on fifteen vertices would force maximum degree four and at least three vertices of degree four. Deleting two nonadjacent ones contradicts the floor of 17. At sixteen vertices, 29 edges would force at least ten vertices of degree four and none higher. Delete four independent such vertices to contradict the twelve-set floor.

**If M = 34**, every degree is four, by the sixteen-set bound and the degree sum. Some column has size at least six since the eight sizes sum to at least 41. Delete six of its vertices from T. The eleven remaining vertices span 34−24 = 10 edges. Adjoin v and the column owner u. This adds the edge vu and at most one other edge, a contradiction.

**Suppose M = 35.** Now every degree is at most five. Let a column have size s and degree sum m. If s ≤ 6, then every eleven vertices of T outside the column span at least thirteen edges. Adjoining v and u adds just one edge. From thirteen on eleven vertices the deletion rule Bⱼ ≥ ⌈jBⱼ₋₁/(j−2)⌉ gives floors 16, 19, 23, 27, 31 and 36 at sizes 12 through 17. Since deleting the column removes exactly m edges, this yields

    m ≤ 4s for s ≤ 4,     m ≤ 19 for s = 5,     m ≤ 22 for s = 6.

For s = 7, remove the six vertices of largest degree in the column. Adjoining v and u adds two edges. The six degrees sum to at most 35 + 2 − 14 = 23. In particular the smallest of the seven is at most three, and m ≤ 26. If the column contains a degree-one or degree-two vertex, the corresponding upper bound on m is 24 or 25.

## How many vertices can have degree five?

Let H be the set of vertices of degree five and h its size. Every four in H span at least two edges. Deleting them must leave at least seventeen edges on thirteen vertices, and removes twenty minus their internal edges. Thus h ≤ 6. Otherwise take an independent triple among seven using R(3,3) ≤ 6. Each of the other four needs at least two neighbors in the triple, making these four independent, impossible.

The degree sum of 70 gives

    Σ (4−deg(i)) over vertices below degree four = h−2.

Write B = Σ wᵢ over H. Always B ≥ h. If h = 5 then B ≥ 8 by the five-set condition and Mantel’s theorem. If h = 6, summing this bound on its six five-sets gives 5B ≥ 48, so B ≥ 10.

Deleting an independent triple in H leaves fourteen vertices with twenty edges and maximum degree at most three, by the thirteen-set floor. Every remaining vertex of degree four in T therefore sees the triple, and every remaining member of H sees it at least twice.

**There are no isolates in T.** An isolate would use four units of deficit, forcing h = 6 and ten vertices of degree four. An independent triple in H would send at least 10 + 2·3 = 16 edges out of its fifteen available.

**If T has a leaf**, there is exactly one, and h is five or six. When h = 5 the other eleven vertices outside H and the leaf have degree four. If B = 8 then H has six edges, so is the complete bipartite graph with parts three and two by equality in Mantel’s theorem. Its independent part of size three has only nine edges available outside H, too few for those eleven vertices. Hence B ≥ 9.

When h = 6 and there is a leaf, there are nine vertices of degree four and one of degree three. An independent triple in H must send exactly six edges to the other three in H and nine to the degree-four vertices. Those other three each see two in the triple and are independent. Thus H is 2-regular, since every triple member has at least two neighbors across by the four-set condition. Each five in H spans four edges. Summing their weight bounds gives 5B ≥ 60, hence B ≥ 12.

## Four column inequalities finish the proof

Let X, Y and Z count vertices of degrees one, two and three. Then 3X+2Y+Z = h−2 ≤ 4. Inside a single column let x,y,z,a,b count the vertices of degrees one through five in order. Write P for the total of a over the eight columns. The total of b is B. The truncated weight bound gives

    P+B ≥ 41−3(X+Y+Z).

The totals of x,y,z are at most 7X, 6Y, 5Z. For one column put L = a+2b = m−3s+2x+y. From the bounds on m, we have m−3s ≤ 4 for s ≤ 6 and ≤ 5 for s = 7. At size seven, a degree-two vertex lowers five to four, and a degree-one vertex lowers it to three.

**X = Y = 0.** Now b ≤ z, since m ≤ 4s. If s = 7 then b ≤ z−2. In both cases 2L+b ≤ 8+z, using L ≤ 4 at sizes through six. Summation gives 2(P+B)+3B ≤ 64+5Z. But Z = h−2. For h = 2,3,4,5,6 the lower bounds on the left are 88, 85, 82, 88, 88 respectively, exceeding the corresponding upper bounds 64, 69, 74, 79, 84.

**X = 0 and Y = 1.** Then L ≤ 5 even at size seven. Thus P+2B ≤ 40. For h = 4,5,6 we have Z = h−4, giving lower bounds 42, 43, 42.

**X = 0 and Y = 2.** Then Z = 0 and h = 6. At size seven there must be a degree-two vertex, since the smallest degree is at most three. Thus L ≤ 4+y at all sizes. Summation gives P+2B ≤ 32+12 = 44, whereas P+2B ≥ 35+10 = 45.

**X = 1.** Then Y = 0 and Z ≤ 1. A size-seven column cannot miss the leaf, since even one three and six fours have sum 27. Hence L ≤ 4+2x at all sizes. Thus P+2B ≤ 32+14 = 46. For h = 5 the lower bound is 38+9 = 47, and for h = 6 it is 35+12 = 47. This exhausts the possibilities and proves M ≥ 36.

## Verification and scope

ColumnBounds.lean uses Lean 4.33.1 and Std. Its theorems regular34 and residual35 verify the arithmetic contradictions from explicit inequalities. In particular residual35 takes a list of eight columns, derives the four local inequalities and sums them. The derivation of its graph hypotheses, including the deficit, leaf and isolate arguments, is given in the written proof. There is no end-to-end Lean theorem for the graph statement.

The column_bounds function applies the deletion argument at other even orders. Put k = n/2−2 and b = ⌊n²/50⌋+1. For a column of size c in a t-vertex residual graph, let r = min(c,t−k). If r = c, every k-set outside the column must span at least b−1 edges. Apply deletion_floors to that floor at order t−c. If r < c, delete the r largest degrees. Exactly k vertices remain and adjoining the pivot and column owner adds 1+c−r edges. In either case compare the sum of the r largest degrees with the allowed removal. The tool uses the stronger independent-deletion floors when available. Passing a column test is only a necessary condition.

From this directory, run the following checks.

```bash
sha256sum -c SHA256SUMS
lean ColumnBounds.lean
python3 -B -m unittest discover -v
python3 -B half_ranges.py
python3 -B -c 'from column_bounds import column_bounds
print(column_bounds(26,8,35,[3,4,4,4,4,4,4]))'
```

The example is excluded because the six largest degrees sum to 24 against a cap of 23. The tests independently enumerate column degree multisets, compare the largest-degree calculation with direct subset selection and replay the range regressions.

The preceding maximum-cut and weight exclusions rely on external computations. The order-26 problem and the [general conjecture](https://www.erdosproblems.com/128) remain open here. This research note makes no priority or prize claim.
