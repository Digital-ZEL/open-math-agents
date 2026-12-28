# Every starting sum on side eighteen

An 18 × 18 × 18 cube has 972 axis-parallel lines. To give them the sums **473 through 1444** exactly once takes at least **503 nonzero cells**. We give a cube attaining that minimum. Moving the interval up by one requires another cell. All entries may be signed integers.

## The answer for any interval

Write *a* for the smallest target. Negating all cells takes the interval to one starting at −971 − *a*, preserving the number of nonzero entries. Put *t* = max(*a*, −971 − *a*), so *t* ≥ −485.

> Set *k* = max(0, ⌊(1945 − 2*t*)/27⌋).
>
> The minimum is **max(486, 540 − k)**.

| Selected reflected starts | Minimum | One target interval |
|---|---:|---|
| −485 through 243 | 486 | −485 to 486 |
| 244 through 257 | 487 | 244 to 1215 |
| 460 through 473 | 503 | 473 to 1444 |
| 474 through 486 | 504 | 474 to 1445 |
| 946 through 959 | 539 | 959 to 1930 |
| 960 and above | 540 | 960 to 1931 |

## Why every cube needs at least 486 cells

Write *s* for the number of nonzero cells and *N* = 972 for the number of lines. A cell is visible if it is the only nonzero entry on some line. No cell can be alone on two lines, since their sums would agree. The number *v* of visible cells therefore equals the number of singleton lines.

At most one line can be empty, since two empty lines would both sum to zero. Count nonzero entries along all three axes. Each contributes three times, and every occupied line other than a singleton contributes at least twice.

> **3s ≥ 2(N − 1) − v**, hence **4s ≥ 1942** since *v* ≤ *s*.

Rounding up gives 486. When *t* ≤ 0 this already gives the stated lower bound.

---

# Why shifting the interval costs a cell

Suppose *t* > 0. Every line is occupied, so the count improves to *v* ≥ 2*N* − 3*s*. Remove the singleton lines and all lines through any of the *s* − *v* hidden nonzero cells. At least the following number *r* of lines survive.

> **r ≥ N − v − 3(s − v) ≥ 5N − 9s = 9(540 − s).**

Each surviving line contains at least two visible cells. Their values are positive, distinct singleton targets. Choose two cells on each such line. Each cell occurs at most twice in the selection, because its singleton line was removed.

## Comparing the two ends of the interval

The chosen values total at least twice the sum of the smallest *r* targets. The surviving lines have distinct sums totaling at most the sum of the largest *r* targets. Positivity ensures that omitting additional visible cells can only decrease the total.

For *r* > 0, summing the two progressions gives

> *r*(2*t* + *r* − 1) ≤ *r*(2*t* + 2*N* − *r* − 1)/2,
>
> so **2t + 3r ≤ 2N + 1 = 1945**.

If *s* < 540, then *r* ≥ 9(540 − *s*) > 0. Consequently 27(540 − *s*) ≤ 1945 − 2*t*, proving *s* ≥ 540 − *k*. For *s* ≥ 540 this bound holds automatically.

## The last start with 503 cells

At start 473, a cube using at most 502 cells would leave at least 342 lines. Then 946 + 3 × 342 = 1972 exceeds the limit.

The supplied 503-cell cube has 435 singleton lines and 537 double lines. Its 68 hidden cells consist of 34 ones and 34 twos. Removing the singleton lines and 204 lines through hidden cells leaves 333 lines. They meet the bound exactly.

> **2 × 473 + 3 × 333 = 1945.**

At 474 the same lower estimate of 333 lines gives 1947. Thus 503 cells are impossible there. A second array attains 504.

---

# Constructing and checking the cubes

## Two layouts for 742 reflected starts

Divide each axis into three groups of six. For group indices *i* and *j* on the first two axes, take group −*i* − *j* modulo three on the third. Any two group indices determine the third, so the nine selected blocks partition the lines by their two fixed coordinates.

Place a 54-cell tile in each block. Join cells that share a double line. Initially this gives 27 cycles of length 18. Exchanging selected positions between parallel slices in 84 steps gives one cycle of length 486. Labeling its vertices gives singleton sums at vertices and double sums on edges. The stored arrays use that layout at all 728 nonzero starts from −485 through 243. Zero has its own array.

For starts 244 through 257 replace one tile with a 49-cell tile. After 725 exchanges, removing lines through the four hidden cells and all singleton lines leaves cycles of lengths 469, 4 and 4. The geometry script checks every exchange and all 742 final supports.

## The complete side-eighteen proof

The table contains **1,445 arrays** for reflected starts −485 through 959. Each certificate specifies a line for every target. Distinct targets require distinct lines, so the 972 checked lines exhaust the cube. The verifier also counts the nonzero cells.

One hundred Lean modules check these finite cases. The main theorem combines them with reflection, the lower bounds and the general construction giving 540 cells for every reflected start from 960 onward. Verification requires no search.

## What extends to larger sides

At side 19 set *t* = max(*a*, −1082 − *a*). The same argument gives *r* ≥ 9(602 − *s*) − 3 and 2*t* + 3*r* ≤ 2167 when *t* and *r* are positive. Thus *s* ≥ 602 − max(0, ⌊(2176 − 2*t*)/27⌋) for positive *t*. Forty arrays meet this bound. The minima are **581 at 792–804**, **582 at 805–818** and **583 at 819–831**.

The earlier written odd-factor construction applies to the 27 side-eighteen equality cases from 257 to 959 in steps of 27. For example, factor three at 473 gives **4,527 cells on side 54 at start 4,253**. The general lift is separate from the Lean theorems here.
