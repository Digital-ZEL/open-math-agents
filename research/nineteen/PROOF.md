# Minimum support on sides 19 to 22

An integer cube of side *n* has *N* = 3*n*² axis-parallel lines. Require their sums to be exactly the integers from *a* to *a* + *N* − 1, once each. How few nonzero cells suffice? Negative entries are allowed.

Negating all cells reverses the target interval. Its first sum becomes 1 − *N* − *a*. Use the larger of the two first sums,

> **t = max(a, 1 − N − a).**

## The answer for every starting sum

For *t* ≤ 0, the interval contains zero. The minimum is **⌊N/2⌋**. For *t* > 0, take the constants from the table and put

> **k = max(0, ⌊(B − 2t)/27⌋).**

The minimum is **max(H, M − k)** except at the two indicated starts, where one extra cell is necessary.

| Side | Lines N | H | M | B | Exception and minimum |
|---|---:|---:|---:|---:|---|
| 19 | 1083 | 542 | 602 | 2176 | 278 needs 543 |
| 20 | 1200 | 600 | 667 | 2410 | None |
| 21 | 1323 | 662 | 735 | 2647 | 338 needs 663 |
| 22 | 1452 | 726 | 807 | 2914 | None |

## How far can an interval move?

On side 19, start 791 gives *k* = 22. Exactly **580 cells** suffice for 791 through 1873. Increasing every target by one gives *k* = 21, so the new minimum is 581. The complete ranges of first sums with minimum 580 are −1873 through −1860 and 778 through 791.

On side 20, 600 cells suffice for every first sum from −1499 through 300. At 301 the minimum becomes 601. On side 22 the corresponding range for 726 cells is −1814 through 363.

---

# Why fewer cells cannot work

Let *s* be the number of nonzero cells. A cell is visible if it is alone among the nonzero cells on some line. No cell can be alone on two lines because their sums would agree. Thus the visible count *v* is exactly the number of singleton lines.

At most one line is empty. Counting occupied positions along all three axes gives 3*s* ≥ 2(*N* − 1) − *v*. Since *v* ≤ *s*, this forces *s* ≥ ⌊*N*/2⌋. When *t* > 0 there are no empty lines. Then *v* ≥ 2*N* − 3*s* and *s* ≥ ⌈*N*/2⌉.

## A bound from the size of the sums

For *t* > 0 discard the singleton lines and every line through a hidden nonzero cell. At least

> **r ≥ N − v − 3(s − v) ≥ 5N − 9s**

lines remain, where *r* denotes the actual count. Each contains at least two visible cells. Their values are distinct positive singleton targets. Select two per line. A visible cell occurs at most twice in the selection.

Twice the sum of the smallest *r* targets cannot exceed the sum of the largest *r*. For *r* > 0 this gives **2t + 3r ≤ 2N + 1**. If *s* ≤ *M* − *k* − 1 then *r* ≥ 9(*k* + 1) − *d*, where *d* = 9*M* − 5*N* is 0 or 3. Hence 27(*k* + 1) ≤ 2*N* + 1 + 3*d* − 2*t* = *B* − 2*t*, a contradiction.

## Why 278 and 338 cost an extra cell

For odd *N*, suppose 4*t* = *N* + 29 and *s* = (*N* + 1)/2. Then *r* ≥ (*N* − 9)/2 and equality is forced throughout. There are exactly two hidden cells, their six lines are distinct, and every nonsingleton line has two occupied cells.

The smallest *r* values must each be selected twice. Exactly three visible cells are left out. Both nonsingleton lines through each must meet hidden cells. Distinct cells share at most one line, so all three must neighbor both hidden cells. This is impossible. Two noncollinear cells with a common neighbor differ in two coordinates and have only the two other rectangle corners as common neighbors.

---

# Constructions and verification

## Reducing infinitely many starts to finite tables

The earlier uniform construction uses at most *M* cells for any starting sum. Once *k* = 0, the lower bound proves it optimal. Reflection leaves the following finite cases.

| Side | Stored reflected starts | Arrays | Uniform result begins |
|---|---|---:|---:|
| 19 | −541 to 1074 | 1616 | 1075 |
| 20 | −599 to 1191 | 1791 | 1192 |
| 21 | −661 to 1310 | 1972 | 1311 |
| 22 | −725 to 1443 | 2169 | 1444 |

Each row lists positions and signed values. Decode position *i* as the three base-*n* digits of *i*, including leading zeros. Fill every other cell with zero. Count the occupied cells, sum all lines in all directions, sort the sums and compare them term by term with the interval. These finite checks supply every upper bound missing from the uniform result.

## How the examples were found

Small cubes were combined in blocks whose third index is determined by the first two using a Latin square. Exchanging selected positions between parallel slices joins cycles of occupied cells. Labels on the vertices give singleton sums, and adjacent pairs give double sums. The side-19 geometry replay checks a single cycle of length 541 for negative reflected starts and a path on 534 vertices plus a four-cycle for starts 1 through 277.

## Scope of the machine checks

Lean verifies the general lower bound and every integer start on sides 19 and 20. For sides 21 and 22, Lean checks both sides of each increase, including the first uniform start. Direct enumeration verifies all finite examples on these two sides. The Python verifier also rejects each array with a changed start or altered entry.

The earlier odd-factor argument extends many examples. Multiplying side 20 by three sends start 300 to 2696 and 600 occupied cells to **5400**, the minimum on side 60. On side 57 at 2498, lifting side 19 at 278 gives **4887** cells. Here it supplies an upper bound only.
