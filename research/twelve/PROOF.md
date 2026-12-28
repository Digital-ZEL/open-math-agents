# The last gap on side twelve

A 12 × 12 × 12 cube has 432 axis-parallel lines. To give them the sums **297 through 728** exactly once takes **230 nonzero cells**. Raising every target by one requires 231. Entries may be any integers, including negative ones.

## The answer for every interval

Let *a* be the first target. Negation exchanges *a* with −431 − *a*, so use the larger start *t* = max(*a*, −431 − *a*). Put *k* = max(0, ⌊(865 − 2*t*)/27⌋).

> The minimum is **max(216, 240 − k)**.

| Reflected start t | Minimum | What changes |
|---|---:|---|
| −215 to 108 | 216 | Smallest possible support |
| 109 to 122 | 217 | First increase |
| 285 to 297 | 230 | Includes the former gap |
| 298 to 311 | 231 | One more cell |
| 420 and above | 240 | No further increase |

## Why fewer cells cannot work

Write *N* = 3*n*² at side *n*. Call a nonzero cell visible if it is alone on some line. It cannot be alone twice because the sums are distinct. For support *s* with *v* visible cells, at most one empty line gives 3*s* ≥ 2(*N* − 1) − *v*. Since *v* ≤ *s*, this implies *s* ≥ ⌊*N*/2⌋.

For positive *t* every line is occupied, so *v* ≥ 2*N* − 3*s*. Discard the singleton lines and all lines through the *s* − *v* hidden cells. At least *r* ≥ *N* − 3*s* + 2*v* ≥ 5*N* − 9*s* lines remain, each with at least two visible cells. Their values are positive singleton targets.

Select two cells per remaining line. Each value can occur at most twice. Thus twice the sum of the smallest *r* targets is at most the sum of the largest *r*. For *r* > 0 this gives **2t + 3r ≤ 2N + 1**. At side twelve, *s* < 240 − *k* would give *r* ≥ 9(*k* + 1), violating the inequality.

## Attaining the bound

Lean checks 635 explicit cubes from *t* = −215 through 419. At 297 there are 174 singleton and 258 double lines. The 90 lines joining two visible cells form two cycles of each length 24, 14 and 7. The earlier general construction supplies 240 cells for all *t* ≥ 420.

---

# From one cube to infinitely many

Start with a cube in which every line contains one or two nonzero cells, at least one visible. For any positive odd integer *m*, put *W* = *m*² and *h* = (*W* − 1)/2. The following construction changes the side, first sum and support together.

> **(n, a, s) → (mn, Wa − h, Ws)**

## Three permutations

Join visible cells sharing a double line. Each has degree at most two because one line is already a singleton. Color them greedily with three colors. At each step at most two colors are forbidden.

For *i* = 0, …, 2*h*, assign the three colors the deviations

- *A* = *i* − *h*,
- *B* = *i* for *i* ≤ *h*, and *i* − *W* otherwise,
- *C* = −*A* − *B*.

Each lists every integer from −*h* to *h* once. For *C* the first segment runs from *h* down to −*h* by twos, and the second from *h* − 1 down to 1 − *h* by twos, empty when *h* = 0. Any two different colors sum to the negative of the third, also a permutation. Give hidden cells deviation zero.

## Placement inside each block

Replace each nonzero value *b* at (*x*, *y*, *z*) by *W* entries. For 0 ≤ *u*, *v* < *m*, use *i* = *mu* + *v* and place *Wb* plus its deviation at

> **(mx + u, my + v, mz + ((u + v) mod m)).**

All other entries are zero. The blocks are disjoint. No value vanishes since |*Wb*| ≥ *W* > *h*.

Any two inner coordinates determine the third uniquely. Hence each old line has *W* corresponding new lines, and on each the same index *i* is used in every block. As those two inner coordinates vary, every *i* occurs once. A singleton contributes one permutation. A double contributes either one permutation plus zero or the sum of two different permutations.

Thus each old sum *L* becomes exactly **WL − h through WL + h**. Successive blocks are adjacent because *W* = 2*h* + 1. Together they give all *WN* required sums without repetition.

---

# When the larger cube is optimal

If the seed uses *N*/2 cells, the larger cube uses *WN*/2 and meets the universal lower bound. This applies even to signed intervals whenever the placement hypotheses hold.

## A test for other supports

Reflect the seed to positive start *t* when possible. Reflection commutes with the change of start since 1 − *WN* − (*Wa* − *h*) = *W*(1 − *N* − *a*) − *h*. Define

> **q = 5N − 9s** and **δ = 2N + 1 − 2t − 3q**.

Suppose *t* ≥ 1, 0 ≤ *q* ≤ *N* − 9 and **Wδ < 27**. A solution with at most *Ws* − 1 cells would leave at least *Wq* + 9 lines in the counting argument. Applying its inequality at start *Wt* − *h* gives

> 2(*Wt* − *h*) + 3(*Wq* + 9) ≤ 2*WN* + 1, hence *Wδ* ≥ 27.

This contradiction proves optimality. When δ = 0 and *q* > 0 the seed geometry is automatic. The counting inequalities force *r* = *q* and *v* = 2*N* − 3*s*. Every nonsingleton must be double and all three lines per hidden cell must be distinct across hidden cells. So every line contains a visible cell.

## Examples and scope

| Seed side, start, support | Factor | New side | First sum | Minimum |
|---|---:|---:|---:|---:|
| 6, 41, 55 | 3 | 18 | 365 | 495 |
| 12, 108, 216 | 3 | 36 | 968 | 1,944 |
| 12, 122, 217 | 3 | 36 | 1,094 | 1,953 |
| 12, 297, 230 | 5 | 60 | 7,413 | 5,750 |

Among the checked seeds on sides 2 through 12, 46 positive starts above half support have δ = 0. They work for every odd factor. At 297 on side twelve, δ = 1, so factors three and five work. Seven falls outside this test.

Lean proves the full side-twelve formula, the centered permutations and the scaled lower bound. The general placement argument is given here in writing. The accompanying program checks the seed geometry and constructs the larger cubes. Many starts on larger sides remain unresolved.
