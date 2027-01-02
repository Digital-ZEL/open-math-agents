# The 39-edge residual must contain a three

Use the [order-28 setup](README.md) with maximum degree nine and 39 edges in T. Of the [two remaining degree lists](fivehigh.md), we exclude six fives and twelve fours. This leaves **one six, five fives, eleven fours and one three**. The argument is computer-assisted.

## Five required columns

Suppose the six fives form H and write q for their total weight. Sum the five-row inequality over the six five-subsets of H. Each vertex occurs five times and each edge four times. By Mantel,

    5q + 4e(H) ≥ 96,    e(H) ≤ 9,    q ≥ 12.

By the [column caps](README.md), no column contains three fives, and columns containing two fives (doubles) have size four or eight. We need at least three doubles among the nine columns. At most two have size four since W ≥ 62, so there is a full double. Thus W ≥ 34+30 = 64 by the full-column bound.

No size-four double can coexist with a full double. Deleting the former would leave a [cubic graph](sixtyfour.md) of order fourteen. The [intersection inequality](lasttwo.md) forces the full double disjoint from the deleted column, impossible since an independent eight-set in that cubic graph would require 24 edges and there are only 21.

At least five columns have size seven or eight since 4·8+5·6 < 64. Write kh for a column of size k with h fives. Select three columns of type 82. If there is a fourth double, select it and any other large column. Otherwise q ≥ 12 forces all six remaining columns to contain exactly one five, so select any two large ones among them. This gives the eight cases below.

## Checking the five columns without enumerating residual graphs

Label the fives first, then the fours. For any two columns C,D of types kh and tj in the selection require

    |C ∩ D| + max(h,j) ≤ k+t−10.

This is the intersection inequality applied in both directions. Keep the columns ordered. Within each degree class order rows lexicographically by membership in the columns, ones first. This is only a relabeling.

Start with the two degree classes. At each column, split every current group of equal degree and equal membership prefix into members and nonmembers. For a group of size m, try every member count from zero through m, putting members first. Require the prescribed number of fives and fours and all pair inequalities with earlier columns.

For each row i let A(i) be the other rows sharing no selected column with it. Reject if |A(i)| < d(i). This is valid after every prefix since columns are independent and adding columns can only remove possible neighbors. The table counts ordered arrays after this test on all five columns.

To finish, set remaining demands to d(i) and start with no forced edges. Repeat the following steps.

1. Reject if any remaining demand is negative or exceeds the current number of available neighbors. Then reject if the forced graph contains a triangle.
2. Take the first row with nonempty available set whose demand is zero or equals its available set size. If none exists, stop unresolved.
3. For zero demand discard its available pairs. Otherwise force all its available pairs as edges and decrease demands at both ends of every forced edge. Remove all processed pairs from availability in both directions. Return to step 1.

| Fourth | Fifth | Arrays | Demand failure | Triangle |
|---|---|---:|---:|---:|
| 82 | 82 | 480 | 330 | 150 |
| 82 | 81 | 108 | 96 | 12 |
| 82 | 71 | 3 | 3 | 0 |
| 82 | 80 | 15 | 15 | 0 |
| 82 | 70 | 3 | 3 | 0 |
| 81 | 81 | 396 | 372 | 24 |
| 81 | 71 | 38 | 38 | 0 |
| 71 | 71 | 1 | 1 | 0 |

No array stops unresolved. As a check, enumerating labeled subsets at each step and rejecting any that skip an earlier row in the same group gave exactly the same arrays. A separate search trying every way to fill an unfinished row's degree while preserving triangle-freeness also gave zero completions.

The argument uses the absence of rows below degree four in the assumed list. It does not exclude the remaining list with a three.
