# High degrees in the 39-edge residual at order 28

For [Erdős 128](https://www.erdosproblems.com/128), suppose G is maximal triangle-free of order 28 and maximum degree nine, with at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x. Suppose the eighteen vertices T outside its closed neighborhood span 39 edges.

**Between four and seven vertices of T have degree at least five in T. No degree exceeds six.** The following ten degree lists suffice for further investigation. Here p counts degrees at least five, s counts sixes among them, and L lists degrees below four. All unlisted degrees outside the p are four.

| p | s | Possible L |
|---:|---:|:---|
| 4 | 2 | empty |
| 5 | 1 | empty |
| 5 | 2 | (3) |
| 6 | 0 | empty |
| 6 | 1 | (3) |
| 6 | 2 | (2) or (3,3) |
| 7 | 0 | (3) |
| 7 | 1 | (2) or (3,3) |

This is a computer-assisted necessary condition. Realizability is open here. The [eleven minimizing pairs](https://github.com/Digital-ZEL/open-math-agents/pull/120) remain.

## Degree bounds

Call the nine neighbors of x owners. Each owns an independent column of at most eight neighbors in T. Write d for degree in T and w for the number of columns containing a row (vertex of T). Maximality at x gives 1 ≤ w ≤ 9−d. By the [incidence bounds](https://github.com/Digital-ZEL/open-math-agents/pull/105), 62 ≤ W = Σw ≤ 72. Adjoining all owners to any five rows U gives

    w(U) + e(U) ≥ 16,

where w and d on sets denote sums and e counts internal edges. Adjoining x to thirteen rows gives at least sixteen internal edges. The resulting floors on 13 through 17 rows are 16,19,22,28,32. Thus deleting k = 1 through 5 rows U gives upper bounds 7,11,17,20,23 on d(U)−e(U).

From a column of size k delete its highest min(k,6) degrees. Their sum is at most

    k      0  1  2   3   4   5   6   7   8
    cap    0  2  8  12  18  21  24  25  26.

Indeed for 1 ≤ k ≤ 6, any twelve remaining rows span at least fifteen edges by adjoining x and the owner. The corresponding floors for 12 through 17 rows are 15,18,21,27,31,37. For k > 6 there are k−6 remaining links to the owner.

To reproduce either floor sequence F, start each order n at m = ceil(n F(n−1)/(n−2)) by averaging. Test integer maxima a from ceil(2m/n) through m−F(n−1). At least 2m−n(a−1) vertices have degree a. If this reaches 3, 6 or 9, respectively, there are r = 2, 3 or 4 independent such vertices by the small triangle Ramsey numbers. Require m−ra ≥ F(n−r). Also after deleting a maximum vertex the remaining maximum is at most c = min(a,m−a−F(n−2)). Its independent neighbors originally have total degree at least D = 2m−a−(n−1−a)c. Require m−ceil(rD/a) ≥ F(n−r) for 2 ≤ r ≤ a by deleting their largest degrees. Use only tests whose floors are defined. Increase m until some a passes.

If a seven occurs, deleting it leaves maximum degree at most four. Its seven independent neighbors have degree sum at least 78−7−40 = 31. The five largest sum to at most 23, so the two smallest sum to at least eight. The second smallest is at most four. Hence all seven have degree at least four and the sum is exactly 31. All ten nonneighbors have degree four. No column can then contain the seven by the caps. Two sixes must be adjacent by the two-row bound, so s ≤ 2.

## Finite reduction

Let H be induced by the p high rows of degree five or six, S the set of sixes. The degree sum gives Σ over L of (4−d) = p+s−6, hence p ≥ 4. Every five in H span at least two edges by deletion. In particular H has maximum internal degree at most four.

Generate H from the empty graph by adding a vertex with each independent neighborhood, retaining maximum degree at most four and checking every new five-set. Keep one representative per isomorphism class, for example by refining degree colors with multisets of neighbor colors until stable and minimizing the adjacency matrix over permutations within each color. The conditions are hereditary. Counts at orders 1 through 11 are

    1, 2, 3, 7, 12, 26, 39, 49, 7, 2, 0.

For each representative of order 4 through 10 try every subset S of size at most two and every sorted L from 0 through 3 satisfying the shortfall equation. Apply the following tests.

1. Check the deletion bounds on all two- through five-sets of H. Write R(J) for the sum over J of d(i)−deg_H(i).
2. For each triple J in H with more sixes than internal edges require R(J) ≥ 18−p−(p+s−6)−2. Indeed at most two degree-four rows can miss J, since three would contain a nonadjacent pair violating the five-row deletion bound with J.
3. Enumerate the possible neighborhoods M of a degree-four row in H. Keep independent sets of size at most four with e(U)+|M ∩ U| ≥ 1+|S ∩ U| for every four-set U of H, by deletion with the row. Require a nonempty family and for each nonempty J in H require

       (18−p−|L|) min_M |M ∩ J| ≤ R(J).

4. Compute an upper bound b for the high weight sum q by the column calculation below. Averaging the five-row weight inequality within H requires 5b(p−1)+20e(H) ≥ 16p(p−1).

For b enumerate column degree multisets of size k from 0 to 8. Use h ≤ 4 high rows including at most min(s,h,1) sixes, any submultiset of L and fill with fours, allowing unlimited fours for this bound. Apply the column cap and the deletion bounds to the largest two through five entries whenever present. Combine nine choices with repetition, requiring total size at least 62, at least s occurrences of sixes and at most (9−t) times the multiplicity in L occurrences of each t below four. Maximize Σh. Equivalently, starting from zero totals, add one column at a time, keeping the greatest high count for each total size, six count and vector of lower-degree counts.

Finally try integer weights 1 through 9−d on H with sum q ≤ b. Require the five-row weight inequality on every five-set in H. For efficiency, assign deficits 4−w successively and prune when their partial sum on a five-set exceeds four plus its edge count.

| p | Triples (H,S,L) after tests 1–4 | With feasible high weights |
|---:|---:|---:|
| 8 | 46 | 5 |
| 9 | 8 | 2 |
| 10 | 2 | 1 |

All triples in the middle column have S empty. At orders 4 through 7 the projections after tests 1–4 give the opening table.

## Full columns

For a size-eight column C the owner has degree nine. Deleting its closed neighborhood removes 9+d(C)+w(C) edges by independence of its neighbors. The whole graph has 48+W edges and the [previous exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/120) leaves at least 39. Hence d(C)+w(C) ≤ W.

The six smallest weights in C sum to at least 22 by adjoining the eight other owners to those six independent rows. Thus the two largest are each at least four and w(C) ≥ 30.

For each surviving (p,L,q), count unordered lists of nine column types from the calculation of b, now limiting fours per column to 18−p−|L|. Require Σh = q and d(C)+30 ≤ W for every full column, where W is the sum of the nine sizes. The types here are just (size, high count, number drawn from L) since each L is constant. Enumerate in nondecreasing lexicographic order, allowing repetitions, retaining the same lower-degree occurrence limits and total size bound.

| p | L | q | Lists |
|---:|:---|---:|---:|
| 8 | (2) | 21 | 0 |
| 8 | (3,3) | 21 | 1 |
| 9 | (3,3,3) | 25 | 4 |
| 10 | (3,3,3,3) | 29 | 0 |
| 10 | (3,3,3,3) | 30 | 0 |

For p = 8 the list has three (5,3,2) and six (8,2,1). Both threes have weight six by twelve total occurrences. A full column thus has d(C)+w(C) ≥ 33+22+6+4 = 65 > W = 63.

For p = 9 the four lists have (W, total occurrences of threes, number of columns of type (8,3,3)) equal to (64,17,5), (64,18,5), (64,18,4), (65,18,5). At least two threes have weight six. A column of type (8,3,3) has d(C)+w(C) ≥ 32+22+12 = 66 > W. This finishes the reduction.
