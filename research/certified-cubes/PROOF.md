# The minimum support of a number cube

Fill an *n* × *n* × *n* cube with nonnegative integers. Its 3*n*² axis-parallel lines must have sums 0 through 3*n*² − 1, each exactly once. How many cells must be nonzero?

> **Theorem.** For every *n* ≥ 2 the minimum is ⌊3*n*²/2⌋, except at *n* = 3, where it is 14. Allowing signed entries and arbitrary distinct sums gives the same minimum.

[Dukes and Niezen](https://arxiv.org/abs/2106.12306) established existence for every order. Here we minimize the number of occupied cells, called the support. For instance, order 47 needs just 3,313 of its 103,823 cells to realize 6,627 different sums. Lean checks the [complete proof](https://github.com/Digital-ZEL/open-math-agents/tree/certified-cubes-20261227/research/certified-cubes).

## Counting incidences

Let *s* be the support and *u* the number of lines containing one occupied cell. At most one line is empty. No cell can be alone on two lines, since both sums would be its value. Thus *u* ≤ *s*. Count the three lines through each occupied cell.

> 3*s* ≥ *u* + 2(3*n*² − 1 − *u*) ≥ 6*n*² − 2 − *s*.

Rounding gives the theorem’s general lower bound. This reasoning permits negative entries and cancellation.

## Why order three needs one more

If 13 cells suffice, exactly one line is empty. Slice perpendicular to it. Each layer meets every row and column. No mark is alone in both. Each layer needs at least four marks, so their counts are 4, 4, 5. In a four-mark layer, one row and one column each contain two marks. They cannot meet at a mark, since this would isolate the fourth mark. The layer is therefore a cross with its center missing.

Every mark of either cross needs a companion in another layer at the same position. At least eight positions must occur. Outside the five-mark layer only common positions of the crosses are possible, so the crosses share at least three positions. Distinct crosses share at most two. Hence the crosses coincide. The five-mark layer has a singleton row and a singleton column at different marks, both needing companions. The union has size at most 4 + 5 − 2 = 7, a contradiction. The supplied order-three cube attains 14.

---
# Every even order, with consecutive sums

Split each axis into *m* pairs. For 0 ≤ *i*, *j* < *m*, use the 2 × 2 × 2 block at pair indices (*i*, *j*, *i* + *j* mod *m*). Leave every other cell zero. Fixing any two pair indices determines the third uniquely, so each line reads exactly one local block.

Set *q* = *m*² − 1. Number the blocks from 0 to *q* in row-major order. Read the eight entries of a block in binary coordinate order 000 to 111, with the last coordinate changing fastest.

## One special block

Use the following eight values for block zero. This also gives the complete order-two solution when *q* = 0.

> [0, 1, 0, 6*q* + 6, 2*q* + 2, 3*q* + 2, 7*q* + 8, 2*q* + 3]

Its twelve sums in increasing order are 0, 1, 2*q* + 2, 3*q* + 3, 5*q* + 4, 5*q* + 5, 6*q* + 6, 6*q* + 7, 7*q* + 8, 8*q* + 9, 9*q* + 10 and 9*q* + 11.

## The other blocks fill precisely the gaps

In block *t* + 1, for 0 ≤ *t* < *q*, let *A* = 2(*q* − *t*). Use

> [0, *A*, 8*q* + 10 + *t*, 2*q* + 3 + *t*, 4*q* + 4 + *t*, 6*q* + 8 + *t*, *A* + 1, 0].

The six occupied cells form a cycle. Its values and adjacent pair sums give these disjoint intervals as *t* varies.

| Type | Inclusive intervals |
| --- | --- |
| Two small entries | 2 to 2*q* + 1 |
| Four larger entries | 2*q* + 3 to 3*q* + 2 &nbsp; · &nbsp; 4*q* + 4 to 5*q* + 3 |
| | 6*q* + 8 to 7*q* + 7 &nbsp; · &nbsp; 8*q* + 10 to 9*q* + 9 |
| Four mixed sums | 3*q* + 4 to 4*q* + 3 &nbsp; · &nbsp; 5*q* + 6 to 6*q* + 5 |
| | 7*q* + 9 to 8*q* + 8 &nbsp; · &nbsp; 9*q* + 12 to 10*q* + 11 |
| Two large sums | 10*q* + 12 to 12*q* + 11, alternating parity |

Together with the special sums these give exactly 0 through 12*q* + 11 = 3*n*² − 1. Every block has six nonzero entries. The complete theorem is `NumberCube.Affine.optimum` in `SharpEven.lean`.

---
# Odd orders as a labeling problem

The files `Case3.lean` through `Case45.lean` certify the small odd orders. For odd *n* ≥ 47 we construct a layout first and assign its values afterwards.

## What the layout must do

Give each line a name consisting of its axis and its two fixed coordinates. Exactly one line will be empty. Every occupied cell will be alone on one line and share each of its other two lines with one neighbor. Join neighbors by edges. The graph is a union of cycles. Each vertex contributes its own value once and each edge contributes the sum of its endpoint values once.

A **box** uses two symbols on each axis. Occupy all corners except 000 and 111. Each of the three projections uses all four possible coordinate pairs and the six cells form a cycle. A **square** fixes one coordinate and fills a 2 × 2 array on the others, producing a four-cycle. We combine pieces only where their projected pairs are disjoint in each projection.

## The center

Write *n* = 12*r* + 2*b* + 5. For 47 take (*r*, *b*) = (3, 3). Otherwise divide (*n* − 13)/2 by 6, use the quotient as *r* and add 4 to the remainder to get *b*. Thus *r* ≥ 3 and 4 ≤ *b* ≤ 9 in the latter case. The center has 2*b* + 5 symbols. It uses a core on five symbols and *b* more pairs.

Here is the core, with each three-digit string giving one cell in zero-based coordinates. Read each row cyclically. Direct projection gives one empty line, 37 singleton lines and 37 double lines joining successive entries.

    002 202 212 412 411 311 314 324 424 434 034 030 230 233 333 303 403 443 440 340 342 042
    013 113 110 120 122 132 131 101 104 144 244 241 221 021 023

To extend the core, number the *b* new pairs modulo *b*. Take boxes at indices (*i*, *i* + *d*, *i* + *p*) for all *i* and 0 ≤ *d* < *b* − 3. Use *p* = 2*d* if 2*d* < *b*, and 2*d* − *b* + 1 − (*b* mod 2) otherwise. The three differences *d*, *p*, *p* − *d* are separately injective modulo *b*. For odd *b* this is doubling modulo an odd number. For even *b* the two branches of *p* have opposite parities and the last difference increases from *d* to *d* + 1 without wrapping.

---
# Completing the center and each cluster

In each pair of new axes, three differences remain unused. Assign them to the core groups {0,1}, {2,3}, {4} on the remaining axis. For each assigned difference *g* and every *i* take the indicated core group with new pairs *i* and *i* + *g* in axis order. This gives a box for either two-symbol group and a square for {4}.

This covers each pair of new indices once. A fixed core coordinate chooses its group, hence its difference, and either new index determines the other. Two core coordinates read the core alone. The center therefore has cycles of lengths 22 and 15, together with 3*b* squares and *b*(*b* + 3) six-cycles.

## A reusable cluster of twelve symbols

Each of the *r* clusters has twelve fresh symbols. It also uses one shared center symbol ∞. Write the fresh symbols as A₀,…,A₅ and B₀,…,B₅ with subscripts modulo six.

In each coordinate plane at ∞ take the opposite-letter pairs whose subscripts differ by ±2. Each choice of letter order and parity gives a 3 × 3 array with a matching removed. These are twelve six-cycles altogether. Every pair with exactly one ∞ and one fresh coordinate occurs on a double line. No ∞∞ line is used.

Add the following thirty boxes. A translate adds the same offset to every subscript.

1. Take all six translates of (A₀B₁, A₀B₁, A₀B₁), where juxtaposition means a pair.
2. Take the six permutations of (A₀A₃, A₁A₄, A₂A₅).
3. Take all six translates of each cyclic rotation of (B₀B₃, A₃B₅, A₀B₂).

| XY subscript difference, *y* − *x* | AA | AB | BA | BB |
| --- | --- | --- | --- | --- |
| Plane at ∞ | – | 24 | 24 | – |
| Family 1 | 0 | 1 | 5 | 0 |
| Family 2 | 1245 | – | – | – |
| Family 3 | 3 | 035 | 013 | 12345 |

Digits denote individual residues. Translation covers every pair in each listed class. The table covers all 144 fresh XY pairs, exactly the number used by the plane and boxes. Cyclic symmetry gives the other projections. Thus each cluster adds 42 six-cycles.

---
# Joining the pieces without extra edges

The center and clusters now cover every pair involving ∞ or lying inside one piece. To cover the rest, divide the twelve fresh symbols in each cluster into six pairs. Pair the center’s symbols other than ∞ into *k* = *b* + 2 pairs. Each new triple of pair indices will give one box.

Index the outer pairs modulo *M* = 6*r*. Put the six pairs of a cluster in one residue class modulo *r*. A difference is eligible if it is nonzero modulo *r*, so there are *M* − 6 eligible differences.

## Choosing three compatible differences

For each 0 ≤ *d* < *M* use *p* = 2*d* if *d* < 3*r*, and *p* = 2*d* + 1 − *M* otherwise. Keep rows where *d*, *p* and *h* = *p* − *d* mod *M* are all eligible. The two branches of *p* have opposite parities. The last difference is *d* or *d* + 1 modulo *M*. Thus each column is injective.

Discard the six multiples of *r*. In the second branch *h* can lose three more rows at 4*r* − 1, 5*r* − 1 and 6*r* − 1. For even *r*, the only further problem is 2*d* divisible by *r* in the first branch with *d* congruent to *r*/2. For odd *r*, it is 2*d* + 1 divisible by *r* in the second branch with *d* congruent to (*r* − 1)/2. Either costs at most three rows.

For *n* ≥ 49 keep *M* − 6 − *k* rows, possible since 6 ≤ *k* ≤ 11 and *M* ≥ 18. For the exception at order 47, *M* = 18 and *k* = 5. Instead use (*d*, *p*) = (1,2), (2,4), (4,8), (5,10), (7,14), (8,16), (10,5). The last row has *h* = 13.

## Why every line is accounted for

For each retained row take (*i*, *i* + *d*, *i* + *p*) for every outer *i* modulo *M*. In each projection exactly *k* eligible differences are unused. Match these bijectively to the *k* center pairs on the omitted axis. For each matched difference *g* take its center pair with outer indices *i*, *i* + *g* for every *i*. Each cross-cluster pair now appears once. Each center–outer pair determines its difference and the missing outer index uniquely.

The new boxes number *M*(*M* − 6 + 2*k*). Including the center and clusters, the six-cycle count is *Q* = *b*(*b* + 3) + 42*r* + *M*(*M* − 6 + 2*k*). The occupied cells number 37 + 12*b* + 6*Q* = (3*n*² − 1)/2, as required.

---
# Turning the layout into consecutive sums

For each *b* choose the five constants (*a*, *u*, *c*, *e*, *f*) on pages 7 and 8. For 0 ≤ *t* < *Q* write the six labels below around six-cycle *t*, in cyclic order.

> *A* = 2(*Q* − *t*) + *a*, &nbsp; *B* = 2*Q* + *u* + *t*, &nbsp; *C* = 8*Q* + *c* + *t*  
> *D* = *A* + 1, &nbsp; *E* = 4*Q* + *e* + *t*, &nbsp; *F* = 6*Q* + *f* + *t*

Write *m* = min(*u* + *c*, *e* + *f*). These two arguments differ by one. The table lists all sums from the six-cycles as half-open intervals. Two letters mean addition.

| Labels | First included | First excluded |
| --- | --- | --- |
| A, D | *a* + 2 | 2*Q* + *a* + 2 |
| B | 2*Q* + *u* | 3*Q* + *u* |
| AB | 3*Q* + *a* + *u* + 1 | 4*Q* + *a* + *u* + 1 |
| E | 4*Q* + *e* | 5*Q* + *e* |
| DE | 5*Q* + *a* + *e* + 2 | 6*Q* + *a* + *e* + 2 |
| F | 6*Q* + *f* | 7*Q* + *f* |
| FA | 7*Q* + *a* + *f* + 1 | 8*Q* + *a* + *f* + 1 |
| C | 8*Q* + *c* | 9*Q* + *c* |
| CD | 9*Q* + *a* + *c* + 2 | 10*Q* + *a* + *c* + 2 |
| BC, EF | 10*Q* + *m* | 12*Q* + *m* |

The outer rows interleave progressions of step two. Every other row progresses by one in one direction or the other. The remaining cycles fill the gaps by a finite identity. Consider the list

> *a* + 2, *a* + 2, *u*, *a* + *u* + 1, *e*, *a* + *e* + 2, *f*, *a* + *f* + 1, *c*, *a* + *c* + 2, *m*, *m*.

Let *s*(*v*) count its entries ≤ *v*, with multiplicity. Each constant *v* in the appendix stands for *v* + *Q s*(*v*). For each row of constants include the adjacent sums, with wraparound inside each cycle. The constant terms are exactly 1 through 74 + 24*b*, and every adjacent pair *v*, *w* satisfies *s*(*v*) + *s*(*w*) = *s*(*v* + *w*).

Thus each gap value has shifted by exactly the length inserted before it by the table. This fills 1 through 74 + 24*b* + 12*Q* = 3*n*² − 1. The empty line supplies zero. The finite identity is checked in `Families.lean` and independently by `audit.py`.

---
# The exceptional cycles

Each heading gives *b* and its parameters (*a*, *u*, *c*, *e*, *f*). The first two lines give the 22-cycle and the 15-cycle. Slashes separate successive four-cycles. Replace each constant *v* using the rule on page 6. All cycles close separately.

**b = 3** &nbsp; · &nbsp; (14, 28, 97, 51, 75)

    1 106 31 83 25 46 49 24 23 21 58 43 27 38 77 54 75 6 132 13 28 63
    16 86 57 33 35 59 37 85 61 50 19 80 60 32 40
    2 128 8 18 / 3 36 17 116 / 4 51 66 78 / 5 9 125 10 / 7 98 11 113
    12 76 42 100 / 22 45 48 62 / 29 97 30 74 / 34 89 52 87

**b = 4** &nbsp; · &nbsp; (20, 35, 115, 61, 88)

    6 76 30 103 31 69 26 34 74 37 115 35 118 17 149 13 94 50 97 61 9 12
    22 99 68 41 42 98 71 72 33 92 47 123 36 101 44
    1 119 38 126 / 2 122 39 57 / 3 151 5 88 / 4 16 116 15 / 7 45 84 46
    8 155 10 138 / 11 64 48 62 / 14 63 27 40 / 23 79 25 55 / 24 65 49 32
    28 113 29 58 / 43 85 51 117

**b = 5** &nbsp; · &nbsp; (24, 35, 128, 66, 98)

    5 18 163 10 130 54 62 51 29 82 79 81 76 49 97 45 96 40 26 42 144 41
    3 35 4 106 53 92 47 48 30 87 75 101 88 70 104
    1 131 21 167 / 2 98 73 120 / 6 112 43 147 / 7 15 74 9 / 8 11 13 12
    14 166 17 165 / 27 72 103 34 / 28 56 65 86 / 31 77 32 59 / 33 105 67 102
    36 93 50 128 / 37 150 44 133 / 52 63 85 71 / 55 64 60 94 / 57 134 58 69

**b = 6** &nbsp; · &nbsp; (25, 47, 150, 80, 116)

    1 152 14 28 18 197 13 10 196 6 16 8 57 77 63 154 55 37 47 21 4 107
    3 17 86 7 27 98 29 115 52 156 15 11 158 53 61
    2 100 33 181 / 5 132 30 186 / 9 60 117 62 / 12 126 58 124 / 19 51 43 87
    31 119 36 149 / 32 146 44 128 / 35 110 54 141 / 38 101 88 41 / 39 50 109 66
    40 91 97 73 / 45 59 76 142 / 48 95 99 74 / 49 151 56 112 / 67 80 118 81
    72 121 83 120 / 75 82 123 90 / 78 85 116 96


## Worked example at order 47

Here *b* = 3, *r* = 3, *M* = 18 and *k* = 5. The center gives 18 six-cycles, the clusters give 126 and the joining boxes give 396, so *Q* = 540. There are nine squares. The support is 37 + 36 + 3,240 = 3,313.

The first six-cycle has values 1,094, 1,108, 4,417, 1,095, 2,211 and 3,315. At *t* = 539 the last edge of type EF has sum 6,604. The exceptional cycles supply the remaining values through 6,626. The line atlas opens at that last sum.

---
# Larger parameter sets

**b = 7** &nbsp; · &nbsp; (31, 50, 166, 87, 128)

    3 180 55 49 97 68 94 115 82 102 101 131 69 138 72 120 86 35 12 130 29 169
    10 137 62 140 11 14 66 58 105 100 44 149 36 71 93
    1 240 2 156 / 4 95 19 215 / 5 37 96 43 / 6 20 8 230 / 7 174 54 106
    9 216 21 218 / 13 18 176 57 / 15 17 179 50 / 16 60 153 61 / 22 166 23 56
    24 87 30 51 / 27 92 129 91 / 33 134 67 145 / 34 74 38 152 / 39 116 88 83
    40 128 89 135 / 41 109 45 132 / 46 141 90 136 / 52 73 53 170 / 59 64 127 84
    63 98 110 85

**b = 8** &nbsp; · &nbsp; (33, 50, 176, 92, 135)

    35 63 91 40 45 111 89 130 64 129 69 41 140 48 174 43 80 86 104 116 99 125
    7 150 68 144 103 142 121 136 101 112 102 67 9 239 21
    1 96 137 25 / 2 8 22 230 / 3 231 34 176 / 4 185 14 191 / 5 178 6 203
    11 54 204 55 / 12 17 16 228 / 13 151 95 18 / 15 182 24 226 / 19 139 47 149
    20 143 93 145 / 23 56 49 138 / 27 50 192 51 / 32 92 135 94 / 36 71 180 73
    37 82 141 115 / 38 90 42 117 / 39 83 84 88 / 44 62 46 74 / 52 202 53 81
    57 114 59 207 / 58 153 72 177 / 60 201 61 87 / 70 100 75 146

**b = 9** &nbsp; · &nbsp; (36, 52, 194, 98, 149)

    4 27 10 104 155 108 156 120 112 153 18 107 21 106 93 71 146 62 76 9 202 24
    11 19 13 109 92 57 198 70 95 41 110 77 47 150 102
    1 64 8 279 / 2 240 49 137 / 3 22 14 247 / 5 82 6 225 / 7 262 26 203
    12 118 74 169 / 15 258 17 257 / 16 152 33 99 / 20 246 35 251 / 23 61 96 63
    29 100 34 256 / 38 123 91 83 / 39 180 98 179 / 40 148 58 135 / 42 147 75 116
    43 162 79 166 / 44 67 140 97 / 45 176 68 145 / 46 73 90 126 / 48 53 143 69
    50 177 105 178 / 51 131 103 133 / 52 215 55 183 / 54 194 59 195 / 56 144 80 204
    60 94 66 173 / 78 142 81 89

## From cycles to an actual cube

The Lean proof checks that each cell has its own line and shares another line with its successor. The construction also leaves one line empty. Place each weight at its cell. The vertex and edge labels now give every positive target, and the empty line gives zero. There are exactly as many lines as targets, so the sums are distinct.

The number of marks gives an upper bound on the support. The lower bound on page 1 forces equality. This is the step that connects the geometric construction to the optimization problem. See `Geometry.lift_ring` and `NumberCube.sharp_all`.

The [research package](https://github.com/Digital-ZEL/open-math-agents/tree/certified-cubes-20261227/research/certified-cubes) includes the Lean source, generators, checks and 17 Math Harness receipts.

---
# Choosing a starting sum

Allow integer entries and ask for a run of 3*n*² consecutive sums. If we choose the first sum freely, the minimum stays the same. The construction starting at zero attains it, and the lower bound uses only distinctness. At order one all three directions read the same single entry. Thus the possible positive orders are exactly *n* ≥ 2.

## A construction for any prescribed integer

Take a minimum cube starting at zero. To start at *a*, add *a* to one entry for each pair (*x*, *y*). Use the cell with the following third coordinate, starting all coordinates at zero.

> *z* = (*x* + *y*) mod *n*.

Fixing any two coordinates determines the third uniquely. Each line therefore meets exactly one changed position. Its sum increases by *a*, giving the interval from *a* through *a* + 3*n*² − 1. At most *n*² extra cells become nonzero. For *a* ≥ 0 every entry stays nonnegative.

At order 47, a start of −5 gives 5,358 nonzero cells and all sums from −5 through 6,621 in the supplied example. The same number of cells need not be optimal for a prescribed start. Negative shifts can also cancel entries. At order two and start −1, the line at *x* = *y* = 0 reads −1 and 1. Its sum is zero even though both cells are occupied.

## When zero is absent

If zero is outside the interval, every line has a nonzero contributor. The counting argument on page 1 then gives 4*s* ≥ 6*n*². For odd *n* this requires at least ⌊3*n*²/2⌋ + 1 cells. At order three the stronger layer argument already gives 14 for every interval.

## What Lean proves

| Theorem in NumberCube | Conclusion |
| --- | --- |
| `integer_optimum` | An optimal nonnegative integer cube and the signed lower bound |
| `minimum` | The least support when the first integer is free |
| `admissible` | Exactly the positive orders that admit such cubes |
| `any_start` | A support upper bound for each prescribed start |
| `odd_avoids_zero` | The improved bound for odd orders without zero |

The proof uses Lean 4.33.1 and Mathlib. Run `python3 -B replay.py` for the finite checks and see the README for kernel replay. This independent study of [MathOverflow 162476](https://mathoverflow.net/questions/162476/) makes no claim of priority or external acceptance.
