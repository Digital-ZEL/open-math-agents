# At most six high rows in the 39-edge residual

Suppose a maximal triangle-free graph on 28 vertices has maximum degree nine and at least sixteen edges on every fourteen vertices. Let T be the eighteen vertices outside the closed neighborhood of a degree-nine vertex, with 39 edges in T. Then **four to six rows have degree at least five in T**.

The [ten-list reduction](README.md) and [exclusion of the marked six](pairs.md) leave just one seven-high case. Its degrees are seven fives, ten fours and one three. Here we exclude this case by a finite search. This leaves seven necessary degree lists, with no claim of existence.

## Five full columns containing pairs of fives

Use [the high weight bound](seven.md) q ≥ 17 and [the incidence bound](sixtyfour.md) W ≥ 65 for this case. Let r count size-eight columns containing two fives. For any column of size k containing h fives,

    2(h−1) ≤ 8−k + 2·1[k = 8 and h = 2].

Indeed the column caps give h at most 2,1,1,2,3 for k = 8,7,6,5,4 respectively. For k ≤ 3 use h ≤ k. Summing gives 16 ≤ 2(q−9) ≤ 72−W + 2r ≤ 7+2r, hence r ≥ 5.

Two of these r columns share at most four rows of degree at least four. To see this, delete seven rows from the first, omitting the three if present, otherwise omitting a four outside the intersection if possible. The deleted degrees sum to 30. By the [two-owner inequality](pairs.md) at most four deleted rows belong to the second column. If every four in the first column belongs to the second, at least five of them remain among the deleted rows, already impossible. This proves the intersection claim and excludes repeats.

## A finite capacity check

Use the 39 representatives H of order seven from the earlier enumeration, with no marked vertex. Let B be the other eleven rows. The following search only asks whether the remaining neighbors can fit. It does not require construction of the graph on B.

1. For each of the ten fours enumerate all independent neighborhoods M in H of size at most four meeting every independent four-set of H. Missing such a set would allow deletion of 24 edges on five rows. For the three, take any independent neighborhood of size at most three. Choose a multiset of ten masks for the fours and a mask for the three. Each i in H must occur 5−deg_H(i) times. Give repeated masks distinct row labels.
2. Write b(v) = d(v)−|M(v)| for the required degree inside B. For each v form the set P(v) of other rows u in B with b(u)>0 and disjoint mask from v. Only such pairs can be adjacent. Require |P(v)| ≥ b(v) for every v.
3. Enumerate candidate columns consisting of a nonadjacent pair in H and a six-set X in B whose masks all avoid that pair. Require

       2 Σ over X b(v) ≤ Σ over B b(v).

   Each edge inside B can touch X at most once. For each v in X require |P(v) minus X| ≥ b(v).
4. Choose five different candidates in increasing index order. Require each new candidate to intersect each earlier one in at most four rows after ignoring the three. For every v in B remove from P(v) all rows sharing a selected column with v. Prune as soon as any remaining set has size below b(v). Count a mask assignment once if any family fits.

| Stage | Mask assignments |
|---|---:|
| Exact H occurrence counts | 7,103,143 |
| Initial neighbor capacities | 7,102,894 |
| At least three individual candidate columns | 2,711,563 |
| At least four individual candidate columns | 2,032,369 |
| Four mutually compatible columns with simultaneous capacity | 41 |
| Five mutually compatible columns with simultaneous capacity | 0 |

As a second check, choose the mask for the three first, enumerate the ten other masks in a different order, and test four columns with the two-owner inequality. Across the 41 surviving assignments there are 171 four-column families. None admits a triangle-free completion on B. To check completion, choose any vertex with unmet degree, try every subset of its available unfinished neighbors of the required size, discard triangles and recurse until all degrees are filled or no choice remains. This second check has the same conclusion even with only four required columns.

This is a computer-assisted exclusion. The remaining degree lists in the original table have p = 4, 5 or 6. No minimizing pair has been eliminated by this step alone.
