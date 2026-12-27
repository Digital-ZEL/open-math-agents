# Why 40 occupied cells cannot realize sums 53 through 127 at order five

This proof allows signed entries. The last step is an exhaustive check of three small projections. The [standalone verifier](obstruction53.py) uses the Python standard library. It reconstructs all cases without using any witness data.

## Equality forces two disjoint types of lines

All 75 lines are occupied. Suppose the support is 40. If *u* lines have one occupied cell, then 120 ≥ *u* + 2(75 − *u*), so *u* ≥ 30. Each singleton uses a different cell, since two singleton lines through the same cell would have equal sums. Select 30 singleton lines and call their cells visible. Their labels are distinct and at least 53. Call the other ten occupied cells hidden.

Discard the 30 selected singleton lines and all lines meeting hidden cells. At least 15 lines remain, each containing at least two visible cells. An additional singleton line would either meet a hidden cell or duplicate a selected sum. In 15 remaining lines, select two visible entries apiece. None can be used three times because its singleton line is already discarded. Thus the 15 line sums total at least twice the sum of 53 through 67, which is 1,800. The 15 largest targets, 113 through 127, also total 1,800.

Equality forces all 15 lines to have exactly two cells, using the labels 53 through 67 twice each. There cannot be a sixteenth remaining line, since twice the sum of 53 through 68 is 1,936, exceeding the sum of 112 through 127, which is 1,912. Hence the 30 lines through the ten hidden cells are all different.

Call the 15 cells labeled 53 through 67 *L*, and call the other 15 visible cells *B*. The three lines through each *L* have already been accounted for. Every line through a hidden cell has sum between 68 and 112. If one such line were a singleton, its hidden cell would have value at least 68. Neither of its other lines could contain a *B* cell, since 68 + 68 > 112. Those lines would then also be singletons with the same sum. Thus all 30 lines through hidden cells contain at least one *B*. Exactly 30 incidences of *B* remain after their singleton lines, so each such line contains exactly one *B*.

Every line therefore has one of the following forms.

| Type | Occupied cells |
|---|---|
| Low | One *L*, or two *L* |
| High | One *B*, possibly with one hidden cell |

Each *L* occurs on one singleton and two double lines. Each hidden cell occurs on three double lines.

## Three projections

Use the three copies of the coordinate set {0,1,2,3,4} as vertices in three parts *X*, *Y* and *Z*. A pair of coordinates represents the line with those two coordinates fixed. Color each pair low or high according to its line. Each cell is a triangle of three pairs. All occupied triangles are monochromatic.

Each of the three projections has exactly 15 high pairs. They are the distinct projections of the 15 cells *B*. Its other ten pairs are low. At each coordinate vertex the number *p* of incident low pairs going to one other part equals the number going to the other part. Indeed the two numbers of incident high pairs both count the *B* cells with that coordinate fixed.

- If *p* = 1, only one possible position remains for an *L* in this slice. It is a singleton on both lines in the slice, which is impossible.
- If *p* = 4, the slice contains exactly one *B*. At least one of its two lines in the slice also contains a hidden cell. The two lines through that hidden cell in the slice must each meet a *B*. This requires two distinct *B* cells because those lines intersect only at the hidden cell.

The five degrees in one part sum to ten and belong to {0,2,3,5}. After sorting, the only possibilities are

| Type | Degrees |
|---|---|
| A | 2,2,2,2,2 |
| C | 0,2,2,3,3 |
| D | 0,0,2,3,5 |
| G | 0,0,0,5,5 |

A vertex of degree five forces both other parts to have no zero degree, so both are type A. Three parts of type A would have just 35 monochromatic triangles. At each vertex, 2·3 + 3·2 = 12 choices of the other coordinates give two incident pairs with different colors. Each mixed triangle is counted at two vertices. Hence 15·12/2 = 90 of the 125 triangles are mixed, leaving fewer than 40 monochromatic ones. Permuting the parts now leaves just the five cases in the table below.

## Exhaustion of the projection graphs

Run `python3 -B obstruction53.py` from this directory. Each low projection is a binary 5 × 5 matrix with the corresponding prescribed row and column sums. Enumerate each row as a subset of the five columns and retain the required column sums. First choose *XY*, allowing degree-preserving permutations of *X* and *Y*. Then choose *XZ*, allowing degree-preserving permutations of *Z* alone. Retain every labeled *YZ*. Each omitted matrix is obtained by a relabeling of coordinates still free at that step.

The verifier applies three necessary conditions in order.

1. The 30 low pairs must all extend to low triangles, with at least 15 available triangles in total.
2. At least 25 high triangles must be available. There must be a choice of 15 *B* triangles covering every high pair exactly once. The recursive check chooses a remaining pair, tries each available triangle through it and removes that triangle's three pairs.
3. Try every selection of 15 low triangles. Every low pair must occur once or twice and each selected triangle must use exactly one pair of multiplicity one.

| Parts | Matrix choices | Rejected at 1 | Rejected at 2 | Rejected at 3 |
|---|---:|---:|---:|---:|
| AAC | 2 × 85 × 310 | 52,507 | 193 | 0 |
| CCA | 5 × 6 × 310 | 8,457 | 794 | 49 |
| CCC | 5 × 10 × 34 | 649 | 273 | 778 |
| AAD | 2 × 10 × 10 | 144 | 17 | 39 |
| AAG | 2 × 1 × 1 | 0 | 0 | 2 |

The three tests exclude all 63,902 projection triples. The program raises an error on any survivor. This proves that the equality layout cannot exist. Negating the cube rules out the reflected interval starting at −127 as well. The finite geometric check is an independent Python proof by exhaustion.
