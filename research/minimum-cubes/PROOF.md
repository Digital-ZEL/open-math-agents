# The minimum support of a number cube

Place integers in an *n* × *n* × *n* cube. The **support** is the number of nonzero cells. Fixing two coordinates gives one line, so there are 3*n*² axis-parallel lines. How little support can distinguish all their sums?

> **Every even order.** For *n* = 2*m* with *m* ≥ 1, exactly 6*m*² nonzero cells suffice to give the sums 0 through 3*n*² − 1 once each. Even allowing signed entries and arbitrary distinct sums cannot lower this minimum.

For every order *n* ≥ 2, the minimum when gaps are allowed is 14 at *n* = 3 and ⌊(6*n*² + 1)/4⌋ otherwise. The construction can use nonnegative entries. We also attain these same minima with consecutive sums at every order from 2 to **40**. The unrestricted odd-order question with consecutive sums remains open in this work.

## Why the bound holds

Write *s* for support and *u* for the number of lines with a single nonzero entry. At most one line can be empty. No cell is alone on two lines, since both sums would equal its value. Hence *u* ≤ *s*. Count incidences of nonzero cells and lines.

> 3*s* ≥ *u* + 2(3*n*² − 1 − *u*) ≥ 6*n*² − 2 − *s*.

This gives the claimed rounded bound. For *n* = 3, equality would force one empty line and 13 nonzero cells. Slice perpendicular to that line. In every layer all rows and columns must be occupied, and no cell can be alone in both its row and column. The only possible layer sizes are then 4, 4 and 5 in some order.

Each cell alone in its row or column needs a companion at the same position in a different layer. The three layers together must cover at least eight positions. The nine possible four-cell patterns fail these conditions in combination with a five-cell layer. The file `Masks.lean` checks this finite obstruction, and `Distinct.lean` proves the resulting lower bound. The order-three data attain 14.

## A worked example

Order 14 has 2,744 cells and 588 lines. The theorem needs only 294 nonzero cells. In the atlas, find sum **586**. The line at *x* = 13, *y* = 12 contains 243 and 343 at *z* = 10 and 11, with all other entries zero. Sum zero identifies the one empty line.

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
# Odd orders, allowing gaps

For orders 3, 5, 7 and 9 use the supplied finite examples. For larger odd orders put *n* = 2*q* + 5 with *q* ≥ 3. On each axis keep the first five positions as a core. Divide the remaining positions into *q* outer pairs, numbered modulo *q*. Inside the 5³ core use the 37 marked positions in `shape5.json`, arranged in cycles of lengths 22 and 15. Among the 75 core lines, one is empty. Each point lies alone on one line, and the two-cell lines join precisely the listed neighbors.

## Partition the lines

For *d* = 0 through *q* − 4, let *p* equal 2*d* if 2*d* < *q*, and 2*d* − *q* + 1 − (*q* mod 2) otherwise. Take all outer blocks

> (*i*, *i* + *d*, *i* + *p*) mod *q*, for every *i*.

The three pairwise differences *d*, *p* and *p* − *d* are each injective modulo *q* as *d* varies. For odd *q*, these reduce to *d*, 2*d* and *d*. For even *q*, the two branches of *p* have opposite parity and the last difference is *d* or *d* + 1, increasing across the break. Each projection therefore leaves exactly three unused differences. For *q* = 3 the initial list of blocks is empty.

For each choice of two outer axes, assign the three missing differences in increasing order to core groups {0,1}, {2,3} and {4} on the remaining axis. For each assigned difference *g*, take the two outer pairs indexed by *i* and *i* + *g* for every *i*, together with that core group.

Every fixed outer pair of indices now occurs in one block. Fixing one core position and one outer position also chooses one block, since the core group fixes the difference and either end of a difference determines the other. Two fixed core positions read the original core alone. This accounts for every line without overlap.

## Fill the blocks

In each full block omit the two opposite corners 000 and 111. In each thin 1 × 2 × 2 block use all four cells. These give six-cycles and four-cycles respectively, each vertex alone on one line and paired with its neighbors on the other two. The support is

> 37 + 6[*q*(*q* − 3) + 6*q*] + 4(3*q*) = (3*n*² − 1)/2.

The next page distinguishes these lines and describes the search for consecutive sums.

---
# Label the cycles

Give each cycle of length *r* its own consecutive interval of indices *b* through *b* + *r* − 1, starting at zero and continuing without overlap. List them in order around the cycle. **For even lengths, swap the last two.** Replace each index *j* by the odd number 2*j* + 1.

Every singleton is odd and unique. Every pair sum is even. On one cycle subtract 4*b* + 2 from each pair sum and divide by 2. The resulting numbers are adjacent sums of local indices. For odd *r*, the nonclosing edges give the odd numbers from 1 to 2*r* − 3, and the closing edge gives *r* − 1. For even *r*, replace 2*r* − 5 in that odd list by 2*r* − 4. The closing edge gives *r* − 2, different from 2*r* − 4 since *r* ≥ 4.

Different cycles cannot collide, because their pair sums lie strictly between 4*b* and 4(*b* + *r*). Zero occurs only on the empty core line. The earlier lower bound is attained for all odd orders with distinct sums. On a four-cycle the unswapped indices 0, 1, 2, 3 repeat sum 3. The order 0, 1, 3, 2 avoids that collision.

## Requiring every intermediate sum

For orders 13 through 39 in steps of two, keep the positions and change the labels. Give alternate vertices small values, with one small-small edge on the odd cycle. At a remaining vertex flanked by *a* and *b*, a value *h* accounts for three unused numbers together, namely *h*, *h* + *a* and *h* + *b*. Exact cover chooses one triple per remaining vertex and covers each required number once.

The independent checker reconstructs every axis line directly and compares the sorted sums to the full target interval. It also checks the cycle description and rejects a one-cell perturbation of each stored example. Finite success leaves the general consecutive odd case unresolved.

## Evidence and scope

Lean checks the all-even theorem, the signed lower bound, the three missing differences, the count and the cycle-label separation. The geometric assembly for arbitrary odd order is a written proof. The archive lists the exact Lean receipts and distinguishes directly verified tables. General existence of consecutive sums was already established by [Dukes and Niezen](https://arxiv.org/abs/2106.12306). This study asks how few cells suffice, extending the [original problem](https://mathoverflow.net/questions/162476/). No priority claim is made.
