# How many cells can a cube need?

Choose an integer *a*. Fill an *n* × *n* × *n* cube with integers so that the **3n²** axis-parallel line sums are precisely the numbers from *a* to *a* + 3*n*² − 1. Repeated entries and negative entries are allowed. Write *s(n,a)* for the least possible number of nonzero cells.

> **The uniform answer is ⌈5n²/3⌉.** For every side length *n* ≥ 2 this many cells always suffice, and some starting sums require every one of them. For *a* ≥ 0 the construction uses only nonnegative entries.

Write *N* = 3*n*², *M* = ⌈5*n*²/3⌉ and **t = max(a, 1 − N − a)**. Negating every entry exchanges the two starts in this maximum. Thus one table covers both ends of the integer line.

## Exact answers through side five

Read each row left to right. Each listed boundary is inclusive.

| Side | Minimum as the reflected start t increases |
|---:|---|
| 2 | 6 through 2, then 7 |
| 3 | 14 through 0, then 15 |
| 4 | 24 through 12, 25 through 25, 26 through 38, then 27 |
| 5 | 37 through 0, 38 through 25, 39 through 39, 40 through 52, 41 through 66, then 42 |

## The last two levels at every side ≥ 5

| Side | Exactly M − 1 cells | Exactly M cells |
|---|---|---|
| Divisible by three | N − 26 ≤ t ≤ N − 13 | t ≥ N − 12 |
| Other sides | N − 21 ≤ t ≤ N − 9 | t ≥ N − 8 |

For example, side 14 needs 326 cells at start 579 and 327 at start 580. The first interval ends at 1166 and the second at 1167. Moving the interval by one changes the optimum.

The uniform theorem and the rightmost column have complete Lean proofs. The other results combine Lean, mathematical arguments and finite checks. Page six describes that division. The full function for arbitrary larger sides and intermediate starts remains open here.

---

# Counting the expensive lines

A line containing one occupied cell is a *singleton*. Its sum reveals the value of the cell. A cell cannot be alone on two lines because those sums would agree.

There is at most one empty line. With *s* occupied cells, counting incidences gives 3*s* ≥ 2(*N* − 1) − *s*, so *s* ≥ ⌊*N*/2⌋. With no empty line the lower bound becomes ⌈*N*/2⌉. The earlier free-start theorem improves the first bound at side three to 14.

## A stronger bound as the interval moves

Reflect if necessary and call the positive first sum *a*. Every line is occupied. At least 2*N* − 3*s* lines must be singletons. Call all cells on singleton lines visible. Their values are distinct and at least *a*. Let *v* be their count. The other *s* − *v* occupied cells are hidden and can have either sign.

Discard the *v* singletons and the lines through hidden cells. The number of surviving lines is at least

> N − v − 3(s − v) = N + 2v − 3s ≥ 5N − 9s.

Each surviving line contains at least two visible cells. Select any *q* of these lines and two entries on each. A visible cell can be used at most twice because one incident line was discarded. All entries on the selected lines are positive. Thus twice the sum of the smallest *q* targets is at most the sum of the largest *q* targets.

> 2qa + q(q − 1) ≤ qa + q(2N − q − 1)/2.  
> Hence **2a + 3q ≤ 2N + 1** whenever 1 ≤ q ≤ min(N, 5N − 9s).

At *s* ≤ *M* − 1 use *q* = 9 when three divides *n* and *q* = 6 otherwise. This proves the last column on page one once the construction is supplied. At *s* ≤ *M* − 2, the choices 18 and 15 give the lower bounds for the preceding column.

The Lean proof uses a weighted count. `Weighted.lean` assigns a fee to each line and bounds the payment from each cell. `WeightedBound.lean` sums the two arithmetic progressions and derives the same inequality. It permits signed entries throughout.

---

# Constructing a cube at every side

A Latin square specifies a set of *n*² cells meeting every line exactly once. Call these cells anchors. When three divides *n*, use coordinates modulo *n* and place *a* + 3(*nx* + *y*) at (*x*, *y*, *x* + *y*). At (*x*, *y*, *x* + *y* − 1) put the least residue of *y* − *x* modulo three.

The three lines through each anchor receive offsets 0, 1 and 2 in some order. The sums therefore exhaust the required interval. Exactly two thirds of the offset cells are occupied, giving at most 5*n*²/3 cells in total.

## Joining pieces without collisions

A piece of side *b* with a hole of side *h* uses only lines whose two fixed coordinates do not both lie in the hole. It fills a run of length 3(*b*² − *h*²). The included certificates verify the following pieces for arbitrary starts.

| Piece | Area b² − h² | Cells sufficient |
|---|---:|---:|
| Full sides 2, 3, 4, 5 | 4, 9, 16, 25 | 7, 15, 27, 42 |
| Side 4 with hole 1 | 15 | 25 |
| Side 5 with hole 2 | 21 | 35 |
| Sides 7 and 8 with hole 2 | 45, 60 | 75, 100 |

The last row plus a full side-two cube handles sides seven and eight. For *n* = 3*m* + *r*, with *m* ≥ 3 and *r* = 1 or 2, partition each axis into *m* triples and one shared set of *r* coordinates. Choose a Latin square *L* of side *m* with *L(i,i) = i*. Place ordinary side-three pieces in blocks (*i*, *j*, *L(i,j)*) for *i* ≠ *j*. On the diagonal extend each triple by the shared set. Use a full piece on the first diagonal and a piece with the shared hole on every other diagonal.

Every line belongs to one piece. The Latin property settles lines with two ordinary fixed coordinates. A shared coordinate sends a line to the diagonal of its ordinary coordinate, and two shared coordinates send it to the first diagonal. Assign consecutive runs in sequence. The areas sum to *n*². Only the full diagonal needs rounding, so the costs sum to *M*.

For odd *m* use midpoints modulo *m*. For even *m*, start with side *m* − 1. Replace the entries at (*i*, *i* + 1) by a new symbol and move each displaced symbol to the new row and column. These entries form a transversal. The new diagonal cell takes the new symbol.

---

# Saving one cell near the end

Here *n* ≥ 5, and the start is reflected to *a* = *t*. Put *d* = *N* − *a*. Use a small cycle of cells to supply both low singleton sums and high double sums. The remaining lines will come from triples.

| Side | Cycle length c | d covered here | Reference length R |
|---|---:|---:|---:|
| Divisible by three | 9 | 13 to 26 | 108 |
| Other sides | 6 | 9 to 22 | 75 |

For six cells use positions 001, 011, 010, 110, 100, 101 with labels *a* plus 0, 2, 1, 5, 3, 4. The six pair sums are 2*a* plus 2, 3, 4, 6, 7, 8. These cells use precisely the twelve lines of the side-two corner, meaning all lines with both fixed coordinates in {0,1}.

For nine cells use 211, 011, 012, 022, 122, 120, 220, 200, 201 with labels *a* plus 0, 5, 1, 6, 2, 7, 3, 8, 4. They meet eighteen lines and their pair sums run from 2*a* + 4 to 2*a* + 12.

## Filling every remaining sum

Page five constructs three sets of cells. Each remaining line meets one anchor. Each anchor sees an offset of one on one line, an adjustable offset on a second line and no offset on the third. A cell bearing an adjustable offset *w* serves three anchors, so the triples of sums have shape **b, b + 1, b + w** with each *w* used a multiple of three times.

For each *d* in the table, `sharp/offsets.json` partitions the offsets from 0 through *R* − 1 after removing 0 through *c* − 1 and the pair offsets *R* − *d* plus the listed increments. The checker expands every triple, checks coverage without repetitions and checks the multiplicities.

For a larger side let Δ = *N* − *R*. Add Δ to each reference triple. The pair offsets move by Δ too. Fill the new gap from *c* through *c* + Δ − 1 with consecutive triples. Since Δ is divisible by nine, this preserves all multiplicities. Add *a* to the triple starts. Each group of three triples with a common *w* goes to one adjustable cell and its three anchors.

This uses *c* + 5(*N* − 2*c*)/9 = *M* − 1 cells. At *d* = 22 in the six-cycle case it proves an upper bound. Page two proves optimality on the narrower ranges stated on page one.

---

# Why the offsets fit

A template consists of anchors and two sets of offset positions. Each allowed line meets exactly one anchor. For each color, the three lines through each anchor meet exactly one point of that color in total. The two colors use disjoint lines. These are incidence conditions, independent of labels. `frontier.py` checks all three before assigning numbers.

The construction for multiples of three on page three supplies a full template at sides three and six. The positions with residue one form the first color and those with residue two form the second. The small templates below are explicit lists in `frame/` and `sharp/`. Permuting coordinates moves any hole to the required location.

## Nine-cycle complement

At sides six and nine use `sharp6.json` and `sharp9.json`. For *n* = 3*m* with *m* ≥ 4, take a Latin square of side *m* containing a side-two subsquare on its first two symbols. Use the side-six template on the first two triples of coordinates, and full side-three templates on all the other Latin blocks. The complement then omits precisely the eighteen cycle lines.

For even *m*, use addition in the product of cyclic groups of orders *m*/2 and two. For odd *m*, put *k* = *m* − 2. Start with the midpoint square modulo *k*. Replace the two transversals *y* = *x* + 1 and *y* = *x* + 2 by two new symbols, respectively. Put their displaced values into the corresponding new rows and columns. Fill the new corner with the order-two Latin square. This keeps the old diagonal fixed.

## Six-cycle complement

Each case leaves one side-two hole. The same line allocation as on page three applies to blocks of side six. Off-diagonal blocks always use full templates.

- At sides 5, 7, 8, 10 and 13 use direct templates with a side-two hole.
- For *n* = 3*m* + 2 with *m* ≥ 3, put a side-five template with the same shared side-two hole on **every** diagonal.
- For *n* = 6*m* + *h*, *h* = 1 or 4 and *m* ≥ 3, use groups of six. The first diagonal has a hole of side two inside its ordinary group. The other diagonals omit the shared set of size *h*.
- At 16 use five triples and one shared coordinate. In the order-five square just constructed, the first two groups form a subsquare. Fill those groups and the shared coordinate by a side-seven template with a side-two hole. The other three diagonal blocks use side four with the shared coordinate omitted.

---

# Small sides and verification

At side three start with two cyclic Latin squares. Put 3(3*x* + *y*) + *a* + *r* at *z* = *x* + *y* and the residue of *y* + 2 − *x* modulo three minus *r* at *z* = *x* + *y* + 2. Use *r* = (−*a*) mod 3 if the interval includes zero, and zero otherwise. The first square then loses one anchor exactly in the first case. The second has six occupied cells. If no line is empty, the layer argument in `Shape3.lean` forces at least 15 cells. The full proof uses the earlier lower bound of 14.

## The four remaining exclusions

For sides four and five the included witnesses and the general inequalities leave just four possible improvements after reflection. The public proof package separates these from the Lean reductions.

| Side | Start | Cells ruled out | Check |
|---|---:|---:|---|
| 4 | 26 | 25 | Plane enumeration and a direct argument |
| 4 | 39 | 26 | Plane enumeration |
| 5 | 26 | 38 | Two cells have at most two common neighbors |
| 5 | 53 | 40 | Three projections and a finite geometry check |

At side four equality or near equality forces every line to contain one or two occupied cells. The checker enumerates the compatible planes and bounds the sum of the lines containing two visible cells by their degrees. At side five and start 53 equality separates 15 low cells from the other 25 occupied cells. Counting the two types of coordinate pairs reduces the proof to 63,902 projection triples. See `endpoints/` for the arguments, reductions and executable checks.

## What the formal proof establishes

`NumberCube.minimax` proves the least support budget for all intervals at every order. `tail_minimum` proves the entire final level. `last_third` proves the exact preceding endpoint at multiples of three from six onward. `three_minimum` gives all starts at side three. `four_table` and `five_table` give the upper bounds and exact values away from the marked starts and their reflections. The two `from_endpoints` results state the remaining assumptions explicitly. The larger preceding bands use the constructive proof on pages four and five.

This is an independent optimization extension of the existence question in [MathOverflow 162476](https://mathoverflow.net/questions/162476/). It carries no claim of catalog acceptance or priority.
