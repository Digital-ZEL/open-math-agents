# Every starting sum on side fifteen

A 15 × 15 × 15 cube has 675 axis-parallel lines. To give them the sums **459 through 1133** exactly once requires **359 nonzero cells**. Shifting every target up by one raises the minimum to 360. All cell values may be signed integers.

## The exact answer

Let *a* be the first target. Negating every cell replaces *a* by −674 − *a* and preserves support. Use the larger of those two starts, *t* = max(*a*, −674 − *a*). Write *k* = max(0, ⌊(1351 − 2*t*)/27⌋).

> For **t ≤ 0**, the minimum is **337**. For **t = 176**, it is **339**.
>
> For every other positive *t* the minimum is **max(338, 375 − k)**.

| Reflected start | Minimum | Example interval |
|---|---:|---|
| −337 through 0 | 337 | −337 to 337 |
| 1 through 175 | 338 | 175 to 849 |
| 176 through 189 | 339 | 176 to 850 |
| 447 through 459 | 359 | 459 to 1133 |
| 460 through 473 | 360 | 460 to 1134 |
| 663 and above | 375 | 663 to 1337 |

## Counting the occupied lines

Call a cell visible if it is the only nonzero entry on some line. Such a cell cannot be alone on two lines because their sums would agree. Write *s* for the number of nonzero cells, *v* for the number visible and *N* = 675.

At most one line is empty. Counting occupied positions along all three axes gives 3*s* ≥ 2(*N* − 1) − *v*. Since *v* ≤ *s*, this forces at least 337 cells. For positive *t* every line is occupied, so 3*s* ≥ 2*N* − *v*, giving at least 338 cells.

For positive *t*, remove the *v* singleton lines and every line through any of the *s* − *v* hidden nonzero cells. The remaining line count satisfies

> **r ≥ N − 3s + 2v ≥ 5N − 9s = 9(375 − s).**

---

# Why start 176 is exceptional

Each remaining line contains at least two visible cells. Their values are distinct positive singleton targets. Choose two cells per line. A visible cell can appear at most twice, since one of its three lines is a singleton. Thus twice the sum of the smallest *r* targets is at most the sum of the largest *r* targets. For *r* > 0, summing the two arithmetic progressions gives

> **2t + 3r ≤ 1351.**

Combining this with *r* ≥ 9(375 − *s*) gives *s* ≥ 375 − *k*. This bound also holds if no lines remain.

## The missing cell at 176

Suppose 338 cells suffice. Then *v* ≥ 336 and *r* ≥ 333. Since 352 + 3 × 333 = 1351, equality is compulsory.

1. Exactly 336 cells are visible and two are hidden. Every nonsingleton line contains two nonzero cells. All six lines through the hidden cells are distinct.
2. Every one of the 333 smallest targets occurs twice among the selected values. Any increase would make their total exceed the sum of the 333 largest targets.
3. Three visible cells are left out. Each has two nonsingleton lines, both through hidden cells. Since two distinct positions share at most one line, each of the three must be adjacent to both hidden cells.

A common neighbor reaches the two hidden positions along different axes. The hidden positions therefore differ in two coordinates. Only two common neighbors are possible, the other corners of that rectangle. This contradicts the need for three. The 339-cell example at 176 attains the stronger bound.

## The change from 459 to 460

At start 459, using only 358 cells would leave at least 153 lines, giving 918 + 459 = 1377, too large. Our 359-cell example has 273 singleton lines and 402 double lines. The 86 hidden cells consist of 43 ones and 43 twos. After the removals, 144 lines link visible cells in cycles of lengths 132 and 12.

At 460, even 144 remaining lines would give 920 + 432 = 1352. The next example uses 360 cells. By reflection the same change occurs going from −1133 to −1134.

---

# Building and checking the cubes

## Two layouts cover 512 starts

Divide each coordinate into three groups of four and three shared coordinates. Number the groups 0, 1 and 2. Choose the nine blocks whose three indices sum to a multiple of three. The six off-diagonal blocks use side-four tiles. Include the shared coordinates in all three diagonal blocks, making each a side-seven tile.

In two of these diagonal tiles omit the lines whose fixed coordinates are both shared. This assigns each pair of fixed coordinates to a unique tile. Exchange selected points between parallel slices, checking the line occupancies after each step.

- For starts −337 through −1, one line stays empty. The double lines join the 337 cells into two cycles of lengths 333 and 4.
- For starts 1 through 175, two hidden cells and 336 visible cells suffice. Removing the singleton lines and the lines through hidden cells leaves a path on 330 vertices, a four-cycle and two isolated visible vertices.

The accompanying geometry script reconstructs both layouts and checks the positions against all 512 arrays. Start zero uses a separate construction. For starts 176 through 189 the visible cells on the remaining lines form a single 324-cycle.

## What the certificates prove

The finite table contains **1,000 arrays** for reflected starts −337 through 662. Each certificate encodes the integer entries and identifies a line for every target. Different sums require different lines. Since there are exactly 675 targets, this accounts for all lines. Lean also counts the nonzero entries.

Forty modules cover 25 consecutive starts each. The final theorem combines these checks, reflection, the lower bounds and the earlier uniform construction for all starts from 663 onward. No search algorithm is needed to replay the certificates.

## Larger sides

The earlier odd-factor construction applies at the **18 equality starts** 203 + 27*j* for *j* from 0 through 17. For example, for every positive odd *m*, side 15*m* at start 446*m*² − (*m*² − 1)/2 needs exactly 358*m*² cells. Factor three gives **3,222 cells on side 45 at start 4,010**. This general placement argument is a written proof. Complete coverage of larger sides remains open.
