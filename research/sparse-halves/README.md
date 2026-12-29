# Sparse halves in triangle-free graphs through 23 vertices

**Finite theorem.** Every simple triangle-free graph G on n ≤ 23 vertices has a set of ⌊n/2⌋ vertices spanning at most ⌊n²/50⌋ edges. At n = 22 and n = 23 the argument gives eleven vertices spanning at most **nine** edges.

This is a computer-assisted verification of a finite range of [Erdős problem 128](https://www.erdosproblems.com/128). It gives a direct search for sparse halves, independent of prior maximum-cut computations. We make no claim of priority. The proof uses the completeness of [nauty’s graph generator](https://pallini.di.uniroma1.it/), C++ searches and the written argument below. It has no end-to-end Lean verification. The general conjecture remains open here.

| Part | Graph records examined | Completed column lists | Unresolved |
|---|---:|---:|---:|
| Even orders through 20 | 6,331,371 | 1,373 | 0 |
| Order 22, maximum degree 6 | 15,570,750 | Separate local test | 0 |
| Order 22, maximum degree 7 | 307,944,511 | 32,607 | 0 |
| Order 22, maximum degree 8 | 16,738,582 | 83 | 0 |

These counts are intermediate graph records. They include different orders, restrictions and repeated inputs. A separate Python audit reconstructs all 34,063 completed column lists and checks a sparse half in each graph.

## The neighborhood reduction

For odd n delete any vertex and apply the even result to the remaining graph. The required size is unchanged and the edge budget can only increase. Orders zero, one and two are immediate. Consider an even order n = 2k ≥ 4 and suppose every k-set spans at least b = ⌊n²/50⌋+1 edges. Adding edges while preserving triangle-freeness preserves this obstruction. We may work in a maximal triangle-free graph, in which every nonedge has a common neighbor.

Choose a maximum-degree vertex v, let A be its d neighbors and let T be the t = n−1−d vertices outside A and v. The set A is independent, so d < k. Write M = e(T) and w(x) = |N(x) ∩ A| for x in T. Put W = Σ w(x), r = k−d. Maximality on vx and the degree bound give

    1 ≤ w(x) ≤ d−deg_T(x),     t ≤ W ≤ min(d(d−1), td−2M).

For every r-set U in T, both A ∪ U and {v} ∪ (T ∖ U) have size k. Therefore

    e(U) + Σ_{x in U} w(x) ≥ b,       e(T ∖ U) ≥ b.             (1)

For each a in A write Cₐ = N(a) ∩ T, called a column. It is independent and has size at most d−1. It is maximal independent in T because any x outside Cₐ needs a common neighbor with a, necessarily in Cₐ. Each x belongs to w(x) columns. Vertices of A can be permuted freely, so the search uses multisets of columns, with repetition.

## Computing the cheapest completion

Fix U ⊆ T. Sort the d fees |Cₐ ∩ U|. If v is omitted take the k−|U| cheapest columns. If v is included take the k−|U|−1 cheapest and add one per chosen column for its edge to v. Always include the cost e(U) and ignore choices with an unavailable number of columns. This is exact since A is independent and v misses T.

The Python solver also counts optimal subsets. If a tie straddles the boundary, choose the required number of columns from the tied group by a binomial coefficient. The two choices for v and different residual sets U count disjoint families. For the included doubled circulant this gives 44 minimizing eleven-sets with eight edges each. Direct enumeration over all 705,432 eleven-sets agrees.

## Even orders through 20

Every (k−1)-set in T spans at least b edges by adding v. If all (j−1)-sets span at least L, every j-set spans at least ⌈jL/(j−2)⌉ by summing over vertex deletions. Iterate to get a lower bound on M. Average the first inequality in (1) over the r-sets and use the upper bound for W. This requires

    M r(r−1) + r(t−1) min(d(d−1),td−2M) ≥ b t(t−1).          (2)

The script ranges.py tries all 1 ≤ d < k satisfying t ≤ d(d−1). It intersects the deletion floor with M ≤ ⌊t(d−1)/2⌋ and (2). The surviving degrees are listed below. Empty rows require no graph generation.

| n | d requiring enumeration |
|---|---|
| 4, 6, 8, 10 | none |
| 12 | 4, 5 |
| 14 | 4, 5, 6 |
| 16 | 5, 6 |
| 18 | 5, 6, 7 |
| 20 | 5, 6, 7, 8 |

For each range generate the triangle-free graphs on t vertices with maximum degree at most d−1 and the specified edge counts. The program small.cpp checks (1) with the upper weights. It records the slack of each r-set, the amount by which the sum of its upper weights can fall. An individual weight in the set cannot decrease by more than this slack. This raises the individual lower bounds. The program also uses (2) before substituting the upper bound for W to obtain a lower bound on W.

Include or exclude each eligible vertex to list independent dominating sets, exactly the maximal independent sets. Enumerate d columns in nonincreasing size order, repeating columns as needed. With h choices left and current multiplicity p(x), the final weight cannot exceed min(d−deg_T(x),p(x)+h). Test individual and total capacity and the recorded set slacks. At a complete list the cheapest completion test finds a sparse half in every case. This smaller-order search can retain nonmaximal graphs, which only enlarges the search.

## Order 22 and the first degree bounds

Now k = 11 and b = 10. The following arguments refer to the hypothetical maximal counterexample. We use two elementary Ramsey facts. Six triangle-free vertices contain an independent triple by considering three neighbors or three nonneighbors of one vertex. Without an independent four-set, every vertex has degree at most three and at most five nonneighbors besides itself. Thus nine vertices would all have degree three, impossible by parity. On eight vertices the minimum degree is at least two.

**Every nine-set spans at least two edges.** Otherwise each pair of the other thirteen vertices needs at least nine edges in total into the nine-set and within the pair. If one has at most three neighbors inside, all the others have at least five and so form an independent set. Otherwise vertices with four form a clique and there are at most two. The remaining eleven or more all have at least five neighbors inside, so again are independent. In particular d ≤ 8 and the independence number is at most eight.

**Every ten-set spans at least six edges.** If ten vertices B span at most four, each of the other twelve sees at least six of B. The twelve would be independent. Suppose B spans five. In the remaining graph F on twelve vertices, each vertex sees at least five of B. The ends of an edge of F therefore see complementary five-sets in B. Also e(F) ≥ 12 by averaging over its eleven-sets, and its maximum degree is at most three.

Choose x of maximum degree in F and put S = N(x) ∩ B. The vertices of F seeing at most two members of S form an independent set L meeting every edge exactly once. All F-neighbors of x see none of S. If x has degree three in F then deleting it shows e(F) ≥ 13, hence |L| ≥ 5. Take its three neighbors and two others from L together with S. These ten vertices span at most four edges. Otherwise F is 2-regular, |L| = 6, and S ∪ L spans at most eight edges. Both outcomes contradict the assumptions.

**Degrees at most five.** If every (j+1)-set spans at least B edges, a j-set with e edges must satisfy (22−j)(B−e) ≤ jd−2e by counting edges across its boundary. Starting at j = 10 and B = 10, the successive floors for d ≤ 5 are 7, 5, 3 and 1. For d ≤ 4 the first five floors are 8, 7, 6, 5 and 4, impossible on an independent six-set. Such a set exists by the Ramsey recursion R(3,s) ≤ R(3,s−1)+s, starting with R(3,4) ≤ 9. For d = 5, the sixteen positive weights sum to at most 20. At least twelve are one. Four independent such vertices with A give a nine-set spanning four, below the floor of five.

## Order 22 at degree six

Here T has fifteen vertices and W ≤ 30. Let p count weights one and q count weights two. Then q ≥ 15−2p. For any selection of vertices of weights one and two, every five-set must span at least as many edges as it has ones, by (1).

If p ≥ 2 take j = min(p,8) ones and max(0,15−2j) twos. The program six.cpp checks all seven selections. Generate triangle-free graphs on the selected vertices of maximum degree at most five. Degree-five vertices must be ones. A one cannot have four independent nonneighbors in the selection and hence cannot have nine nonneighbors. The program tests every allowed designation of j ones against every five-set, stopping at a violation. None survives. For p = 1 and q = 14 the one has at least nine nonneighbors among the twos, again impossible.

Thus either all weights are two or there is one each of weights one and three and thirteen twos. Both cases have W = 30. Since any degree-six pivot works, every neighbor of such a pivot has degree six. Every vertex of T has positive weight and is also reached in two steps, so the graph is regular.

Suppose v has nonneighbors x and z with respectively one and three common neighbors with v. Let a be the unique common neighbor of v and x. The nine vertices adjacent to neither v nor x, excluding v and x, form C. Four independent weight-two vertices in C would give nine edges on those four together with A and x. Thus z belongs to C by the nine-vertex Ramsey fact. The eight vertices H = C ∖ {z} have minimum internal degree at least two.

The four neighbors of a other than v and x belong to C and are independent, so include z. The neighbors of z in N(v) ∪ N(x) number at most 3+3−1 = 5, counting a only once. Hence z has a neighbor y in H. The vertex y misses a by triangle-freeness. It has two common neighbors with v and at least two with x, since x already has v as its unique exception of weight one. The two groups are disjoint. At most two neighbors of y lie in C, including z, leaving at most one in H. This is impossible.

In the all-two case the adjacency matrix Q satisfies (Q+I)² = 5I+2J, where J is the all-ones matrix. The determinant on the right is 49·5²¹, which cannot be the square of the integer det(Q+I).

## Order 22 at degrees seven and eight

For d = 7 the fourteen weights are positive. Among the weights at most two there are at most six vertices. Indeed, any four of them must span at least two edges by (1). Among seven, choose an independent triple. Each of the other four sees at least two of the triple, making these four independent, a contradiction. If there are at least four low weights, at most two can be ones, since a triangle-free four-set spans at most four edges. The total deficit Σ max(0,3−w) is at most eight, including the case of at most three low weights. Consequently W ≥ 34.

For d = 8 each weight is at least two by the nine-set bound. At most five weights are at most three, since six would give an independent triple. If a weight is two, every other low vertex has weight three and is adjacent to it by the ten-set bound. There are at most two of those vertices, since they form an independent set. Thus Σ max(0,4−w) ≤ 5, giving W ≥ 47 on thirteen vertices.

Every ten vertices in T span at least ten edges by adding v. The deletion floors on 11 through 14 vertices are 13, 16, 19 and 23. Combining with the bounds for W gives the following input to pivot.cpp.

| d | t | Maximum degree in T | M range | Completed lists | After maximal independent sets |
|---|---:|---:|---:|---:|---:|
| 7 | 14 | 6 | 23–32 | 32,607 | 5 |
| 8 | 13 | 6 | 19–28 | 83 | 0 |

On deleting an r-set U, the number of edges removed is at most both M−10 and rd−10, by (1) and w(x) ≤ d−deg_T(x). The initial screen also checks smaller deletions and the forced low weights. The next passes update lower bounds using (1), and upper bounds using W ≤ d(d−1) and w(x)+w(y) ≤ d on every edge xy in T.

The program lists maximal independent sets by Bron–Kerbosch recursion in the complement. For a pivot among candidate and excluded vertices, any new maximal independent set must use the pivot or one of its neighbors in T. After each branch the chosen vertex moves to the excluded set. A leaf with neither candidates nor excluded vertices records one maximal independent set. An independent eight in T would extend by v, which the nine-set bound forbids.

For a nonedge xy of T with no common neighbor in T, some column must contain both. Sort the demands by their last possible supporting column index. Once an uncovered demand would lose its final possible support, no later choice can succeed. The recursion permits repeated columns. It checks the remaining multiplicities, total size and deficit bounds as above. It can reject a column when even the remaining d−1 largest possible sizes cannot supply the required incidences. It also tests some ten- and eleven-set inequalities containing A using optimistic upper weights.

Finally try each maximal independent residual set and then other residual subsets with both completions. Every list gives a sparse half. The ordering only finds witnesses faster. A failed search would stop the program. The independent audit reconstructs each terminal graph, checks triangle-freeness, degree and maximality at order 22, completes the recorded subset, and recounts ordinary edges directly. It checks witnesses, while coverage depends on the generator, the reductions and the search code.

## Reproduction

Use Python 3.10 or later, GCC with C++17 and unsigned 128-bit integers, Bash and nauty 2.8.8. The recorded runs used GCC 13 and the Ubuntu package nauty 2.8.8+ds-5. If the generator is installed as geng set GENG=geng. The four degree-seven jobs run concurrently. The runner prints its temporary directory and retains the generated certificates there.

```bash
sha256sum -c SHA256SUMS
python3 -B test_pivot_half.py
bash run.sh
```

The runner checks small.txt, results.txt and audit.txt. The small rows give n, d, t, graph count, retained count, completed lists and unresolved lists. The first seven lines of results.txt give the number of ones, selected vertices, generated graphs, candidate designations and survivors. The following blocks report degree-seven shards 0 through 3 and degree eight. The depths line counts calls after each number of columns. The independent field counts lists remaining after testing maximal independent residual sets. The terminal files contain a graph6 string, one decimal bit mask per column, a residual subset mask and a pivot flag.

To check a single graph and count all minimizing subsets, run the following from the extracted directory.

```python
import json
from pivot_half import pivot_half
with open("circulant.json") as f:
    result = pivot_half(**json.load(f))
assert result["minimum_induced_edges"] == 8
assert result["optimal_subsets"] == 44
```

The default budget is one million residual subsets. A larger requirement produces an explicit inconclusive result. Set max_subsets to None to remove that limit. The solver applies to an individual graph at any order. The finite theorem ends at 23.
