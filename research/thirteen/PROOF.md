# Every starting sum on side thirteen

A 13 × 13 × 13 cube has 507 axis-parallel lines. Giving them the sums **377 through 883** exactly once requires **272 nonzero cells**. With sums 378 through 884 the minimum is 273. The entries may be arbitrary integers.

## Formula

Let *a* be the first target. Negating all cells replaces *a* by −506 − *a* without changing the number of nonzero cells. Define the reflected start *t* = max(*a*, −506 − *a*) and *k* = max(0, ⌊(1024 − 2*t*)/27⌋).

> For **t ≤ 0**, the minimum is **253**. At **t = 134** it is **255**.
>
> At all other positive starts it is **max(254, 282 − k)**.

| Reflected start | Minimum | Example interval |
|---|---:|---|
| −253 through 0 | 253 | −253 to 253 |
| 1 through 133 | 254 | 133 to 639 |
| 134 through 147 | 255 | 134 to 640 |
| 364 through 377 | 272 | 377 to 883 |
| 378 through 390 | 273 | 378 to 884 |
| 499 and above | 282 | 499 to 1005 |

## Why the minimum rises

Call a nonzero cell visible if it is alone on at least one line. It cannot be alone twice, since distinct lines have distinct sums. Write *s* for the number of nonzero cells, *v* for the number visible, and *N* = 507. At most one empty line gives 3*s* ≥ 2(*N* − 1) − *v*. As *v* ≤ *s*, at least 253 cells are necessary. For positive *t* every line is occupied, raising the bound to 254.

For positive *t*, discard singleton lines and all lines through the *s* − *v* hidden cells. The remaining count satisfies **r ≥ N − 3s + 2v ≥ 5N − 9s**. Every remaining line contains at least two visible cells. Their values are distinct positive singleton targets. Select two per line. Each value can occur at most twice in the selection.

Twice the sum of the lowest *r* targets therefore cannot exceed the sum of the highest *r*. For *r* > 0 this gives **2t + 3r ≤ 1015**. Having fewer than 282 − *k* cells would force *r* ≥ 9(*k* + 1) − 3, violating the inequality.

---

# Two starts where equality matters

## Why 272 cells work at 377

With 271 cells at least 96 lines would remain. But 2 × 377 + 3 × 96 = 1042 exceeds 1015. With 272 cells the lower bound becomes 87 remaining lines, and 754 + 261 = 1015 exactly.

The example has 198 singleton lines and 309 lines containing two nonzero cells each. Of its 74 hidden cells, 37 have value one and 37 have value two. Removing all lines through those cells and all singleton lines leaves 87 lines. They link the visible cells in cycles of lengths 69 and 18.

At start 378 the same 87 lines would give 756 + 261 = 1017, forcing another cell. The reflected start −883 has the same minimum as 377.

## Why 254 cells fail at 134

Suppose 254 cells suffice. Then *v* ≥ 252 and *r* ≥ 249. The inequality gives 268 + 3*r* ≤ 1015, so *r* = 249. Every bound must be tight.

1. Exactly 252 cells are visible and two are hidden. All nonsingleton lines contain exactly two occupied cells. Otherwise the incidence count would exceed 3 × 254.
2. Each of the 249 smallest targets occurs twice in the selection. Any replacement with a larger target would exceed the sum of the largest 249 targets.
3. The other three visible cells cannot occur on any remaining line. Each must therefore share both its nonsingleton lines with hidden cells. Since distinct positions share at most one line, each of the three must be a neighbor of both hidden cells.

The two hidden positions must differ in exactly two coordinates, since a common neighbor reaches them by changing different coordinates. There are only two possible common neighbors, given by the other corners of that rectangle. This contradicts the need for three.

A 255-cell construction at 134 has 249 singleton lines and 258 double lines. It attains the improved bound. At 133, a 254-cell example has two hidden values, 25 and 67, and a path of 250 visible cells linked by 249 lines.

---

# Constructing and checking the cubes

## A way to join short cycles

For negative reflected starts, the examples use one empty line and 253 nonzero cells. Each cell is alone on one line and shares its other two. Connect cells sharing a line. A single long cycle makes it easier to assign the required sums by rearranging labels.

Begin with an order-three Latin square of blocks. Each axis has three groups of four coordinates plus a shared coordinate zero. Use blocks indexed by *i*, *j*, *k* with *i* + *j* + *k* divisible by three. The six off-diagonal blocks have side four. Extend the three diagonal blocks with zero on each axis. Only one diagonal block may use the three lines whose fixed coordinates are both zero. The others omit those lines.

To reconnect the cycles, pick two parallel slices. For each line perpendicular to the slices that has two occupied cells in them, exchange both or neither. For each pair of corresponding lines within the slices, exchange all occupants together when there are at most three. With four occupants, match across slices and exchange matched pairs together. Apply exchanges to a connected group of these constraints, keeping the empty line fixed.

This preserves the distinction between singleton and double lines at each moved cell. The pair with four occupants can acquire new neighbors. The resulting layout has one cycle of length 253. A similar search, fixing four special visible cells and the two hidden positions, gives the path used at positive starts through 133.

## Proof coverage

The Lean theorem **NumberCube.thirteen_all** covers every integer start. The 16 numbered modules check 752 explicit arrays for *t* from −253 through 498. For larger starts the earlier uniform construction uses 282 cells. The search method is unnecessary for replay. Each certificate checks the support and identifies a line for each required sum. There are exactly as many lines as targets.

## Larger cubes

The earlier odd-factor construction applies at **13 more starts** where equality forces the required geometry. They are 161 + 27*j* for *j* = 0 through 12. In particular, for every positive odd *m*, side 13*m* at first sum 377*m*² − (*m*² − 1)/2 has minimum 272*m*². At *m* = 3 this gives **2,448 cells on side 39 at start 3,389**. The general placement proof is written separately. Other larger intervals remain open.
