# Sparse halves at order 26

**Partial result.** A triangle-free graph on 26 vertices with no thirteen vertices spanning at most thirteen edges must have maximum degree seven, eight or nine. Adding edges while preserving triangle-freeness gives a maximal counterexample with the same list of possible degrees. The order-26 problem is still open here.

This note continues the [computer-assisted proof through 25](https://github.com/Digital-ZEL/open-math-agents/pull/67) for [Erdős 128](https://www.erdosproblems.com/128). It uses an independent argument. Only the maximum-degree-ten exclusion needs a computer search. There is no end-to-end Lean verification or prize claim.

In a maximal counterexample take a maximum-degree vertex v with d neighbors A. Let T contain the other 25−d vertices. The bounds below are necessary conditions.

| d | Order of T | Edges in T |
|---:|---:|---:|
| 7 | 18 | 36–48 |
| 8 | 17 | 32–47 |
| 9 | 16 | 28–44 |

## The two degree extremes

Assume every thirteen vertices span at least fourteen edges. Every twelve-set then spans at least eight, or each of the other fourteen vertices sees at least seven of the twelve, making those fourteen independent. Every eleven-set spans at least three. Otherwise any pair of outside vertices needs at least twelve edges into the eleven-set and within the pair. If one vertex sees at most five inside, the other fourteen see at least six and so are independent. If none does, all fifteen are independent. Thus even an independent eleven-set is impossible, giving d ≤ 10 since neighborhoods are independent.

Suppose d ≤ 6. If each (j+1)-set spans at least B edges and a j-set spans e, counting edges from that set to its complement gives

    (26−j)(B−e) ≤ 6j−2e.

From fourteen edges on thirteen vertices the successive floors on twelve down to eight vertices are 11, 8, 5, 3, 1. Choose an independent seven-set using R(3,7) ≤ 23, due to Graver and Yackel, [Some graph theoretic results associated with Ramsey’s theorem](https://www.sciencedirect.com/science/article/pii/S0021980068800389). The nineteen outside weights into this set are positive and sum to at most 42. With p ones and q twos this gives 57−2p−q ≤ 42. Any two ones are adjacent by the nine-set floor, so p ≤ 2.

If p = 0, at least fifteen twos give five independent twos by R(3,5) ≤ 14. The resulting twelve-set spans only ten edges. Otherwise q ≥ 11. A one sees at most five twos, leaving at least six nonneighbors among them. Take three independent such twos. They and the one give seven edges with the original seven-set, too few on eleven vertices. This excludes d ≤ 6. Here we used the classical small Ramsey bounds R(3,3) ≤ 6 and R(3,4) ≤ 9, and R(3,5) ≤ 9+5 by recursion.

## The degree-ten pivot

If d = 10 we can assume maximality because adding edges cannot raise d above ten. Then |T| = 15. For x in T write Wₓ for its neighbors in A and wₓ for their number. Call weights at most four low. Adjoining one, two or three vertices of T to A gives

    wₓ ≥ 3,     wₓ+wᵧ+e({x,y}) ≥ 8,
    sum of weights on U + e(U) ≥ 14    for every triple U.

There is at most one three. A three cannot coexist with two fours since even two internal edges on the triple would be insufficient. Among fours every triple spans at least two edges. Five fours would need at least seven edges, impossible by Mantel’s theorem. Thus the total deficit from five, summing only positive deficits, is at most four.

**Consequently T is bipartite.** On an odd cycle of length 2k+1 every vertex of A sees at most k vertices. The weight sum would be at most 10k but at least 5(2k+1)−4.

Let R be T with its low vertices removed. It has at least eleven vertices and at least eight edges, by adjoining v to any eleven of them. Each edge of R has complementary five-sets as endpoint neighborhoods in A. A vertex of weight above five is isolated in R. Two low vertices in one color class of T would force every other vertex of that color to have weight at least six by the triple inequality. This leaves no edges in R. Hence there are at most two low vertices. If one has weight three, its color class has at most one vertex of weight five by the same triple inequality. This gives at most five edges in R, since such a vertex has only five degree slots left. Thus every low weight is four.

Two low vertices must be adjacent. Indeed, if they were nonadjacent then every weight-five vertex would need to see one of them. On any edge xy of R, x and y must therefore see different lows. The two low neighborhoods in A are contained in the respective complementary five-sets Wᵧ and Wₓ, and hence are disjoint. The low vertices are in opposite colors and have no common neighbor in T. They also miss v. This contradicts maximality.

## Complete bipartite components

Every nontrivial component of R is complete bipartite. The five-sets alternate with their complements along paths. Opposite sides therefore have disjoint neighborhoods in A and no common neighbor in T by bipartiteness. Both miss v. Maximality forces every edge across the component. Write its side sizes as a ≥ b ≥ 1, with a ≤ 5 by the degree bound.

Let l be the number of low vertices and z the number of isolates of R. The larger component sides with the isolates and v form an independent set, so z + Σa ≤ 9. Every twelve vertices in T span at least fourteen edges by adjoining v. Averaging over deletions gives floors 17, 20 and 24 at sizes 13, 14 and 15. Apply the corresponding floor to R and to R with a single maximum-degree vertex removed. There are 64 possibilities for l, z and the multiset of components.

Fix a component and take the five-set P in A missed by its larger side. In another component the two sides have constant charges p and 5−p into P. In the chosen component p = 0. Selecting i and j from the two sides costs

    i·p + j·(5−p) + i·j.

Give each isolate the optimistic charge five. Minimize the sum for eight selected vertices of R. This minimum must be at least fourteen, both for P and for its complement, using complementary charges on the components. The program tries every integer charge from zero to five in each other component, allowing a fresh assignment for each chosen component. The test leaves seven shapes.

## Labeling and checking the seven shapes

The low four-sets can be fixed to disjoint blocks by permutation of A. For each component choose the first five-set up to permutations preserving all previous sets. Split A into cells with equal membership in those sets. Taking a prescribed number of initial elements in each cell realizes every orbit of choices. The opposite side has the complementary five-set.

For each low vertex and each component, try no attachment or attachment to one whole side with disjoint labels. An edge to a member of that side forces edges to all its members. They have identical labels and lie in the same color class, opposite the low vertex, so the missing edges would have no common neighbor. An isolate of R has at most one low neighbor, since two lows are adjacent. If it has none its label is all of A. Otherwise its label is the complement of that neighbor’s label. This follows by maximality on each missing edge to A. Isolates can be permuted.

| Low vertices | Components | Isolates | Assignments | Saturated records checked |
|---:|---|---:|---:|---:|
| 1 | (5,5) | 4 | 35 | 12 |
| 2 | (5,4) | 4 | 345 | 43 |
| 2 | (5,5) | 3 | 230 | 21 |
| 2 | (2,1), (4,4) | 2 | 6,060 | 268 |
| 2 | (2,2), (4,4) | 1 | 3,030 | 136 |
| 2 | (3,2), (4,3) | 1 | 3,030 | 58 |
| 2 | (3,3), (3,3) | 1 | 3,030 | 24 |

Filter by at least 24 edges in T, maximum degree ten and maximality. In each of the 562 surviving assignments a depth-first search finds thirteen vertices spanning at most thirteen edges. The tests reconstruct each graph with sets and recount the witness. This rules out maximum degree ten.

## Bounds on the three remaining branches

In general each weight is positive by maximality on vx. Write M = e(T). We have 2M ≤ d|T|−Σw. The lower bounds in the opening table follow by continuing the deletion floors. Here low weight has a different threshold in each case.

**Degree nine.** Any four weights at most three need at least two internal edges. There are at most six such weights. Otherwise choose an independent triple among seven. Each of the other four must see at least two of the triple, making those four independent, impossible. If at least four are low then the total positive deficit from three is at most two. Indeed any four have deficit at most two by Mantel’s bound and three units of deficit would already occur within four. With exactly three low weights their sum is at least six by the twelve-set floor. With fewer the estimate is immediate. Thus the positive deficit from four is at most eight, giving Σw ≥ 56.

**Degree eight.** Any five weights at most two need at least four internal edges. If nine such vertices existed, choose an independent four-set among them. Each other low vertex sees all four, making the other five low vertices independent, impossible. At most eight are low. If there are at least five, at most two have weight one by the six-edge bound on five vertices. This gives at most ten units of deficit from three, also true for fewer than five. Hence Σw ≥ 41.

**Degree seven.** Let p count ones. Any six ones span at least eight edges. Averaging by deletion gives floors 12, 16 and 21 for seven, eight and nine ones. Mantel’s bound excludes nine. If p ≤ 6 then Σw ≥ 36−6. Otherwise seven ones span at least twelve edges, so a vertex of degree at least four gives four independent ones. Among other vertices of weight at most two, at most one sees at most two of these four. Two such vertices with the four would give weight plus internal edges at most 8+4+1 = 13. There are at most eight seeing at least three, since the four have at most 24 residual incidences. Thus at most thirteen weights are at most two, giving Σw ≥ 54−13−8. In either case Σw ≥ 30.

## Replay

Only Python 3.10 or later and its standard library are needed. From this directory run

```bash
sha256sum -c SHA256SUMS
python3 -B degree10.py | diff - results.txt
python3 -B -m unittest discover -v
python3 -B half_ranges.py
```

The tests compare the dynamic program with direct choices of side counts, independently generate the component partitions, compare the label representatives against all labeled five-set choices for the seven shapes and check every terminal witness. The range tool reports general arithmetic conditions separately from the finite exclusions. The remaining intervals give no existence claim.
