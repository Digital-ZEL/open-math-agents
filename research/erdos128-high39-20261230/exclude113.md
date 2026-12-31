# Excluding 113 total edges at residual 40

Suppose G is maximal triangle-free on 28 vertices with maximum degree nine, and every fourteen vertices span at least sixteen edges. If deleting the closed neighborhood of some degree-nine vertex x leaves 40 edges, **G cannot have 113 edges**. Together with the [earlier lower range](https://github.com/Digital-ZEL/open-math-agents/pull/105) and the exclusions of [111](exclude111.md) and [112](exclude112.md), this gives at least 114 edges in this case. The following is a computer-assisted argument.

## Lists and columns

Assume 113 edges. On the eighteen rows T outside the closed neighborhood of x, the weights count membership in the nine independent owner columns. Their sum is 64. By the [deficit bound and adjusted inequalities](deficit113.md), the total deficit D below four satisfies 8 ≤ D ≤ 10. Use the same shorthand, listing weights below four and then, after a plus sign, weights above four. Fill the other positions with fours.

Enumerate sorted positive weight lists of length eighteen and sum 64 with at most one one, the cheapest five summing to at least ten, and the stated range of D. Since excess above four equals D−8, the largest possible weight is six. This gives 37 lists.

Use the column type test of the deficit proof. Form all submultisets of length zero through eight. Require the cheapest three through six when present to sum to at least 6,11,16,22 respectively, raising the first threshold to seven for length three. Enumerate multisets of nine types requiring v times the row multiplicity of weight v in total positions of that weight. This leaves 31 lists.

Apply steps 1–4 of the light graph enumeration in the [deficit proof](deficit113.md), with the actual number of fours in each list. The six lists with no passing graph are 1222+5, 12223+6, 12223+55, 122333+6, 122333+55 and 1233333+6. The remaining lists are in the table below.

For columns of length seven or eight use the [intersection cap](rows112.md): the largest number of largest weights one may decrement by one, then resort, with the cheapest seven still summing to at least 23. For shorter columns use 14 as a trivial cap. Apply the balanced intersection test to every subfamily of at least two columns of length at least seven. For each weight with n rows and qn+r occurrences in the subfamily, 0 ≤ r < n, add n q(q−1)/2 + rq. Reject if this sum exceeds the sum of the smaller caps over column pairs.

## Lower bounds inside the rows of weight at least four

Write L for the k light rows and U for the other rows. Put p = e(L), e = e(U) and h = 40−p−e. Every thirteen rows span at least sixteen edges by adjoining x. If k = 4, the fourteen rows of U span at least nineteen by the [deletion floors](README.md). For k ≥ 5, sum over all ways to delete five rows from L:

    binom(k,5) e + binom(k−1,5) h + binom(k−2,5) p ≥ 16 binom(k,5).

Take binomial coefficients to be zero if the upper argument is smaller than five. The table uses a lower bound b on e, sometimes rounded down for convenience. At k = 5 use sixteen directly. For k ≥ 6 and lists passing the intersection test, the following lower bounds on p suffice:

| D | k = 6 | k = 7 | k = 8 |
|---|---:|---:|---:|
| 8 | 4 | — | — |
| 9 | 6 | 7 | — |
| 10 | 7 | 8 | 9 |

These follow by recording the least edge count at the end of the light graph generation using just triangle-freeness, maximum degree four and the five-set test. For example, at k = 7 and D = 10 we have 15e ≥ 96+5p ≥ 136, so e ≥ 10.

## Assigning supports

A support is the set of column positions containing a row. Two adjacent rows must have disjoint supports. For each type multiset remaining after the intersection test, use these steps.

1. Order the nine columns first by decreasing number of entries from U, then by increasing cap, then by decreasing number of fours. Break ties by increasing length and then lexicographic order. Keep separate positions for equal columns.
2. Use the [prefix enumeration](exclude112.md) on U, grouping by both weight and identical prefix. Choose how many rows in each group receive a one in the next position, meeting all type multiplicities for weights at least four. Require each row still able to attain its weight. For each column pair already present, its shared rows so far must number at most the smaller cap.
3. After j positions, count pairs in U with disjoint prefixes such that the two remaining numbers of ones sum to at most 9−j. Require at least b pairs. Each edge within U must be one of these pairs. Count each path passing all nine positions once per type multiset.
4. Add the rows of L in order of decreasing weight. For weight v choose a v-subset of positions still requiring that weight, decreasing those counts. Choose supports in nondecreasing binary mask order within each weight, with repetitions allowed. Keep enforcing the pairwise column caps including all added rows. At completion all counts must be filled. This stage uses no assumption about the edges of a particular light graph.
5. For each completed assignment, let a(i) be the number of other rows disjoint from row i in support. Its degree in T is at most both a(i) and 9−w(i). Thus the following sum must be at least 80:

       S = Σ_i min(a(i), 9−w(i)).

The only symmetry reduction needed is permutation of rows of equal weight. Within each group of equal prefixes the identities of the rows receiving ones are immaterial. In step 4 the order fixes a representative for each multiset of supports. No choices of actual edges are needed.

## Counts

Types and Filtered count type multisets before and after balanced intersections. Paths counts assignments through step 3, Complete counts step 4, and the last column gives the largest S attained when there is a completion.

| List | Types | Filtered | b | Paths | Complete | Max S |
|---|---:|---:|---:|---:|---:|---:|
| 1223 | 455 | 349 | 19 | 0 | 0 | — |
| 12333 | 2037 | 1236 | 16 | 0 | 0 | — |
| 133333 | 356 | 125 | 12 | 0 | 0 | — |
| 2222 | 134 | 82 | 19 | 0 | 0 | — |
| 22233 | 1189 | 339 | 16 | 0 | 0 | — |
| 223333 | 662 | 96 | 12 | 0 | 0 | — |
| 2333333 | 37 | 0 | — | 0 | 0 | — |
| 12233+5 | 119130 | 83822 | 16 | 6846 | 0 | — |
| 123333+5 | 53822 | 32519 | 12 | 350264 | 41808 | 71 |
| 1333333+5 | 847 | 490 | 9 | 528 | 0 | — |
| 22223+5 | 3129 | 1952 | 16 | 0 | 0 | — |
| 222333+5 | 15496 | 5221 | 12 | 12 | 0 | — |
| 2233333+5 | 1091 | 192 | 9 | 0 | 0 | — |
| 23333333+5 | 1 | 0 | — | 0 | 0 | — |
| 1233333+55 | 296450 | 99899 | 10 | 288599 | 911248 | 78 |
| 13333333+6 | 56 | 9 | 6 | 0 | 0 | — |
| 13333333+55 | 1063 | 227 | 6 | 0 | 0 | — |
| 22222+6 | 634 | 521 | 16 | 0 | 0 | — |
| 22222+55 | 8278 | 5164 | 16 | 0 | 0 | — |
| 222233+6 | 6620 | 2416 | 13 | 0 | 0 | — |
| 222233+55 | 174421 | 58733 | 13 | 16 | 0 | — |
| 2223333+6 | 2318 | 256 | 10 | 0 | 0 | — |
| 2223333+55 | 63519 | 9796 | 10 | 48 | 0 | — |
| 22333333+6 | 28 | 0 | — | 0 | 0 | — |
| 22333333+55 | 270 | 16 | 6 | 0 | 0 | — |

Two searches, one splitting equal prefixes by counts and one selecting subsets of rows ordered within each prefix class, agreed on the path and completion counts and the two maxima. Prefix computations can be shared across multisets with identical sequences of counts in U and caps, provided each multiset is restored before adding L.

Among 953,056 completions the largest bound is 78, below the required 80. This excludes the 113-edge case. It leaves higher edge totals open.
