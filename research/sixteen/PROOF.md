# Every starting sum on side sixteen

A 16 × 16 × 16 cube has 768 axis-parallel lines. For their sums to be **543 through 1310**, each exactly once, the cube needs at least **410 nonzero cells**. This minimum is attainable. Increasing each target by one requires 411 cells. Entries may be any integers, including negative ones.

## The complete formula

Let *a* be the first target. Negating the cube replaces *a* by −767 − *a* and preserves the occupied positions. Set *t* = max(*a*, −767 − *a*) and *k* = max(0, ⌊(1546 − 2*t*)/27⌋).

> The minimum number of nonzero cells is **max(384, 427 − k)**.

| Selected reflected starts | Minimum | Example interval |
|---|---:|---|
| −383 to 192 | 384 | 192 to 959 |
| 193 to 206 | 385 | 193 to 960 |
| 531 to 543 | 410 | 543 to 1310 |
| 544 to 557 | 411 | 544 to 1311 |
| 558 to 570 | 412 | 558 to 1325 |
| 747 to 759 | 426 | 759 to 1526 |
| 760 and above | 427 | 760 to 1527 |

## Where the minimum changes

At *a* = 543, the quotient is ⌊460/27⌋ = 17, giving 427 − 17 = 410. At 544 the numerator falls to 458 and the quotient drops to 16. Negation gives the same minimum of 410 for −1310 through −543.

At *a* = 192 the quotient is 43. At 193 it falls to 42. This is the first increase because 384 cells are necessary in every interval. The two intervals closest to zero, −383 through 384 and −384 through 383, both need 384 cells.

## What the proof checks

The Lean theorem **NumberCube.sixteen_all** covers every integer first sum. Its lower bound applies to every arrangement. To prove attainability, 64 Lean modules check 1,143 explicit arrays from *t* = −383 through 759. The earlier uniform construction supplies 427 cells for every *t* ≥ 760.

---

# Why 409 cells cannot work at 543

Write *N* = 768 and let *s* count nonzero cells. Call a nonzero cell visible if it is the sole occupant of a line. Such a cell cannot be alone on two lines because their sums would agree. So the number *v* of visible cells is the number of singleton lines. Their values are distinct targets.

## Count incidences

Each occupied cell belongs to three lines. At most one line is empty because only one line may sum to zero. Counting at least two occupants on each nonsingleton occupied line gives

> 3*s* ≥ 2(*N* − 1) − *v* ≥ 2(*N* − 1) − *s*.

Consequently *s* ≥ 384. When *t* is positive every line is occupied, giving the stronger relation *v* ≥ 2*N* − 3*s*.

Discard every singleton line and every line through one of the *s* − *v* hidden cells. The remaining count *r* satisfies

> *r* ≥ *N* − *v* − 3(*s* − *v*) ≥ 5*N* − 9*s*.

## Compare the smallest and largest sums

Each remaining line contains at least two visible cells, all positive because the singleton targets are positive. Choose two cells per line. Each visible value can be selected at most twice. The total selected is at least twice the sum of the lowest *r* targets and at most the sum of the highest *r* targets.

For *r* > 0, summing the two progressions and canceling *r* gives **2t + 3r ≤ 1537**. If *s* ≤ 426 − *k*, then *r* ≥ 9*k* + 6. Substitution gives 27*k* ≤ 1519 − 2*t*, contrary to 27(*k* + 1) > 1546 − 2*t*. This proves the formula’s second lower bound for positive *t*. At nonpositive *t* the first bound suffices.

## One step from equality

With 409 cells at least 159 lines remain, and 1086 + 477 = 1563 exceeds 1537. With 410 cells, at least 150 lines remain. At 543 this gives 1086 + 450 = 1536. At 544 the same 150 lines would give 1538, forcing another cell.

The 410-cell example has 306 singleton lines and 462 double lines. Its 104 hidden cells split evenly between values one and two. The surviving 150 lines link visible cells in six cycles of lengths 36, 36, 33, 33, 6 and 6.

---

# How four blocks give a cube

## Joining short cycles

For nonzero reflected starts from −383 to 192, the same 384 positions suffice. Each lies on one singleton and two double lines. Join two positions when they share a double line. Assigning values to the vertices then determines both the singleton sums and the sums along the edges.

Divide every axis into two groups of eight. Of the eight resulting blocks choose the four whose group indices sum to an even number. Every pair of fixed coordinates selects a unique block, so each line meets exactly one chosen block.

Begin with four copies of a side-eight layout. Each contains cycles of lengths 66 and 30. In 28 exchanges, move selected points between parallel slices to join all eight cycles into one cycle of length 384. The geometry script checks the occupation counts after every exchange and compares the final support with 575 arrays. Start zero uses a separate construction.

## After the first increase

For starts 193 through 206, replace one of the four layouts with a tile containing an 87-cycle. After 71 exchanges the result has a 375-cycle, six more visible cells and four hidden cells. The same script checks all 14 examples.

For larger starts the cycle lengths can vary. Each certificate decodes a cube and gives one line for every target. Distinct sums require distinct lines. Since there are exactly 768 targets, the list accounts for every line. Lean also counts the nonzero entries. The search procedure is unnecessary for replay.

## Larger sides

The earlier odd-factor construction applies at all **21 equality starts** 206 + 27*j* for *j* from 0 through 20. It also applies at 543 for factor three because the comparison has one unit of slack and 9 × 1 < 27. This gives **3,690 cells on side 48 at start 4,883**. The general placement proof is written separately.

On side 17, 14 additional arrays and their negatives prove a minimum of **464 cells** for starts 616 through 629 and −1495 through −1482. The lower bound there is 482 − 18. Coverage of larger sides remains incomplete.
