# Excluding 222333 by counting common neighbors

Continue the [112-edge reduction](rows112.md) for order 28, maximum degree nine and 40 residual edges. We exclude 222333. The only candidates left by this argument are **123333 and 1333333**, padded with fours to length eighteen. In particular there must be a row of weight one.

## At least thirteen edges among the fours

Suppose the light set L has three twos and three threes. Write B for the twelve fours and let p and e be the numbers of edges inside L and B respectively. Every five rows have weight plus induced edges at least sixteen. Omitting one row from L requires at least three edges when omitting a two and four when omitting a three. Summing gives 4p ≥ 21, hence p ≥ 6.

Adjoin the pivot and one light row to B. Summing the fourteen-vertex bound over all six light rows gives

    6e + (40−p−e) ≥ 96,

so e ≥ 13.

## A strengthened row-pair bound

Use **all nine columns**. Let b_i count rows of B in column i, and let x_ij count rows of B in both columns i,j. Put

    X = Σ_i binom(b_i,2),     Y = Σ_{i<j} binom(x_ij,2).

The support of a row of B is the four owners seeing it. On each unordered pair of rows in B write m for their support intersection size. As in the [row count](rows112.md), summing 1−m+binom(m,2) gives 66−X+Y. The summands for m = 0,1,2,3,4 are 1,0,0,1,3.

Let P count pairs having a common neighbor inside B and D count pairs with identical support. An edge requires m = 0. A common neighbor forces m ≥ 3 since both supports lie in the same complement of size five. Identical supports contribute three even if already counted in P. Thus

    e + P + 2D ≤ 66−X+Y.

We have P ≥ e−6. Indeed, write d_v for degree inside B. At a nonisolated vertex v the number of other vertices sharing a neighbor with v is at least the average over neighbors u of d_u−1. Sum over v. Each edge contributes d_u/d_v + d_v/d_u ≥ 2 before subtracting one per nonisolated vertex, so 2P ≥ 2e−12. Consequently

    2e + 2D ≤ 72−X+Y.

## Finite column check

Repeat steps 1 and 2 of the [column enumeration](rows112.md) with multiplicities 3,3,12 for weights 2,3,4. Require 6,9,48 occurrences respectively. The initial 537 type multisets reduce to 28. For a large column i use its step 2 cap c_i, and take c_i = 18 for a smaller column. If a_iv counts entries of weight v in column i, use

    h_ij = min(b_i, b_j, min(c_i,c_j) − Σ_{v=2,3} max(0,a_iv+a_jv−3)).

This bounds x_ij because the two columns must share at least the subtracted number of light rows.

For each i separately maximize Σ_{j≠i} binom(x_ij,2) with 0 ≤ x_ij ≤ h_ij and sum 3b_i. Each four in that column has three other occurrences. Fill the largest capacities first, since transferring one unit from a smaller positive entry to a larger entry increases the objective whenever allowed, and the entries can be sorted to match descending capacities. Sum the nine maxima and take half rounded down to get Y*. Two implementations, one filling capacities and one using integer dynamic programming, gave the same counts:

| Upper bound floor((72−X+Y*)/2) on e | 8 | 9 | 10 | 11 | 12 | 14 |
|---|---:|---:|---:|---:|---:|---:|
| Multisets | 1 | 4 | 11 | 1 | 7 | 4 |

For the four cases left, all h_ij are at most three. Here are the b_i in column type order (length then lexicographic).

| Counts | X | Y* |
|---|---:|---:|
| 3 3 5 5 5 7 7 6 7 | 114 | 71 |
| 3 3 5 5 6 7 7 6 6 | 113 | 70 |
| 3 3 6 5 5 7 7 6 6 | 113 | 70 |
| 3 3 5 5 5 7 7 7 6 | 114 | 71 |

## Closing the four cases

If D = 0, a pair with a common neighbor has distinct supports with union of size five. Its common neighbor has exactly the complementary support and is unique. Thus P = Σ_v binom(d_v,2) ≥ 16 by balancing at least 26 degree units among twelve rows. But e+P ≥ 29 exceeds 66−X+Y* = 23 in each case.

Hence D ≥ 1. Let F count column pairs with x_ij one or two. Since all x_ij are at most three, Y = Σ_{i<j} x_ij − F = 72−F. The inequality for 2e+2D gives

    F + 2D ≤ 144−X−2e ≤ 5.

In particular F ≤ 3. Make a simple graph on the nine columns using these F pairs, labeled by their x_ij. At each vertex the sum of incident labels is divisible by three, because the full sum is 3b_i and omitted entries are zero or three. No vertex can have degree one. With at most three edges the only nonempty possibility is a triangle, which would require alternating labels one and two around an odd cycle. Hence F = 0.

Now take a column containing exactly three rows of B. Every other column contains either all three or none of them. The three supports coincide, giving D ≥ 3, contrary to F+2D ≤ 5. This completes the exclusion. Neither surviving list is asserted realizable.
