# Every starting sum on side seventeen

A 17 × 17 × 17 cube has 867 axis-parallel lines. Giving them the sums **615 through 1481** exactly once requires **463 nonzero cells**. Shifting the interval up by one raises the minimum to 464. Entries may be any signed integers.

## The exact answer

Let *a* be the first target. Negating every cell replaces *a* by −866 − *a* while preserving support. Work with the larger start *t* = max(*a*, −866 − *a*). Set *k* = max(0, ⌊(1744 − 2*t*)/27⌋).

> For **t ≤ 0**, the minimum is **433**. At **t = 224**, it is **435**.
>
> For every other positive *t*, the minimum is **max(434, 482 − k)**.

| Selected reflected starts | Minimum | Example interval |
|---|---:|---|
| −433 through 0 | 433 | −433 to 433 |
| 1 through 223 | 434 | 223 to 1089 |
| 224 through 237 | 435 | 224 to 1090 |
| 603 through 615 | 463 | 615 to 1481 |
| 616 through 629 | 464 | 616 to 1482 |
| 859 and above | 482 | 859 to 1725 |

## Counting visible cells

Call a nonzero cell visible if it is the only nonzero entry on some line. It cannot be alone on two lines because their sums would agree. Write *s* for the number of nonzero cells, *v* for the number visible and *N* = 867.

At most one line is empty. Counting occupied positions along all three axes gives 3*s* ≥ 2(*N* − 1) − *v*. Since *v* ≤ *s*, at least 433 cells are necessary. For positive *t*, every line is occupied, so 3*s* ≥ 2*N* − *v*, giving at least 434 cells.

For positive *t*, remove the *v* singleton lines and all lines through any of the *s* − *v* hidden nonzero cells. The remaining line count satisfies

> **r ≥ N − 3s + 2v ≥ 5N − 9s = 4335 − 9s.**

---

# Why start 224 is exceptional

Every remaining line contains at least two visible cells. Their values are distinct positive singleton targets. Select two per line. A visible cell can appear at most twice because one of its three lines is a singleton.

Twice the sum of the smallest *r* targets cannot exceed the sum of the largest *r* targets. For *r* > 0 the arithmetic progressions give **2t + 3r ≤ 1735**.

If *s* ≤ 481 − *k*, then *r* ≥ 9*k* + 6. This would imply 27(*k* + 1) ≤ 1744 − 2*t*, contradicting the definition of *k*. Thus *s* ≥ 482 − *k*.

## The obstruction to 434 cells

Suppose 434 cells suffice at 224. Then *v* ≥ 432 and *r* ≥ 429. Since 448 + 3 × 429 = 1735, every bound must be tight.

1. Exactly 432 cells are visible and two are hidden. All nonsingleton lines contain exactly two occupied cells. All six lines through the hidden cells are distinct.
2. Each of the 429 smallest targets must appear twice in the selection. Any increase would exceed the sum of the 429 largest targets.
3. Three visible cells are left out. Both nonsingleton lines of each must pass through hidden cells. Two distinct positions share at most one line, so all three visible cells must be neighbors of both hidden cells.

A common neighbor reaches the two hidden positions by changing different coordinates. The hidden positions therefore differ in exactly two coordinates. There are only two possible common neighbors, the other corners of that rectangle. This contradicts the need for three. The example with 435 cells meets the stronger bound.

## The change from 615 to 616

With 462 cells at least 177 lines remain, and 1230 + 531 exceeds 1735. The 463-cell example has 345 singleton lines and 522 double lines. Its 118 hidden cells split evenly between ones and twos. The 168 remaining lines form four cycles of length six and six of length 24.

At 615 these lines give 1230 + 504 = 1734. At 616 they would give 1736, so another cell is necessary.

---

# How to verify the construction

## Two layouts cover 656 starts

Divide each axis into four groups of four plus one shared coordinate. For each pair of group indices, choose the third using a Latin square with its own index on the diagonal. This selects 16 blocks. Use side-four tiles off the diagonal. Include the shared coordinate in each diagonal tile, giving four side-five blocks. In three of those blocks omit lines whose two fixed coordinates are both shared. This assigns each pair of fixed coordinates to one block.

Join components by exchanging selected positions between parallel slices. The geometry script checks occupation counts at each step and compares the final layouts with the stored examples.

- From −433 through −1, one line stays empty and the double lines join the 433 cells into one cycle.
- From 1 through 223, removing singleton lines and lines through hidden cells leaves a path on 430 vertices and two isolated visible cells.

Start zero uses a separate construction. For 224 through 237, the remaining lines form one cycle of length 420.

## The complete theorem

The finite table contains **1,292 arrays** for reflected starts −433 through 858. Each certificate identifies a line for every target. Distinct sums require distinct lines. With 867 targets the list exhausts the lines. Lean also counts the nonzero entries.

Each of 76 modules verifies 17 starts. The main theorem combines these certificates with reflection, the lower bounds and the earlier uniform construction for every start from 859 onward. Replay needs no search.

## Larger cubes

On side 18 the same counting argument gives a lower bound of 540 − max(0, ⌊(1945 − 2*t*)/27⌋) for positive *t* = max(*a*, −971 − *a*). Forty arrays attain it. The minimum is **504 for 474–486**, **505 for 487–500** and **506 for 501–513**.

The earlier written odd-factor construction also applies at all 23 equality starts on side 17, from 251 to 845 in steps of 27. At 615 the slack is one, so factor three still works since 9 × 1 < 27. This gives **4,167 cells on side 51 at start 5,531**. Larger sides remain incomplete.
