# Three weight lists at the next endpoint

After [excluding 39 residual edges](exclude39.md), suppose G is a maximal triangle-free graph of order 28 and maximum degree nine in which every fourteen vertices span at least sixteen edges. Let x have degree nine. Suppose T, the eighteen vertices outside its closed neighborhood, spans **40 edges**, and G has **111 edges**.

The nine neighbors of x are the owners. Each has an independent column of at most eight neighbors in T. The weight of a row of T is the number of columns containing it. The weights sum to 111−9−40 = 62. The following computer-assisted necessary condition leaves just three weight lists. Entries are multiplicities.

| Weight 1 | Weight 2 | Weight 3 | Weight 4 |
|---:|---:|---:|---:|
| 0 | 5 | 0 | 13 |
| 0 | 4 | 2 | 12 |
| 1 | 1 | 5 | 11 |

In particular no weight exceeds four. These are weights into the owner set, not degrees in T. Realizability remains open.

## Weight and column tests

Write w(U) for total weight, e(U) for induced edges and d(U) for the sum of degrees in T. Every row has positive weight by maximality. Adjoining the owners to five rows U gives w(U)+e(U) ≥ 16. The [light-row deficit bound](https://github.com/Digital-ZEL/open-math-agents/pull/105) gives D = Σ max(4−w,0) ≤ 12. Thus 10 ≤ D ≤ 12, with excess D−10 above four.

The [deletion floors](README.md) for thirteen through seventeen rows still apply. With 40 edges in T the bounds on d(U)−e(U) at sizes one through five become 8,12,18,21,24.

* Any four rows satisfy w(U)+e(U) ≥ 11. Sum the five-row inequality over the fourteen possible fifth rows. The left side is 13(w(U)+e(U))+62+d(U)−e(U), at most 13(w(U)+e(U))+83.
* An independent triple of weight p satisfies 105(16−p) ≤ 14(62−p)+14d(U)+40, by summing over all pairs of other rows. Hence p ≥ 6. If the triple is an entire column, d(U) ≤ 13 since the fifteen remaining rows span at least 27 by the [single-owner floors](README.md). Then p ≥ 7.
* In any column the six smallest weights, when present, sum to at least 22. Adjoin the eight other owners to these six rows.

Enumerate sorted eighteen-entry lists of positive weights with sum 62 and D ≤ 12. Require the five cheapest to sum to at least ten by Mantel. This gives 52 lists. For each, enumerate column types as weight submultisets of sizes zero through eight. Test the cheapest three, four, five and six entries whenever present against 6,11,16,22 respectively, raising 6 to 7 for size three. Take nine types with repetition. Require total occurrences of each weight v to be v times its multiplicity. There are 36 weight lists admitting such a multiset.

## Intersection test

For a column C of size at least seven, bound its intersection with any other column by the following integer b(C). Try i from zero through |C|. Subtract one from the i largest weights of C, sort again and require the cheapest seven to sum to at least 23. Take the largest passing i, rejecting if none passes. Indeed seven rows of C with the seven owners other than these two must span sixteen edges. Subtracting at the largest entries maximizes the cheapest-seven sum, since at size eight this minimizes the largest remaining entry at fixed total.

For every subfamily of at least two columns of size at least seven, sum min(b(C),b(D)) over unordered pairs as an upper bound on the sum of their intersections. For each weight v with multiplicity n, let the subfamily use qn+r positions of that weight with 0 ≤ r < n. Its contribution to the intersection sum is at least n q(q−1)/2 + rq by balancing the row counts. Reject if the combined lower bound exceeds the upper bound.

In the rest of this note a digit string lists weights below four in order, followed by enough fours to fill eighteen rows, except that a trailing +5 replaces one four by a five.

| List | Type multisets before intersection test | After |
|---|---:|---:|
| 13333333 | 5 | 0 |
| 2223333 | 80 | 0 |
| 2222333+5 | 2,320 | 12 |

For reproducing the reduction it suffices to use the intersection test on these three lists.

## Extending the light rows

On each of the other 34 lists after the initial column tests (including 2222333+5), let L consist of the rows of weight below four and B of the rows of weight four. Use the following [extension test](https://github.com/Digital-ZEL/open-math-agents/pull/105), ignoring any weight above four during extension.

1. Enumerate labeled triangle-free graphs on L in increasing weight order, adding each vertex with every independent neighborhood in earlier vertices. Keep maximum degree at most four since five independent light rows violate the five-row inequality. Check that inequality on all five-sets of L.
2. Write f(J) = w(J)+e(J) on L. A possible neighborhood M in L of a vertex of B must be independent and satisfy f(J)+|M ∩ J| ≥ 12 for every four-set J in L.
3. Choose |B| neighborhoods with repetition. Each i in L can occur at most 9−w(i)−deg_L(i) times. For each pair of chosen occurrences M,N and each triple J in L require

       f(J) + |M ∩ J| + |N ∩ J| + 1[M ∩ N is empty] ≥ 8.

   Only disjoint neighborhoods could allow an edge between the two new rows. To search, append neighborhoods in nondecreasing order, reducing capacities and retaining only compatible next choices. Prune if the remaining count times the minimum hits on any subset exceeds its remaining capacity.

Six lists pass this extension step: 11233, 113333, 22222, 222233, 1233333 and 2222333+5. The following checks remove three.

## Final exclusions

For 11233 and 113333, respectively one and nine labeled light graphs admit the extension. In each the two weight-one rows are nonadjacent. They have at most ten and nine total available incidences into B respectively, by summing their capacities. Yet in any column containing b rows of B at least b−1 incidences from these two rows into those b are required when b ≥ 3. Every triple of the b needs at least two hits by the five-row inequality, so the three smallest hit counts sum to at least two. For b = 2 this argument alone gives no bound.

Over the original type multisets sum b−1 only for columns with b ≥ 3, assigning zero to the others. The minima are 41 over 2,147 multisets for 11233 and 37 over 832 for 113333. Each actual incidence is counted four times because its endpoint in B has weight four. The upper bounds are therefore 40 and 36, contradictions.

For 2222333+5 there are 24 labeled light graphs passing extension. The following two checks finish this case.

* Each of the twelve remaining type multisets has a column containing either two twos and a three, or two threes and at least five fours. The first alternative is impossible in all 24 graphs by independence.
* For each independent pair of threes, take the neighborhoods from step 2 disjoint from this pair. In each graph some light row with capacity at most four belongs to every such neighborhood. This can be checked by intersecting the neighborhoods, starting with L. Thus five rows of B cannot share a column with that pair.

This proves the table. As checks, a separate enumeration splitting by weight multiplicities and a search with ordered neighborhood masks gave the same remaining weight lists. The conclusion uses total edge count 111 and does not eliminate the 40-edge residual.
