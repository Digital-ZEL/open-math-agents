# Minimum support on sides ten and eleven

A side-ten cube has 300 axis-parallel lines. Giving them the consecutive sums **224 through 523** requires exactly **161 nonzero cells**. Moving the interval one place to the right raises the minimum to **162**. On side eleven a different change occurs at first sum 98, where the geometry forces an extra cell.

Use integer entries and any integer start *a*. The *N* = 3*n*² line sums must be *a* through *a* + *N* − 1, each once. Support counts nonzero cells.

## Formula for every interval

Write *t* = max(*a*, 1 − *N* − *a*). Negation exchanges these two starts and preserves support. The allowance for both sides is

> k = max(0, ⌊(2(N − t) + 10)/27⌋).

| Side | Reflected start | Minimum support |
|---|---|---|
| 10 | All t | max(150, 167 − k) |
| 11 | t ≤ 0 | 181 |
| 11 | 1 ≤ t ≤ 97 | 182 |
| 11 | t = 98 | **183** |
| 11 | t ≥ 99 | 202 − k |

## Where the minimum increases

Begin with 150 for side ten or 181 for side eleven. Add one for each threshold below that is at most *t*.

- **Side 10** — 76, 90, 103, 117, 130, 144, 157, 171, 184, 198, 211, 225, 238, 252, 265, 279, 292.
- **Side 11** — 1, 98, 112, 126, 139, 153, 166, 180, 193, 207, 220, 234, 247, 261, 274, 288, 301, 315, 328, 342, 355.

For example, start −523 on side ten reflects to 224. Eleven thresholds have been reached, so the answer is **150 + 11 = 161**. On side eleven the interval −460 through −98 reflects to 98 through 460, and each requires 183 cells.

---

# Why the bounds are sharp

A singleton line contains just one nonzero cell. Its sum reveals that cell’s value. No cell can be revealed twice because the targets are distinct. Write *s* for the support and *v* for the number of singleton lines. At most one line can be empty. Counting incidences gives 3*s* ≥ 2(*N* − 1) − *v*, and *v* ≤ *s*, so *s* ≥ ⌊*N*/2⌋.

When *t* > 0, every line is occupied. Thus 3*s* ≥ 2*N* − *v* and *s* ≥ ⌈*N*/2⌉. Discard all singleton lines and all lines through hidden cells, those whose values were never revealed. The number of remaining lines satisfies

> r ≥ N − 3s + 2v ≥ 5N − 9s.

Select two occupied cells on each remaining line. Their values are positive targets. Each revealed cell can be selected at most twice. Twice the sum of the lowest *r* targets therefore cannot exceed the sum of the highest *r* targets. For *r* > 0 this simplifies to **2t + 3r ≤ 2N + 1**. Since 9*M* = 5*N* + 3 for *M* = 167 or 202 respectively, *s* ≤ *M* − *k* − 1 would force *r* ≥ 9(*k* + 1) − 3 and violate this inequality.

## Side ten at 224

With just 160 cells at least 60 lines would remain, giving 448 + 180 ≤ 601, which is false. The 161-cell example has 117 singleton lines and 183 double lines. Its 44 hidden cells leave exactly 51 lines after discarding. Here 448 + 153 = 601. At 225 the same support would require at least 51 lines again, and the inequality fails by two.

## Side eleven at 98

Suppose 182 cells suffice. Then *v* ≥ 180 and *r* ≥ 177. Since 196 + 3 · 177 = 727, equality is forced throughout. There are 180 revealed cells and two hidden cells. The selected values must use the lowest 177 targets twice each. Any further entry on a remaining line would add a positive value, contradicting equality.

Each of the three other revealed cells must therefore meet both hidden cells on different lines. This would make each a common neighbor of the two hidden positions. The hidden positions must differ in two coordinates. Only two points can be obtained by changing just one of those coordinates to the other position’s value. Three such neighbors are impossible.

The Lean theorems `NumberCube.ten_all` and `NumberCube.eleven_all` cover every integer start. The argument above explains why the support rises at 98 even though the numerical bound stays at 182 until 99. The general odd-side exclusion is proved in the preceding module `Odd.lean`.

---

# Constructing the matching cubes

Each stored cube also covers its reflected start. The earlier theorem `tail_minimum` gives the constant answer for all larger reflected starts.

| Side | Finite starts | Arrays | Maximum and range |
|---|---|---:|---|
| 10 | −149 through 291 | 441 | 167 for t ≥ 292 |
| 11 | −181 through 354 | 536 | 202 for t ≥ 355 |

## Finding the arrays

At side ten and start 224, put 51 cells in three cycles of length 17. Each is alone on one line and shares the other two lines with its neighbors. This accounts for 102 lines. The other 66 revealed cells each give one singleton and two double lines, using the remaining 198 lines. For the doubles use 22 hidden cells of value one and 22 of value two. Each hidden cell serves three different lines. This realizes the counts on page two.

At side eleven and start 97, the 182-cell example uses a path on 162 vertices and four cycles of length four, two additional revealed cells and two hidden cells. The latter four form a square. The two revealed corners are the only common neighbors needed. At 98 the array changes to 183 cells with six hidden cells. At negative reflected starts on side eleven an empty line supplies the zero target. The other lines consist of 181 singleton and 181 double lines.

To search for placements, choose a line with the fewest feasible continuations. On a cycle, reversing a segment changes only the two edge sums at its ends. The same operation on a path can preserve both endpoints. These moves help locate labels. Checking the cubes requires no search.

## Checking the result

In `side10.json` and `side11.json`, a row contains the first sum and pairs of flat index and signed value. The index is (*xn* + *y*)*n* + *z*, with coordinates starting at zero. All cells omitted from the list are zero.

Each Lean certificate packs the array and a line for every target. The kernel verifies all requested sums and the support. Equal cardinalities then imply that the sums are distinct. The Python verifier independently rebuilds dense cubes and sums each line in all three directions.

The [source package](https://github.com/Digital-ZEL/open-math-agents/tree/cube-sides-20261228/research/sides-10-11) includes the replay commands, offline explorer and the exact threshold tables. These results complete the prescribed-start calculation through side eleven. The general case at larger sides remains open here.
