# Exact minima for consecutive cube sums

Choose a side length *n* ≥ 6 and an integer *a*. Fill an *n* × *n* × *n* array with integers so that its axis-parallel lines have sums *a*, *a* + 1, …, *a* + 3*n*² − 1, each exactly once. Write *s(n,a)* for the least number of nonzero cells. Set

> N = 3n²,   M = ⌈5n²/3⌉,   t = max(a, 1 − N − a),   d = N − t.

Negating all entries preserves the number of occupied cells and interchanges the two starts in this maximum. Define **b = 0** if three divides *n*, and **b = 3** otherwise. Our result gives consecutive ranges of exact values, including both infinite ends.

## Theorem

Set **k = max(0, ⌊(2d + 1 + 3b)/27⌋)**. If *t* > 0 and *k* ≤ *K(n)* as given below, then

> **s(n,a) = M − k.**

For *n* = 6*m* + *r*, with 0 ≤ *r* ≤ 5, use the column for *r*.

| Side | r = 0 | r = 1 | r = 2 | r = 3 | r = 4 | r = 5 |
|---|---:|---:|---:|---:|---:|---:|
| 6 to 11 | 2 | 2 | 3 | 3 | 5 | 6 |
| 12 to 17 | 8 | 8 | 7 | 2 | 2 | 3 |
| 18 onward | 2m² | 2m² | 2m²+1 | 2m²+1 | 2m²+3 | 2m²+4 |

The table records proved ranges. There may be further exact values beyond them. The upper construction has nonnegative entries for positive starts. The lower bound allows arbitrary signs.

## A simple case

At **every side n = 6m**, the theorem applies for **t ≥ 81m² − 12**. At side 6 it gives 58 cells for 69 ≤ *t* ≤ 81, 59 for 82 ≤ *t* ≤ 95, and 60 from 96 onward. At side 60 it gives 5,800 cells at start 8,088 and rises in steps to 6,000.

Earlier work supplied the uniform budget and separated ranges for odd savings at selected sides. This construction includes every saving up to the displayed limit and covers all six residue classes.

---

# Why the bound increases in steps

Work at the positive reflected start *t*. Let *s* be the number of occupied cells. Each of the *N* lines contains at least one. A line with just one occupied cell reveals that cell's value. Distinct sums prevent two such lines from revealing the same cell.

If there are *v* such lines, counting three incidences per occupied cell gives 3*s* ≥ 2*N* − *v*. Call these *v* cells visible. Remove their singleton lines and all lines through the remaining *s* − *v* cells. At least

> N − v − 3(s − v) ≥ 5N − 9s

lines survive. Each has at least two visible cells and all their values are positive. On any *q* surviving lines, select two visible cells apiece. Each visible cell can be used at most twice. Thus twice the sum of the smallest *q* targets is at most the sum of the largest *q* targets.

> **2t + 3q ≤ 2N + 1** for 1 ≤ q ≤ min(N, 5N − 9s).

The identity 9*M* = 5*N* + *b* follows from the two possible square residues modulo three. If *s* ≤ *M* − *k* − 1, take *q* = 9(*k* + 1) − *b*. This is positive and at most *N*. For positive *k* use 3*q* ≤ 2*d* + 28 ≤ 2*N* + 26 ≤ 3*N*. For zero *k*, use *q* ≤ 9. The definition of *k* gives 3*q* > 2*d* + 1, contradicting the inequality.

## The target for the construction

The earlier [uniform construction](../uniform-starts/PROOF.md) settles *k* = 0. Its six-cycle and nine-cycle constructions settle *k* = 1. For *k* ≥ 2 write **c = 9k − b**. Then

> ⌊3c/2⌋ ≤ d < ⌊3(c + 9)/2⌋. Write e = d − ⌊3c/2⌋.

Thus 0 ≤ *e* ≤ 13 for odd *c* and 0 ≤ *e* ≤ 12 for even *c*. We will use *c* cells on cycles. Each provides one singleton, and the adjacent pairs supply *c* more sums. The remaining *N* − 2*c* lines will be grouped in triples.

The table gives *N* ≥ 6*c*. For *m* ≥ 3 the largest possible *c* in each column is 18*m*² plus 0, −3, 6, 9, 24 or 33 respectively. Substitution gives the claim. The first two rows follow directly.

---

# How the pieces fit

A template uses disjoint cycles of cells plus three sets of cells called anchors, fixed offsets and adjustable offsets. A hole of size *h* omits exactly those lines whose two fixed coordinates both lie in the first *h* positions. A full template has no hole.

1. Each cycle cell is alone on one line and shares its other two lines with its two cyclic neighbors. No other cells use these lines.
2. Every other included line receives exactly one anchor. Of the three lines through each anchor, one receives a fixed offset, one an adjustable offset and the third neither. Each offset cell serves three anchors.
3. For side *n* use *k* nine-cycles if *b* = 0. Otherwise use one six-cycle and *k* − 1 nine-cycles.

The finite lists in `tiles.json` and the preceding package satisfy these conditions by direct inspection of the three projections of each cell. The `check_frame` function in `verify.py` performs the checks. In particular, for side 6 there are full pieces with 0, 1 or 2 nine-cycles. At side 6 + *r* with a hole of size *r*, all three choices remain available. Full pieces at sides 6 through 11 attain every positive cycle count through the first row on page one.

## Building all larger sides

For *n* = 6*m* + *r*, group each axis into *m* sets of six and *r* shared positions. For *m* ≥ 3 use an idempotent Latin square *L* of order *m*. Allocate one block at (*i*, *j*, *L(i,j)*) per entry. Enlarge each diagonal block by the shared positions. Use a full piece on the first diagonal and omit the shared hole on the others. The off-diagonal blocks have side six.

A pair of ordinary coordinates belongs to one Latin block, a mixed pair goes to its ordinary diagonal, and a pair of shared coordinates goes to the first diagonal. Thus each line is included once. Only the first diagonal can require a six-cycle. Every other block accepts zero through two nine-cycles, giving the capacity in the last row. When *r* = 0, addition modulo *m* works too, including *m* = 2. For idempotent squares use midpoints at odd orders and the transversal construction on page three of the earlier proof at even orders.

Sides 13 through 15 use direct lists. For 16 and 17 use five groups of three and the order-five Latin square with a two-symbol subsquare from page five of the earlier proof. Merge that subsquare and the shared positions into one full piece of side seven or eight. The three remaining diagonals have the shared hole. All other blocks use full side-three templates.

---

# Labeling all cycles at once

Number the cycle cells with the integers from 0 through *c* − 1. We require the adjacent label sums to cover the half-open interval

> [⌊(c − 1)/2⌋, ⌊3c/2⌋), omitting c − 1 exactly when c is even.

Here is the even case with two nine-cycles. Read each row cyclically, including its closing edge.

| Cycle | Labels in order |
|---|---|
| First | 0, 9, 17, 6, 4, 15, 7, 11, 14 |
| Second | 1, 10, 2, 13, 3, 5, 16, 8, 12 |

The sums are 8 through 26 except 17. Every row for the general construction is specified by `template` in `labels.py` and by the explicit lists in `CycleLabels.lean`. For each of the following cases take the given fixed rows and two additional rows for each integer 0 ≤ *j* < *u* − 1.

| Family | k | c | Lengths of fixed rows |
|---|---|---|---|
| even9 | 2u | 18u | 9, 9 |
| odd9 | 2u − 1 | 18u − 9 | 9 |
| even6 | 2u | 18u − 3 | 6, 9 |
| odd6 | 2u + 1 | 18u + 6 | 9, 6, 9 |

The parameter *u* is at least one. Each variable entry is of the form *Au + B + Dj*. The two proofs of coverage can be reproduced independently.

- The Lean proof sorts the fixed terms and progressions, pairing step-two columns of opposite parity. It shows that a missing target must exceed each successive range, up to the last one. There are exactly *c* positions and *c* edges, so coverage implies uniqueness.
- The integer checker represents a term by a monomial with that exponent and multiplies the difference of the two multisets by 1 − X². Each variable column telescopes because its step is ±1 or ±2. All coefficients indexed by the slope and constant term cancel. This gives exact identities for every *u*.

Place *t* plus the label at each cycle cell. The singleton offsets relative to *t* are [0,*c*). Each double offset is *t* plus the adjacent label sum. Their placement leaves the sets on the next page.

---

# Filling the remaining offsets

Intervals in this section exclude their right endpoint. Use triples **p, p+1, p+w** with each *w* occurring a multiple of three times. Set the fixed cells to 1. Assign three triples of the same width to one adjustable cell, whose value is *w*. Set its three anchors to *t* + *p* for the corresponding triples.

## Odd cycle total c

The unused offsets are [*c*, *N*−*c*−*e*) and [*N*−*e*, *N*). Put *r* = *e* mod 3. For *r* = 0 take consecutive triples. Otherwise set *B* = *N*−2*c*−*L*−(*e*−*r*), with *L* = 18 for *r* = 1 and 27 for *r* = 2. Use these special triples.

| r | Starts p − B | Width w |
|---|---|---|
| 1 | 0, 2, c+4 | c+13 |
| 1 | c+6, c+8, c+10 | 6 |
| 2 | 4, 6, c+20 | c+5 |
| 2 | 0, 2, c+18 | c+8 |

They use the first *r* tail points. Inside the prefix, the remaining runs after *B* have lengths *c* for *r* = 1, and *c*, 6 and 3 for *r* = 2. The initial length *B*−*c* is a nonnegative multiple of three since *c* ≥ 15 and *N* ≥ 6*c*.

## Even cycle total c = 2h

Put *H* = *N*−*c*−*e*−1. The unused offsets are [*c*, *H*), the isolated point *H*+*h*, and [*N*−*e*, *N*). With *r* = *e* mod 3, use the following triples.

| r | Starts p − H | Width w |
|---|---|---|
| 0 | −2h−8, −h−5, −2 | h+2 |
| 1 | −3h+2, −h−3, −2 | 2h+3 |
| 1 | −h−5, −h, −h+2 | 4 |
| 2 | −2h−12, −h−6, −4 | 2h+6 |
| 2 | −2h−10, −2h−8, −2 | 2h+3 |

The next page checks the gaps left by these triples.

---

# Checking the gaps and the cost

For even *c*, the half-length *h* is a multiple of three and is at least nine. Expanding each row on page five covers the isolated point and the first *r* tail points. Within the prefix, before the first special triple and between the resulting occupied runs, the remaining lengths are as follows.

| r | Initial run | Other runs |
|---|---|---|
| 0 | H − 4h − 8 | h, h |
| 1 | H − 5h + 2 | 2h − 9, h − 9 |
| 2 | H − 4h − 12 | h, h − 3 |

All these lengths are nonnegative multiples of three by *H* = *N*−2*h*−*e*−1, *N* ≥ 12*h* and *e* ≤ 12. The remaining tail has length *e*−*r*. Fill every remaining run with consecutive triples.

In both parities the number of triples is (*N*−2*c*)/3. It is divisible by three since *N* and 2*c* have the same remainder modulo nine. Every special width was used in groups of three, so width two also occurs a multiple of three times.

## The exact total

The cycles use *c* cells. Each triple needs one anchor and a third of each of the two kinds of offset cell. Thus the construction occupies exactly

> c + 5(N − 2c)/9 = (5N − c)/9 = M − k.

The lower bound on page two proves optimality. Negation supplies the reflected start without changing the count.

## What was formally verified

Lean checks the lower bound, all four cycle label families, and the complete result at side six for *t* ≥ 69. The general block placement and offset partitions use the arguments above and finite lists checked in Python. They are separate from the Lean proof. Intermediate starts outside the stated ranges at general sides remain open here.

The accompanying `cubes.py` generator checks each line sum. Run `python3 -B cubes.py 12 312 --summary` for a side-12 cube with 232 nonzero cells. Use `verify.py --full` to test the templates, formulas, witnesses and rejection of modified inputs.

This is an independent extension of [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No claim of priority or catalog acceptance is made.
