# Exact minima near half the line count

An integer cube of side nine has 243 axis-parallel lines. To make their sums exactly **122 through 364** takes **126 nonzero cells**. Even allowing negative entries, 125 cannot suffice. We prove the same proportion for an infinite family of sides and give a formula for a continuous range of first sums.

Let *s(n,a)* be the minimum support when the sums are the consecutive integers beginning at *a*. Throughout, *n* ≥ 6. Define

> N = 3n²,   M = ⌈5n²/3⌉,   t = max(a, 1 − N − a),   T = ⌈N/2⌉.

Negating the cube swaps the two possible starts in the maximum. Let *b* be 0 if three divides *n*, and 3 otherwise. Put

> k = max(0, ⌊(2(N − t) + 1 + 3b)/27⌋).

## Theorem for sides divisible by nine

For **n = 9m**, with *m* ≥ 1, the following two statements hold.

1. At **t = T − 3j**, for *j* = 0, 1, 2, 3, 4, the minimum is **126m² = 14n²/9**.
2. At **every t ≥ T + 28**, the minimum is **M − k**.

| Side | Five reflected starts t | Minimum there | Continuous range | Minimum at its start |
|---|---|---:|---|---:|
| 9 | 110, 113, 116, 119, 122 | 126 | 150 onward | 129 |
| 18 | 474, 477, 480, 483, 486 | 504 | 514 onward | 507 |
| 90 | 12,138 to 12,150 in steps of 3 | 12,600 | 12,178 onward | 12,603 |

At side nine the range beginning at 150 has seven successive minima, from 129 through 135. At start −364 the reflected start is 122, so 126 cells suffice and are necessary. The theorem leaves gaps. For example, it gives no exact minimum at 149.

## What changes at other sides

For all sufficiently large *n* we reach a continuous range beginning at **3n²/2 + O(n)**. The [preceding bound](../staircase/PROOF.md) began at 9n²/4 + O(n). The next page gives the finite thresholds. Our constructions at positive starts use nonnegative entries.

---

# A formula for every side

For **t > 0** the exact minimum is **M − k** whenever **0 ≤ k ≤ K(n)**. The last column below adds individual values of *k* outside this continuous range. A positive *k* corresponds to all integer starts in the inclusive interval

> N − ⌊3(c + 9)/2⌋ + 1 ≤ t ≤ N − ⌊3c/2⌋,   where c = 9k − b.

| n | K(n) | Additional k |
|---|---:|---|
| 6, 7, 8, 9 | 2, 2, 3, 6 respectively | At 9 use the five starts on page one |
| 10, 11, 12 | 5, 7, 9 respectively | 7 at side 10 and 10 at side 11 |
| 13, 14 | 9, 7 respectively | 11 at side 13 and 9, 10, 11 at side 14 |
| 15, 16, 17 | 15, 15, 17 respectively | 18 at side 15 and 20 at side 17 |
| 19 through 26 | 18, 19, 19, 21, 22, 32, 32, 33 | — |

For **n = 9m** use **K(n) = 9m² − 3** including at 9 and 18. The five starts on page one have *k* = 9*m*². Only the specified starts of that level are included.

For **n = 9m + h**, *m* ≥ 3 and 1 ≤ *h* ≤ 8, put

> K(n) = max(K₀(n), 9m(m − 1) + (m − 1)D(h) + K(9 + h)).

Here *K₀(n)* is the earlier limit. Write *n* = 6*u* + *r*. For these sides *K₀(n)* equals 2*u*² plus the entry indexed by *r* in (0, 0, 1, 1, 3, 4), starting at index zero.

| h | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| K(9 + h) | 5 | 7 | 9 | 9 | 7 | 15 | 15 | 17 |
| D(h) | 6 | 9 | 9 | 9 | 9 | 12 | 9 | 6 |

In particular *K(n)* = *n*²/9 + O(*n*), giving the stated asymptotic threshold by substitution. At side 15 the continuous range starts at 460 with 360 cells. At side 17 it starts at 630 with 465 cells.

## How the proof is divided

We reuse the signed lower bound and cycle labels. A new placement on side nine realizes nine cycles. Smaller placements fill out the continuous range. A change in the final arithmetic partition permits denser placements than before.

---

# Why fewer cells cannot work

Work at the reflected start *t* > 0. Let *s* be the number of occupied cells and *v* the number of lines with just one occupied cell. Such a line reveals the value of its cell. No cell can be revealed twice since the line sums are distinct. Counting incidences gives 3*s* ≥ 2*N* − *v*.

Remove those *v* lines and all lines through any of the *s* − *v* unrevealed cells. At least *N* − 3*s* + 2*v* ≥ 5*N* − 9*s* lines remain. Each contains at least two revealed cells, all positive. On any *q* remaining lines select two of these cells apiece. Each revealed value occurs at most twice in the selection, since its singleton line was removed.

Twice the sum of the smallest *q* targets is therefore no larger than the sum of the largest *q* targets. Simplifying gives

> 2t + 3q ≤ 2N + 1.

If *s* ≤ *M* − *k* − 1, then at least *q* = 9(*k* + 1) − *b* lines remain, using 9*M* = 5*N* + *b*. But this positive *q* violates the displayed inequality by the definition of *k*. Thus *s* ≥ *M* − *k* for all integer entries. At the five starts of page one, substitution gives *M* − *k* = 135*m*² − 9*m*².

**A boundary case.** At side six and start 68, a 57-cell cube would have *v* ≥ 45. The inequality forces at most 27 remaining lines, so 108 − 171 + 2*v* ≤ 27. Thus *v* = 45, and the other 63 lines must each contain exactly two cells since they account for 126 incidences. Whether such a cube exists remains open here.

## What a matching cube needs

The earlier result handles *k* = 0, 1. For larger *k* use *k* cycles of length nine if *b* = 0. Otherwise replace one by a cycle of length six. The cycles contain *c* = 9*k* − *b* cells. Each cell is alone on one line and shares the other two lines with its cyclic neighbors. This accounts for 2*c* lines.

For each remaining line place one **anchor**, a cell on that line. Of the three lines through each anchor, one also contains a fixed offset cell, one an adjustable offset cell, and one has no offset. Each offset cell serves three distinct anchors. All these cells are distinct. We call such a placement a template.

A hole of size *h* means that lines whose two fixed coordinates are both among the first *h* positions are omitted. All other requirements remain. A line is identified by its direction and its two fixed coordinates. This lets us combine templates by partitioning pairs of coordinates.

---

# Nine cycles in a block of side nine

Write the three coordinates as (*i,u*), (*j,v*), (*l,w*), with all indices in the field of three elements. Define

> d = l − i − j,   p = 2ij,   q = 2il − i²,   r = (l − j)² − 1.

Then *p* + *r* − *q* = *d*² − 1. Each of *p*, *q*, *r* depends only on the two block indices for its projection.

## Place the cycles

For each *i,j* use the block with *d* = 0. Start with this cyclic list of inner coordinates, written as three digits per cell.

> 211, 011, 012, 022, 122, 120, 100, 200, 201.

Add (0, *p*, *q*) to each inner triple. Before translation, the omitted pairs are exactly *v* = *u*, *w* = *u*, *w* = *v* − 1 in the respective projections. This follows by reading the list. After translation the omitted pairs satisfy, respectively,

> v = u + p,   w = u + q,   w = v + r.

For the last equation use *q* − *p* − 1 = *r* at *d* = 0. The nine blocks partition the ordinary pairs of block indices. Thus the cycles use 162 distinct lines.

## Cover all 81 remaining lines

At *d* = 1 the three equations are consistent. In each such block put an anchor at each of the three simultaneous solutions. Any omitted pair specifies the missing block index uniquely at *d* = 1 and then the missing inner coordinate uniquely. The resulting 27 anchors each serve three lines.

At *d* = 2 the equations are again consistent. Use all three solutions as fixed offsets when *i* − *j* = 0 and as adjustable offsets when *i* − *j* = 1. Use none when *i* − *j* = 2.

From an anchor, moving to *d* = 2 along its three lines changes the respective block indices by −1, −1 or +1. The three resulting values of *i* − *j* are the original difference minus one, plus one and unchanged. Exactly one of each kind of offset is present. Each offset serves distinct anchors, since two different cells share at most one line. This proves the template conditions with nine offsets of each kind.

---

# Combining the templates

A block of side nine accepts **0, 1, 2, 3, 4, 5, 6 or 9** cycles. The first four placements are in the earlier package. The next three are explicit lists in `three.json`. Page four gives the last one. For *L* such blocks all totals from 0 through 9*L* − 3, plus 9*L*, are attainable. Divide by nine and replace a remainder of 7 or 8 by 6 + 1 or 6 + 2. There is room for the extra block precisely when needed in this range.

At *n* = 9*m* divide each axis into *m* groups of nine. Use one block at every (*i*, *j*, *i* + *j* mod *m*). Every fixed pair belongs to one block. Apply the previous paragraph with *L* = *m*².

## Shared positions

For *n* = 9*m* + *h* with *m* ≥ 3 and *h* positive, use an idempotent Latin square of order *m* as in the [earlier construction](../uniform-starts/PROOF.md). Enlarge all diagonal blocks by the same *h* positions. Use a full template on the first diagonal and omit the shared hole on all others. Ordinary pairs have one Latin block, mixed pairs have one diagonal, and shared pairs have the first diagonal.

Every diagonal with a hole accepts either *D(h)* cycles by `extra.json` or zero by the following rule. Divide its nine ordinary positions into three triples. Use the smaller square *l* = *i* + *j* modulo three. Divide the shared positions into three groups of size at most three. Assign group *z* to entries *j* − *i* = *z*. Each class meets each row, column and symbol once since *l* = 2*i* + *z*. For group size *g* ≤ 2 use the earlier side 3 + *g* template with hole *g*. For size three use three full side-three templates, each replacing exactly one of the ordinary triples by the shared triple, once per axis. Each ordinary or mixed pair appears exactly once.

## Counting the choices

There are *L* = *m*(*m* − 1) off-diagonal blocks. The full first diagonal contributes 1 through *F* = *K*(9 + *h*). Since *F* ≥ 3, adding these choices to the off-diagonal totals gives every integer from 1 through 9*L* + *F*. The intervals obtained by activating successive remaining diagonals overlap since *D(h)* ≤ 12 and *L* ≥ 6. This proves the claimed range of placements.

[BlockCounts.lean](BlockCounts.lean) formalizes both the list of possible totals for ordinary blocks and the allocation with shared diagonals. It also checks that the two thresholds on page one give the required cycle counts. The geometric placement is a separate step.

The full lists in `extra.json` supply the additional small-side cases on page two. The function `frame` in `verify.py` checks each pair, adjacency and offset incidence directly. It requires exactly one six-cycle in a positive full count when three does not divide the side. All other cycles have length nine.

---

# Assigning the values

Write *e* = *N* − *t* − ⌊3*c*/2⌋. It ranges from zero to 13 for odd *c*, or to 12 for even *c*. The [cycle label theorem](../staircase/CycleLabels.lean) places the labels 0 through *c* − 1 once on the cycles. Adjacent sums fill the half-open interval [⌊(*c* − 1)/2⌋, ⌊3*c*/2⌋), omitting *c* − 1 just when *c* is even. Add *t* to every cell label. The singleton offsets relative to *t* are [0,*c*), and the double offsets are *t* plus the adjacent sums.

We partition the unused offsets into triples **p, p + 1, p + w**, with widths *w* occurring in multiples of three. For each adjustable cell assign three triples of the same width to its three anchors. Give that cell value *w*, the anchors their respective *t* + *p*, and all fixed offsets value 1.

## The required space

The following argument uses **N ≥ 3c + 36** except at the five special starts. At multiples of nine, the continuous range gives *N* − 3*c* ≥ 81. The finite rows on page two give at least 36 by substitution, including the additional levels. For *m* ≥ 3 and *h* positive, the new limit gives

> N − 3c ≥ (243 + 54h − 27D(h))m + 3h² + 27D(h) − 27K(9 + h).

Each coefficient of *m* is positive and substitution of *m* = 3 gives at least 390. The previous limit already has *N* ≥ 6*c* for *k* ≥ 2, with *c* ≥ 15.

## Odd c

The unused sets are [*c*, *N* − *c* − *e*) and [*N* − *e*, *N*). Set *r* = *e* mod 3. When *r* = 0 both lengths are divisible by three, so consecutive triples suffice. This also works for *N* = 3*c* and *e* = 0, 3, 6, 9, 12 at the five special starts.

Otherwise set *L* = 18 for *r* = 1 and 27 for *r* = 2, and *B* = *N* − 2*c* − *L* − (*e* − *r*). Use the [earlier triples](../staircase/PROOF.md) listed below.

| r | Starts p − B | Width w |
|---|---|---|
| 1 | 0, 2, c+4 | c+13 |
| 1 | c+6, c+8, c+10 | 6 |
| 2 | 4, 6, c+20 | c+5 |
| 2 | 0, 2, c+18 | c+8 |

The only space condition is that the initial run have nonnegative length *N* − 3*c* − *L* − (*e* − *r*). For *r* = 1, *L* = 18 and *e* − *r* ≤ 12. For *r* = 2, *L* = 27 and *e* − *r* ≤ 9. This proves the condition under the new bound.

---

# Even totals and the final count

Let *c* = 2*u*, so *u* ≥ 9 is a multiple of three. Put *H* = *N* − *c* − *e* − 1. The unused sets are [*c*, *H*), the isolated point *H* + *u*, and [*N* − *e*, *N*). For *N* ≥ 3*c* + 36 and *r* = *e* mod 3, take these triples before filling the remaining runs consecutively.

| r | Starts p − H | Width w |
|---|---|---|
| 0 | −2u−8, −u−5, −2 | u+2 |
| 1 | −u−3, −2, −2u−7 | 2u+3 |
| 1 | −9, −7, −u−5 | 4 |
| 2 | −2u−12, −u−6, −4 | 2u+6 |
| 2 | −2u−10, −2u−8, −2 | 2u+3 |

The triples cover the isolated point and first *r* tail points. The prefix gaps are as follows. For example, at *r* = 1 the used runs relative to *H* are [−2*u*−7, −2*u*−5), [−*u*−5, −*u*) and [−9, 0).

| r | First gap | Other gaps |
|---|---|---|
| 0 | H − 4u − 8 | u, u |
| 1 | H − 4u − 7 | u, u − 9 |
| 2 | H − 4u − 12 | u, u − 3 |

All lengths are divisible by three. Since *H* − 4*u* ≥ 36 − 12 − 1 = 23, they are nonnegative. The tail has *e* − *r* points left.

## The five special starts

Now *N* = 3*c*, *u* ≥ 162 and *e* = 0, 3, 6, 9 or 12. Relative to *H* use **−u−14, −9, −7** with width **4**, and **−u−12, −u−6, −2** with width **u+2**. They use the isolated point and the runs [−*u*−14, −*u*−9), [−*u*−6, −*u*−4), [−10, 0). The prefix gaps have lengths *u* − 15 − *e*, 3 and *u* − 6. All remaining lengths are nonnegative multiples of three.

In both parities (*N* − 2*c*)/3 is divisible by three since *N* ≡ 2*c* modulo nine. All special widths come in threes, so width two does too. Counting cycle cells, anchors and the two kinds of offsets gives

> **c + 5(N − 2c)/9 = (5N − c)/9 = M − k.**

This attains the lower bound. Lean checks the side-nine result and the general lower bound. The larger placements and partitions use this written proof and explicit finite checks.
