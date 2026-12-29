# Two remaining maximum degrees for sparse halves at order 24

**Reduction.** If a triangle-free graph on 24 vertices has no twelve vertices spanning at most eleven edges, there is a maximal triangle-free counterexample whose maximum degree is seven or eight. The argument below proves the result for maximum degree at most six without saturation, and for maximum degree at least nine using saturation and a finite search. In particular, any counterexample on 24 vertices already has maximum degree seven or eight.

This is a partial result for [Erdős 128](https://www.erdosproblems.com/128), following the [verification through 23](https://github.com/Digital-ZEL/open-math-agents/pull/65). The degree-nine branch is computer-assisted. There is no full Lean verification, claim of priority or prize solution.

## Small subsets and degree at most six

Assume every twelve vertices span at least twelve edges. Every eleven-set spans at least seven, or each remaining vertex would see at least six of the eleven, making the other thirteen independent. Every ten-set spans at least two. Indeed, if it spans at most one, any pair of the other fourteen needs at least eleven edges into the ten-set and within the pair. If one vertex sees at most four, the other thirteen each see at least six and are independent. Otherwise all vertices seeing five must form a clique of size at most two. At least twelve see six or more, again impossible. In particular no independent ten-set exists and the maximum degree is at most nine.

Suppose the maximum degree is at most six. If every (j+1)-set spans at least B edges and some j-set spans e, counting crossing edges yields

    (24−j)(B−e) ≤ 6j−2e.

Starting at twelve, this gives lower bounds 9, 6 and 3 on the edges of sets of size 11, 10 and 9 respectively.

**There is no independent eight-set I.** For each of the other sixteen vertices let its weight be the number of neighbors in I. The weights sum to at most 48. A vertex of weight at most one would force all fifteen others to have weight at least four by the ten-set bound. If a weight is two, all other weights are at least three. Any vertex of weight three must be adjacent to this one, so there are at most four of them. The sum is then at least 2+4·3+11·4 = 58. Consequently all weights equal three, and every vertex of I has degree six. Remove a vertex of I and add four of its neighbors. They are independent and each sees exactly two of the retained seven, giving eight edges on eleven vertices. This is impossible.

Now use the classical upper bound R(3,7) ≤ 23 of Graver and Yackel, [Some graph theoretic results associated with Ramsey’s theorem](https://www.sciencedirect.com/science/article/pii/S0021980068800389), Journal of Combinatorial Theory 4 (1968), 125–175. Choose an independent seven-set J. The other seventeen weights into J are positive by the preceding paragraph and sum to at most 42. If p of them are one and q are two, then 51−2p−q ≤ 42. Two weight-one vertices must be adjacent by the nine-set bound, so p ≤ 2.

- If p = 0 then q ≥ 9. Four independent twos exist by R(3,4) = 9 and give eight edges with J, below nine.
- If p = 1 then q ≥ 7. Among the twos missing the one, any two must be adjacent by the ten-set bound. At least five twos therefore see the one. Four of them are independent, giving the same contradiction.
- If p = 2 then q ≥ 5. Each two must see one of the adjacent ones by the ten-set bound, and cannot see both. Two twos seeing the same one would be independent and miss the other one. Together with that other one and J they give only five edges on ten vertices.

This excludes the whole low-degree range.

## The degree-nine reduction

Adding edges while preserving triangle-freeness preserves the obstruction, so for maximum degree nine we can assume maximality. The maximum degree stays nine. Choose a vertex v of degree nine with independent neighborhood A. Let T consist of the other fourteen vertices, M = e(T) and w(x) = |N(x) ∩ A| for x in T. The ten-set bound gives w ≥ 2. Two weights at most three must both be three and adjacent, by the eleven-set bound. Triangle-freeness permits at most two of them. Hence

    Σ max(0,4−w(x)) ≤ 2,        Σ w(x) ≥ 54.

The maximum degree in T is at most seven and 2M ≤ 14·9−54, so M ≤ 36. Any eleven of T together with v span at least twelve edges. Averaging over deletions gives successive floors 15, 18 and 21 on 12, 13 and 14 vertices. Thus M ≥ 21. For every triple U in T,

    e(U) + Σ_{x in U} w(x) ≥ 12,        e(T ∖ U) ≥ 12.

The first condition follows by adjoining A, the second by adjoining v. Since w(x) ≤ 9−deg_T(x), deleting U removes at most 27−12 = 15 edges. An independent nine-set in T would give an independent ten-set with v.

As in the earlier proof, the neighborhoods in T of the nine vertices in A form nine maximal independent sets, called columns, each of size at most eight. They cover each vertex x with multiplicity w(x). Each nonedge of T with no common neighbor in T needs a column covering both ends.

**Five-cycle constraint.** Any five-cycle in T meets each column in at most two vertices. Its total weight is at most 18 and at least 5·4−2 = 18. Every column therefore meets it twice. Every vertex on it has weight at most four. No deficit from four occurs outside the cycle. The deficit is positive, so every collection of detected five-cycles must have nonempty intersection. This test only uses cycles actually found. Missing a cycle weakens the pruning.

The program searches by nonincreasing column size, allowing repetitions. Upper bounds on the weights come from degrees and the constraints w(x)+w(y) ≤ 9 along edges of T. The triple inequalities raise the lower bounds by using the optimistic upper weights of the other two vertices. The weight sum is at most 72. With h slots left and present counts p(x), reaching the individual bounds and total of 54 must still be possible. At most h times the current column size can be added. In particular, that many units must reduce Σ max(0,4−p(x)) to at most two. No uncovered pair can be passed over once the last supporting column has been reached. The search also tests the pair and triple bounds with optimistic weights.

For a complete multiset, fix a subset U of T. To reach twelve vertices, with or without v, take the required number of columns with smallest intersection with U. Add one edge per selected column if v is included. This works because A is independent. Every completed list was excluded using a maximal independent U. A separate Python program reconstructs each graph and recounts a twelve-set directly.

| Step | Count |
|---|---:|
| Generated triangle-free graphs on T | 422,158,686 |
| Passed the first degree and deletion tests | 64,902,830 |
| Passed cycle and weight tests | 11,500,539 |
| Started column enumeration | 2,097,000 |
| Completed column lists | 3,816 |
| Unresolved | 0 |

## What remains at order 24

For a maximal counterexample of maximum degree d, let v,A,T,M,w have the same meanings with |A| = d and |T| = 23−d. Every weight is positive. Call a weight low if it is at most two.

**Degree seven.** Among the sixteen weights there can be at most thirteen low ones, since fourteen give five independent low vertices by R(3,5) ≤ 14. Together with A they span at most ten edges. There can be at most four ones, since five of them span at most six edges by Mantel’s theorem and contribute five into A. Thus Σw ≥ 48−13−4 = 31 and 2M ≤ 16·7−31. The deletion floor gives **29 ≤ M ≤ 40**.

**Degree eight.** Any four low vertices must span at least four edges and all have weight two. Five such vertices are impossible since summing the four-set bounds gives at least seven edges on five vertices, above Mantel’s bound. If exactly three are low, at most one is a one by the eleven-set bound. These cases, including at most two low vertices, give Σ max(0,3−w) ≤ 4. Hence Σw ≥ 41 and 2M ≤ 15·8−41. The deletion floor gives **25 ≤ M ≤ 39**.

The bounds concern the residual graph in a saturated counterexample. Neither surviving interval asserts that an example exists. A proof for all 24-vertex graphs would also handle order 25 by deletion.

## Replay and reuse

Use Bash, Python 3.10 or later, GCC with C++17 and unsigned 128-bit integers, and nauty 2.8.8. The script runs six parts concurrently and retains the certificate files in a fresh temporary directory. Set GENG=geng if appropriate.

```bash
sha256sum -c SHA256SUMS
bash run.sh
python3 -B test_half_ranges.py
python3 -B half_ranges.py
```

The search uses nauty-geng -tD7 14 21:36 with residues 0 through 5 modulo 6. Each block in results.txt records the filter counts, recursive calls by depth, completed lists, the count after the maximality check, the count after trying maximal independent residual sets and the unresolved count. Each witness row gives the graph6 residual graph, nine column masks, the residual subset mask and the flag for v. The audit checks each witnessed exclusion. The proof of coverage relies on the generator, the C++ code and the mathematical reductions.

For any even order n ≥ 4, half_ranges.py implements the averaging bounds from the [previous paper](https://github.com/Digital-ZEL/open-math-agents/pull/65). Put k = n/2, b = ⌊n²/50⌋+1, t = n−1−d and r = k−d. It solves the inequality

    M r(r−1) + r(t−1) min(d(d−1),td−2M) ≥ b t(t−1)

as two linear inequalities in M, intersecting with the deletion floor and the degree cap. It returns those arithmetic ranges separately. Only at n = 24 does it apply the additional deductions of this note. The tests compare the closed forms against direct integer scans through order 74.
