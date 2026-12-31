# Excluding the 39-edge residual at order 28

Suppose G is a maximal triangle-free graph on 28 vertices with maximum degree nine and every fourteen vertices span at least sixteen edges. **Deleting the closed neighborhood of any degree-nine vertex leaves at least 40 edges.** The [earlier reduction](https://github.com/Digital-ZEL/open-math-agents/pull/120) gives at least 39. We rule out equality by a computer-assisted argument.

Assume equality at x. Use the [setup and column caps](README.md). By [the degree-list reduction](sixfives.md) the eighteen rows of T have degrees one six, five fives, eleven fours and one three. The [incidence bound](incidence64.md) gives 64 ≤ W ≤ 72. At least five columns have size seven or eight since four of size eight and five of size six give only 62 positions. We will need at most six such columns to reach a contradiction.

## Column types

Write a type as four digits ksfl giving size, number of sixes, number of fives and number of threes. Fill with fours. For example 8021 means two fives, five fours and the three.

For each k from zero through eight enumerate all degree submultisets of size k from the eighteen rows. Keep those whose largest min(k,6) degrees sum to at most the entry indexed by k in

    0, 2, 8, 12, 18, 21, 24, 25, 26.

Also require the sums of the largest j entries for j = 1 through min(k,5) to be at most 7, 11, 17, 20, 23 respectively. These tests use independence of a column.

Enumerate unordered multisets of nine surviving types with repetition. Require total size W in the range above, total s from one to three, total l from one to six, and total s+f at least twelve. These are the weight bounds on the six and the three and the [five-row inequality on the high rows](incidence64.md). No further weight checks are needed.

| W | 64 | 65 | 66 | 67 | 68 | 69 | 70 | 71 | 72 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Multisets | 80,780 | 48,264 | 30,037 | 20,173 | 13,933 | 5,574 | 2,673 | 1,830 | 1,126 |

For each multiset discard columns of size below seven. Order the others by **decreasing lexicographic** (2s+f−l, k, s, f, l). Deduplicate the resulting lists. There are 23,015 lists, giving 157 distinct initial four-type sequences and 475 distinct initial five-type sequences.

## Tests for a sequence of types

Fix the column order, even among equal types. Give rows labels in decreasing degree order. Within each equal-degree class sort rows by membership in the columns, ones first, comparing earlier columns first. Every possible array has such a labeling.

For two selected columns C,D of sizes k,t require that the seven largest entries

    d(v) + 1[v in D],    v in C,

sum to at most 18+k+t. Check both directions. Indeed, delete seven rows R of C and adjoin x and the two owners to the eleven remaining rows. The resulting fourteen vertices span

    39 − d(R) + 2 + k − 7 + t − |R ∩ D| ≥ 16.

This test includes the actual degree of the three, including when both columns contain it.

To reproduce the enumeration, start with one group for each degree. For each new column split each existing group of m rows at all possible positions 0 through m, putting the chosen members first. Require the counts of each degree prescribed by the next type. Apply the pair tests against all earlier columns. Keep subgroups separate so rows remain in the required order.

For each array ask whether a triangle-free T with the specified degrees can keep all selected columns independent. Start with no edges. Forbid every pair sharing a column. Use the following recursion.

1. For each unfinished row form its list of unfinished nonneighbors other than itself that are not forbidden and have no common neighbor with it. Reject if any list is shorter than the remaining degree. Accept if all degrees are filled.
2. Choose an unfinished row, for example one minimizing list length minus remaining degree. Try each subset of its list of size equal to the remaining degree. Skip any subset spanning an edge. Join the row to that subset and recurse. Accept at the first success, rejecting if all choices fail.

Failure at a prefix excludes every extension. On success, retest the longer array from scratch, since a different completion may be needed. Count an array once regardless of the number of completions. No graph completing an array is required to satisfy constraints on unselected owners.

## Results

Count each distinct type prefix once. The last line uses only extensions of surviving five-type prefixes in the 23,015 lists.

| Columns | Type prefixes tested | Prefixes with a completion | Completable arrays |
|---:|---:|---:|---:|
| 4 | 157 | 21 | 409 |
| 5 | 475 | 2 | 9 |
| 6 | 4 | 0 | 0 |

The two surviving five-type prefixes occur in six lists, all with a sixth column.

| First five types | Arrays | Possible sixth types from the lists |
|---|---:|---|
| 8020 8021 8011 8011 8011 | 3 | 8000 or 8011 |
| 8021 8021 7010 7010 7010 | 6 | 7010 or 8011 |

For an independent check, partition 72−W into nine deficits from zero through eight and enumerate type multisets separately within each size. This gives the same 204,390 multisets in total and the same ordered large-column lists. A second array search generated labeled subsets, rejecting any selection skipping an earlier row in the same group. It tested degree completion by branching on inclusion or exclusion of one eligible edge at a time. The counts agreed for each prefix and the nine surviving five-column arrays matched exactly.

Thus no list is possible. The argument excludes residual size 39 and leaves higher residual edge counts open. It does not settle Erdős #128.
