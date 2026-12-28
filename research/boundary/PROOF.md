# Every starting sum on sides six to nine

A cube of side nine has 243 axis-parallel lines. To give them the sums 67 through 309 takes **122 nonzero cells**. Shift every required sum up by one and the minimum becomes **123**. The usual counting bound still allows 122. The geometry of the cube rules it out.

We determine the minimum for every integer start on sides 6, 7, 8 and 9. The entries may be any integers, including negative ones. Each sum must occur exactly once.

## The answer

Let *n* be the side, *a* the prescribed first sum and *s* the smallest number of nonzero cells. Put *N* = 3*n*² and *t* = max(*a*, 1 − *N* − *a*). Negating the entire cube exchanges these two starts, so it suffices to work at *t*. Write *M* = ⌈5*n*²/3⌉, and set *b* = 0 for multiples of three and *b* = 3 otherwise.

> For **t ≤ 0**, the answer is **⌊N/2⌋**.
>
> For **t > 0**, put *k* = max(0, ⌊(2(*N* − *t*) + 1 + 3*b*)/27⌋).
> The answer is **max(⌈N/2⌉, M − k)** with two exceptions.
> Add one at **(n, t) = (7, 44)** and **(9, 68)**.

| Side | Minimum at t = 0 | Last t at that minimum | First t at the maximum | Maximum |
|---|---:|---:|---:|---:|
| 6 | 54 | 27 | 96 | 60 |
| 7 | 73 | 0 | 139 | 82 |
| 8 | 96 | 48 | 184 | 107 |
| 9 | 121 | 0 | 231 | 135 |

## Three checks

- Side six at start **68** has *k* = 3, hence needs 57 cells. At **69** it needs 58.
- Side seven at **44** has *k* = 8. The usual formula gives 74. The exception raises the answer to **75**.
- Side nine at **−310** reflects to **68**. Both require 123 cells. The start **149**, beyond the earlier isolated examples, needs 128.

The Lean theorem `NumberCube.orders` proves the four minima together, with no exclusion left as a hypothesis.

---

# Why there are two exceptions

Call a nonzero cell **visible** if it is alone on a line. Its value equals that line’s sum. Distinct line sums forbid a cell from being alone twice and force the visible values to be distinct. Let *v* be the number of visible cells and *s* the support of any candidate cube.

## Counting the occupied positions

At most one line can be empty. The 3*s* incidences between cells and lines therefore number at least 2(*N* − 1) − *v*. Since *v* ≤ *s*, this gives *s* ≥ ⌊*N*/2⌋. When *t* > 0 every line is occupied, giving 3*s* ≥ 2*N* − *v* and *s* ≥ ⌈*N*/2⌉.

For positive *t*, discard the *v* singleton lines and all lines through any of the *s* − *v* hidden cells. The number *r* of remaining lines satisfies

> r ≥ N − 3s + 2v ≥ 5N − 9s.

Each remaining line contains at least two visible cells, all positive. Select two on each. Each visible value occurs at most twice in the selection. Thus twice the sum of the smallest *r* targets is at most the sum of the largest *r* targets. For *r* > 0, summing the progressions gives **2t + 3r ≤ 2N + 1**. Since 9*M* = 5*N* + *b*, taking *s* ≤ *M* − *k* − 1 would give *r* ≥ 9(*k* + 1) − *b* > 0, contradicting this inequality.

## Equality forces an impossible arrangement

For any odd side *n* ≥ 3, write *N* = 2*q* + 9. Take *t* = (*q* + 19)/2 = (*N* + 29)/4. Suppose *s* = *q* + 5, exactly half the lines rounded up. Then *v* ≥ *q* + 3, so *r* ≥ *q*. The sum inequality forces *r* = *q*, and hence *v* = *q* + 3. There are exactly two hidden cells.

All inequalities between the extreme sums are equalities. The chosen cells must use each of the *q* smallest targets twice, and no other cells can occur on the remaining lines since they would add a positive value. Each of the **three other visible cells** must therefore meet a hidden cell on each of its two nonsingleton lines. Distinct points share at most one line, so each meets both hidden cells on different lines.

Such a common neighbor differs from each hidden cell in one coordinate, with the two changes in different directions. The hidden cells therefore differ in two coordinates. There are only **two** ways to change one of those coordinates to the other point’s value. This contradicts the required three neighbors. This proves the exclusion for every odd side of length at least three. Attainment at larger sides remains a separate question.

---

# How to verify attainment

For each side a finite list covers every reflected start from the smallest possible *t* up to an already proved infinite range. This reduces a claim over all integers to concrete arrays plus four previously verified tail results.

| Side | Stored starts, inclusive | Arrays | First start covered by earlier proof |
|---|---|---:|---:|
| 6 | −53 through 68 | 122 | 69 |
| 7 | −73 through 138 | 212 | 139 |
| 8 | −95 through 183 | 279 | 184 |
| 9 | −121 through 149 | 271 | 150 |

The 884 arrays in `side6.json` through `side9.json` record each start followed by pairs of index and value. For a zero-based position (*x*, *y*, *z*) the index is *n*²*x* + *n* · *y* + *z*. Other cells are zero. Sum the *n* entries on every line in each of the three directions. Sorting these 3*n*² integers must give exactly the required interval. Counting nonzero entries must give the answer on page one.

## How the arrays were found

We first placed cells so that lines held one or two cells, or a single line could be empty when zero was a target. On a cycle, each vertex contributes its own value and each edge contributes the sum of its endpoints. Permuting labels preserves the singleton values. Reversing a segment changes only the two edge sums at its ends. These moves made longer cycles useful when short ones failed.

At small positive starts on the odd sides we used a path and two further visible cells. The two hidden cells occupy opposite corners of a square. Both other corners touch both hidden cells, while each path endpoint touches one hidden cell. This realizes the two common neighbors allowed by geometry. The search supplies examples only. The lower bound and the exclusion use no assumption about the search.

## Independent checks

The generator packs each array and a line for each requested sum into integers. Lean decodes them, checks every sum and the support by kernel reduction, then deduces injectivity from equal cardinalities. The tail results use `six_tail`, `tail_minimum` and `nine_tail`. Reflection supplies every negative counterpart.

The Python verifier sums dense cubes directly and tests altered inputs. The [source package](https://github.com/Digital-ZEL/open-math-agents/tree/cube-orders-20261228/research/boundary) includes the full proof, data and replay instructions.

