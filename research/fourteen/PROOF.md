# Every starting sum on side fourteen

A 14 × 14 × 14 cube has 588 axis-parallel lines. For their sums to be **431 through 1018**, each exactly once, the cube needs at least **315 nonzero cells**. This minimum is attainable. Increasing each target by one requires 316 cells. Entries may be any integers, including negative ones.

## The complete formula

Let *a* be the first target. Negating the cube replaces *a* by −587 − *a* and preserves the occupied positions. Set *t* = max(*a*, −587 − *a*) and *k* = max(0, ⌊(1186 − 2*t*)/27⌋).

> The minimum number of nonzero cells is **max(294, 327 − k)**.

| Selected reflected starts | Minimum | Example interval |
|---|---:|---|
| −293 to 147 | 294 | 147 to 734 |
| 148 to 161 | 295 | 148 to 735 |
| 418 to 431 | 315 | 431 to 1018 |
| 432 to 444 | 316 | 432 to 1019 |
| 472 to 485 | 319 | 485 to 1072 |
| 567 to 579 | 326 | 579 to 1166 |
| 580 and above | 327 | 580 to 1167 |

## Two ways to check the result

At *a* = 431 we have *k* = 324/27 = 12, giving 327 − 12 = 315. At 432, the numerator falls to 322 and the integer quotient falls to 11. Negation gives the same minimum of 315 for −1018 through −431.

At *a* = 147, the quotient is 33. At 148 it falls to 32. This is the first increase because 294 is a universal lower bound on this side. In particular the centered intervals −293 through 294 and −294 through 293 both need 294 cells.

## What the proof checks

The Lean theorem **NumberCube.fourteen_all** covers every integer first sum. Its lower bound applies to every arrangement. To prove attainability, 32 Lean modules check 873 explicit arrays for *t* from −293 through 579. The earlier uniform construction supplies 327 cells for every *t* ≥ 580.

---

# Why 314 cells cannot work at 431

Write *N* = 588 and let *s* count nonzero cells. Call a nonzero cell visible if it is the sole occupant of a line. Such a cell cannot be alone on two lines because their sums would agree. So the number *v* of visible cells is the number of singleton lines. Their values are distinct targets.

## Count incidences

Each occupied cell belongs to three lines. At most one line is empty because only one line may sum to zero. Counting at least two occupants on each nonsingleton occupied line gives

> 3*s* ≥ 2(*N* − 1) − *v* ≥ 2(*N* − 1) − *s*.

Consequently *s* ≥ 294. When *t* is positive every line is occupied, giving the stronger relation *v* ≥ 2*N* − 3*s*.

Discard every singleton line and every line through one of the *s* − *v* hidden cells. The remaining count *r* satisfies

> *r* ≥ *N* − *v* − 3(*s* − *v*) ≥ 5*N* − 9*s*.

## Compare the smallest and largest sums

Each remaining line contains at least two visible cells, all positive because the singleton targets are positive. Choose two cells per line. Each visible value can be selected at most twice. The total selected is at least twice the sum of the lowest *r* targets and at most the sum of the highest *r* targets.

For *r* > 0, summing the two progressions and canceling *r* gives **2t + 3r ≤ 1177**. If *s* ≤ 326 − *k*, then *r* ≥ 9*k* + 6. Substitution gives 27*k* ≤ 1159 − 2*t*, contrary to 27(*k* + 1) > 1186 − 2*t*. This proves the formula’s second lower bound for positive *t*. At nonpositive *t* the first bound suffices.

## Equality at 431

With 314 cells at least 114 lines remain, and 862 + 342 exceeds 1177. With 315 cells, 105 lines suffice and 862 + 315 = 1177 exactly. The example has 231 singleton lines and 357 double lines. The 84 hidden cells split evenly between values one and two. The 105 lines joining visible cells form cycles of lengths 51, 30, 6, 6, 4, 4 and 4.

---

# Building the examples

## The long cycle at the first threshold

For each nonzero reflected start from −293 to 147, the construction uses the same 294 positions. Each point lies on one singleton and two double lines. Connect two points when they share a double line. All 294 points form one cycle. Assigning values to its vertices determines both the singleton targets and the sums along its edges.

To build that cycle, divide each coordinate into three groups of four and two shared coordinates. Index the groups by 0, 1 and 2. Select the nine blocks whose group indices sum to a multiple of three. The six off-diagonal blocks use side-four cycles. Add the two shared coordinates on each axis to the three diagonal blocks. Two of those blocks omit all lines whose two fixed coordinates are both shared. This gives each pair of fixed coordinates a unique block.

The resulting cycles have 54, 28, 28, six times 24, two times 12 and four times 4 vertices. Exchanging selected points between parallel slices joins them. Check the occupancy after every exchange. At *t* = 0 the construction instead leaves a line empty.

## Above the threshold

For starts 148 through 161, the same block arrangement with a different central tile gives a cycle on 285 points, six more visible cells and four hidden cells. For other ranges we use layouts invariant under cyclic rotation of the coordinates or four side-seven blocks, then assign the labels. The certificates depend only on the finished arrays.

Each certificate decodes a cube and picks a line for every requested sum. Different sums require different lines. Since the number of targets equals the number of lines, the list is exhaustive. The kernel also counts the occupied cells.

## Larger sides

The previous odd-factor construction applies at the **16 equality starts** 161 + 27*j* for *j* = 0 through 15. For example, at every positive odd *m*, side 14*m* at start 431*m*² − (*m*² − 1)/2 needs exactly 315*m*² cells. Taking *m* = 3 gives **2,835 cells on side 42 at start 3,875**. The general placement argument is a written proof. Complete coverage of larger sides remains open.
