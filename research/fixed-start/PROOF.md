# When does the minimum change?

Fill an *n* × *n* × *n* cube with integers, allowing repeats and negative entries. Prescribe an integer *a*. The 3*n*² axis-parallel lines must have distinct sums from *a* to *a* + 3*n*² − 1. How few cells can be nonzero? The answer can change when we move the interval by one.

> **Theorem 1.** At order two the minimum is **six** if −13 ≤ *a* ≤ 2. It is **seven** for every other starting integer.

## Why six cells can fail

Among three zeros, two would have the same parity of coordinate sum. They would differ in two coordinates and share a neighbor. The two lines to that neighbor would have equal sums. Thus at least six cells are occupied.

Take *a* ≥ 3 and suppose six cells suffice. The zeros cannot be adjacent, since zero is outside the interval. They cannot differ in two coordinates either. They must be opposite corners. The other six vertices form a cycle. Each of their values occurs alone on one line, so these six values are distinct integers at least *a*. Each remaining line adds two neighboring values.

The twelve sums count each cell three times. The six values therefore total 4*a* + 22. Their least possible total is 6*a* + 15, so *a* ≤ 3. At *a* = 3 their total must be 34, just one above the least possible 33. The values must be 3, 4, 5, 6, 7 and 9. Now three required sums conflict.

| Sum | Forced neighbors | Reason |
| --- | --- | --- |
| 8 | 3 and 5 | Only available pair of distinct labels |
| 14 | 5 and 9 | Only available pair of distinct labels |
| 12 | 3 and 9 | Both neighbors of 5 are taken, ruling out 5 and 7 |

These three edges would form a triangle. Every edge flips parity, so this is impossible. Negating all eight entries reflects *a* to −11 − *a*. This also excludes every *a* ≤ −14.

## How to attain the bounds

For *a* ≥ 3 use the following entries in binary order 000, 001, …, 111, with the last coordinate changing fastest. Only the first cell is zero.

> 0, &nbsp; *a*, &nbsp; *a* + 4, &nbsp; 3, &nbsp; *a* + 2, &nbsp; 8, &nbsp; 7, &nbsp; *a* − 2.

At *a* = 2 the formula has a second zero. Increasing *a* adds the same amount to every odd-parity corner. Each line meets one such corner. See page 2 for the other examples.

---
# The eight small constructions

Read each block of four entries as a layer at a fixed *x*, with coordinates *yz* in order 00, 01, 10, 11. Adding the ends of each edge gives the twelve integers from *a* to *a* + 11 once each. Negating these examples supplies the starts −13 through −6, completing Theorem 1.

| First sum | Layer at x = 0 | Layer at x = 1 |
| --- | --- | --- |
| −5 | 0, −5, −3, 1 | 2, 4, 3, 0 |
| −4 | 0, −4, −2, 1 | 2, 4, 5, 0 |
| −3 | 0, −3, −1, 1 | 2, 6, 5, 0 |
| −2 | 0, −2, 4, 1 | 6, 2, 3, 0 |
| −1 | 0, −1, 3, 1 | 2, 6, 7, 0 |
| 0 | 0, 0, 1, 2 | 4, 6, 4, 5 |
| 1 | 0, 1, 5, 2 | 4, 8, 6, 0 |
| 2 | 0, 2, 6, 3 | 4, 8, 7, 0 |

## A necessary condition at every even order

**Theorem 2.** Let *s* = 3*n*²/2 be integral and positive. If *s* occupied cells suffice, then both 2*a* and −2(*a* + 2*s* − 1) are at most *s* + 1.

For the first inequality take *a* > 0, since otherwise it is automatic. No line can be empty. At most *s* of the 2*s* lines can have just one occupied cell, since a cell alone on two lines repeats a sum. Counting the 3*s* incidences forces exactly *s* such lines and two occupied cells on every other line. Thus all *s* values are distinct line sums. The least *s* sums give a lower bound on the total of the cells. Counting each cell three times gives the exact total.

> 3(*sa* + *s*(*s* − 1)/2) ≤ *s*(2*a* + 2*s* − 1).

Cancel *s* and rearrange to obtain 2*a* ≤ *s* + 1. Negation gives the other inequality. At order four, for example, 24 cells cannot work for a start of 13 or −60.

## A smaller upper bound for every order

Let *m* be the minimum for a start of zero at order *n* ≥ 2. The [previous proof](https://github.com/Digital-ZEL/open-math-agents/tree/ff27f7941b34fc9f4d0ed004eb0c7e28ed61ac28/research/certified-cubes) gives *m* = ⌊3*n*²/2⌋, except for 14 at order three. For each offset *b* modulo *n*, select cells with *z* = *x* + *y* + *b* modulo *n*. The *n* selections partition the cube. One contains at least ⌈*m*/*n*⌉ occupied cells.

Add *a* to that selection. Every line gains *a* exactly once, and the support is at most **m + n² − ⌈m/n⌉**. Cancellation can save more. The [Lean proof and interactive examples](https://github.com/Digital-ZEL/open-math-agents/tree/fixed-start-20261227/research/fixed-start) include both bounds. Exact minima for arbitrary starts at higher orders remain open here.
