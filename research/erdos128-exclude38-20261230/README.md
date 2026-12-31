# No 38-edge residual at degree nine

**Order 28 of [Erdős 128](https://www.erdosproblems.com/128) reduces to eleven minimizing cases.** Suppose a maximal triangle-free graph on 28 vertices has at least sixteen edges on every fourteen vertices. If its maximum degree is nine, every degree-nine vertex leaves at least **39 edges** outside its closed neighborhood.

The new step is a counting argument conditional on the [four-fives reduction](https://github.com/Digital-ZEL/open-math-agents/pull/118), which uses finite computations. Together with [the degree restrictions](https://github.com/Digital-ZEL/open-math-agents/pull/105) and [the regular degree-nine exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/113), this gives the following possibilities after saturation.

| Maximum degree | Residual order | Minimum residual edges over full vertices |
|---:|---:|---:|
| 8 | 19 | 44–48 |
| 9 | 18 | 39–44 |

The degree-eight endpoint 48 requires regularity and is subject to the [four-cycle restrictions](https://github.com/Digital-ZEL/open-math-agents/pull/117). Order 28 and the general conjecture remain open here.

## The column intersection bound

Suppose x has degree nine and its residual T has 38 edges on eighteen vertices. For each neighbor y of x call its neighbors in T a column. The nine owners are independent, and each column is independent of size at most eight. Every row (vertex of T) belongs to a column by maximality at its nonedge with x.

Use the following [previous conclusions](https://github.com/Digital-ZEL/open-math-agents/blob/a92b7004756a6b1b1a2c270c5d41583eaba1a359/research/erdos128-four-fives-20261230/README.md). Four rows have degree five in T and the other fourteen have degree four. Call the four rows H and let e count the edges they span. Let q count their total column incidences. Then

    2 ≤ e ≤ 4,     132 ≤ 13q + 12e,     q ≤ 9.

Every column meeting H has size four or eight and meets H once. At least five columns of size eight meet H.

Take a size-eight column C meeting H and any column D of a different owner. Write s = |D| and i = |C ∩ D|. Remove seven rows of C including its five and as many common rows as possible. This removes exactly 5+6·4 = 29 edges of T. The eleven remaining rows together with x and the two owners span

    9 + 2 + 1 + s − min(i,7)

edges. The terms count the remaining edges of T, the links to x, the one remaining link to C's owner and the links to D's owner. Requiring at least sixteen gives

    |C ∩ D| ≤ s−4.

In particular no two such size-eight columns have intersection larger than four, even if equal columns were initially allowed.

## All columns through H have size eight

A size-four column D through H would be disjoint from C. Deleting D leaves fourteen rows with 38−17 = 21 edges. Every twelve of these span at least fifteen edges by adjoining x and D's owner. By averaging the twelve-subsets, every thirteen span at least eighteen edges. Hence the fourteen rows have maximum degree at most three and are cubic by the degree sum. But they contain the independent eight-set C. Its 24 outgoing edges exceed the capacity 18 of the other six vertices.

## The four fives form a cycle

Let h belong to H and have d neighbors within H. A column through h selects seven of the fourteen degree-four rows. The 5−d degree-four neighbors of h are unavailable. Two columns through h intersect in at most three degree-four rows, so their union uses at least eleven of the 9+d available rows.

Thus if d ≤ 1, at most one column contains h. If d = 2 there are at most two. Indeed the complements of the seven-sets within the eleven available rows are four-sets, pairwise disjoint because any two seven-sets cover all eleven. If d = 3 there are at most four columns since h has only four degrees available beyond its five neighbors in T.

With two edges H is a matching or a two-edge path with an isolated vertex, giving q ≤ 5. With three edges H is a path or a star, giving q ≤ 7. Both violate 132 ≤ 13q+12e. Hence H is a four-cycle and q ≥ 7.

## Two columns through one five

Choose h in at least two columns C,D. By the preceding bounds it is in exactly two. Their intersection consists of h and three degree-four rows I. Put X = C minus D and Y = D minus C. Both have size four. The six rows R outside their union consist of the three remaining fives, which induce a path, and the three degree-four neighbors N of h.

Each row of I has all four neighbors in R because C and D are independent. It can meet at most two vertices of the path, so **each row of I meets at least two of N**.

Deleting C leaves exactly 38−33 = 5 edges on Y together with R. The path already uses two, so there are at most three edges from Y to R. Each member of Y has degree four and its only possible neighbors are in X and R. Thus at least thirteen of the sixteen possible edges between X and Y occur.

## Five more columns cannot fit

Take any other column E through H. It contains a different five. Let i,u,v,z count its degree-four rows in I,X,Y,N respectively. Then

    i+u+v+z = 7,    i+u ≤ 4,    i+v ≤ 4,    uv ≤ 3.

The middle inequalities use the column intersection bound, and the last holds because every selected cross pair must be a missing edge. Therefore at least one of u,v is at most one. It follows that i+u+v ≤ 5 and z ≥ 2. As E is independent and each row of I meets at least two of the three rows of N, this forces i = 0.

Now u+v ≤ 4, since each is at most four and their product is at most three. Consequently **E contains all three of N and exactly four of X ∪ Y**.

There are at least q−2 ≥ 5 such columns. Take five. Their four-sets in X ∪ Y meet pairwise in at most one row since they already share N. Let m be the multiplicity of each row of X ∪ Y in those five sets. The eight multiplicities sum to twenty. Counting intersections gives

    10 ≥ Σ binom(m,2) ≥ Σ (2m−3) = 40−24 = 16,

a contradiction. In fact three such four-sets already require at least 3·4−3 = 9 distinct rows by inclusion-exclusion. This proves the claimed exclusion.

## Verification scope

The argument after the four-fives input does not require a new graph enumeration. Lean 4.33.1 checked the numerical implications for the intersection bound, cubic capacity, repeated columns, cycle reduction, missing edges, third-column restrictions and final multiplicity bound. Translation of graph statements into those inequalities, the counting identities and the earlier computer-assisted results are outside that check. This is partial research.
