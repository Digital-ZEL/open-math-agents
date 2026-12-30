# Three exclusions at degree nine

**Result.** In a maximal triangle-free counterexample to [Erdős 128](https://www.erdosproblems.com/128) on 26 vertices of maximum degree nine, deleting any degree-nine vertex and its nine neighbors leaves at least **33 edges**. A finite search excludes 30, 31 and 32.

A counterexample here would have at least fourteen edges on every thirteen vertices. Adding edges until the graph is maximal preserves that property but may raise its maximum degree. In a maximal triangle-free graph every missing edge has a common neighbor. We use maximality throughout.

Together with the [cut and weight checks](https://github.com/Digital-ZEL/open-math-agents/pull/69) and the [degree-eight argument](https://github.com/Digital-ZEL/open-math-agents/pull/70), the necessary ranges are now as follows.

| Maximum degree | Residual vertices | Residual edges |
|---:|---:|---:|
| 8 | 17 | 36–44 |
| 9 | 16 | 33–42 |

**How the search works.** Choose a degree-nine vertex v. Its neighborhood A is independent. Let T be the remaining graph, with 16 vertices and M edges. Each u in A gives a column Cᵤ of its neighbors in T. A column is independent and has size at most eight. It is maximal independent in T, since any vertex outside it in T must share a neighbor with u, necessarily in T.

We generate T by removing high-degree vertices and then trying all possible attachments to smaller graphs. We use a forced large column and the common-neighbor condition to screen T before attempting to choose nine columns together. Two multiset searches check the completions of the same screened inputs. A separate program rebuilds each terminal graph and counts the edges of an explicit sparse half.

This is a computer-assisted partial result. Neither surviving range asserts existence. Order 26 and the general conjecture remain unresolved here. The Lean statements concern two numerical steps. There is no prize claim.

## Why a large column is necessary

For i in T write wᵢ for its number of column memberships. It is positive by maximality on vi. Every four vertices of T have weight sum plus internal edge count at least fourteen, by adding A.

Call a weight low if it is at most three. Every four lows span at least two edges. Seven lows would contain an independent triple, since R(3,3) ≤ 6. Indeed, among six vertices either some vertex has three neighbors or a chosen vertex has three nonneighbors, two of which are nonadjacent. Each of the other four lows would see at least two of the triple. Their neighborhoods in the triple would intersect pairwise, making the four independent, impossible.

Thus there are at most six lows. If at least four occur, the four smallest weights sum to at least ten by Mantel’s bound of four edges. The fourth is then at least three. The first four lows contribute at most six units of deficit from four, and any remaining lows contribute at most two more in total.

With exactly three lows, adjoining A gives twelve vertices. Every twelve-set spans at least eight edges. Otherwise the fourteen outsiders each see at least seven of it, making them independent. Since a triangle-free triple spans at most two edges, the three weights sum to at least six. For at most two lows use positivity. Consequently

    Σ min(4,wᵢ) ≥ 4·16 − 8 = 56.

In particular at least one of the nine columns has size seven or eight. This also bounds a partial assignment. If its truncated sum is L and the next r columns have sizes at most s, then L+rs must be at least 56. The proof needs no assumption about overlaps between future columns.

**Formal checks.** PivotWeights.truncated derives the truncated bound from the number of low weights and the stated bounds on their smallest entries. PivotWeights.prune verifies the partial-assignment rule for a list of nonnegative incidence vectors with a bound on the sum of each vector, one per future column. Both theorems use Lean 4.33.1 and Std. The graph arguments and search are outside Lean.

## Reducing to smaller graphs

Each twelve-set in T spans at least fourteen edges by adjoining v. Summing over single deletions lifts a floor B on j−1 vertices to ⌈jB/(j−2)⌉ on j vertices. Thus the floors at 13, 14 and 15 are 17, 20 and 24.

A fifteen-set with 24 edges would have maximum degree at most four and at least three vertices of degree four. Two of these are nonadjacent and deleting them leaves sixteen edges on thirteen vertices. Thus the fifteen-set floor is 25 and the maximum degree in T is at most M−25.

Two special cases sharply reduce the input graphs.

- On fifteen vertices with 25 edges the fourteen-set floor gives degree at most five. Deleting a five would leave fourteen vertices with twenty edges and maximum degree three. At least twelve are cubic by the degree sum. At least three neighbors of the deleted vertex are therefore cubic in the remainder. Restoring the five makes these three independent vertices of degree four. Their deletion leaves only thirteen edges on twelve vertices. Hence the degree cap is four. At least five vertices have degree four. Three independent ones would leave only thirteen edges on twelve vertices. Hence there are exactly five by R(3,3) ≤ 6. They induce a five-cycle, since each has at most two neighbors and at most two nonneighbors among the five. The other ten vertices have degree three by the degree sum.
- On fourteen vertices with 21 edges the maximum degree is at most four. Any two vertices of degree four are adjacent, since otherwise their deletion leaves just thirteen edges. Thus at most two occur.

The table lists all core orders and edge counts. A repeated attachment size means that the new vertices are independent. The mixed attachment adds a five first and a six second, permitting an edge between them.

| M | No insertion | One insertion | Two or three insertions |
|---:|---|---|---|
| 30 | 16 / 30 | 15 / 25 + 5 | None |
| 31 | 16 / 31 | 15 / 26 + 5, 15 / 25 + 6 | 14 / 21 + 5,5 |
| 32 | 16 / 32 | 15 / 27 + 5, 15 / 26 + 6, 15 / 25 + 7 | 14 / 22 + 5,5 or 14 / 20 + 6,6 or 14 / 21 + 5 then 6 or 13 / 17 + 5,5,5 |

The cores have maximum degree at most four, lowered to three for 14 / 20 and 13 / 17. The next section justifies the fourteen cases.

## Why the attachment list is complete

**Maximum degree at most four in T.** Use T itself. For maximum degree five, remove a largest independent subset of the degree-five vertices. Three such vertices are impossible at M ≤ 31 by the thirteen-set floor, and four are impossible at M = 32 by the twelve-set floor. At M = 30, deleting one five leaves 15 / 25 with maximum degree four, so a second nonadjacent five is impossible. All remaining degrees are at most four by maximality of the chosen independent set. A single removed five can hit at most one old four, because the original degree-five vertices in this case form a clique.

**Maximum degree six.** At M = 31, deleting one six leaves 15 / 25. At M = 32 two nonadjacent sixes leave 14 / 20. Otherwise delete one six. The remaining 15 / 26 has maximum degree at most five. If it has a five, all its fives form a clique, since removing two nonadjacent ones would leave just sixteen edges on thirteen vertices. Delete one of these fives to get 14 / 21. On reinsertion the five hits at most one old four, and the six hits at most one current five since the original sixes form a clique.

**Maximum degree seven.** Only M = 32 is possible. Delete one seven to obtain 15 / 25.

For each core from nauty, insert vertices using independent subsets of the required size. Interchangeable new vertices use unordered choices with repetition. Skip attachments raising an old four above five in the repeated-five case, or raising an old three above five for three insertions.

**Extra pruning for 14 / 22.** Let H contain all degree-five vertices after insertion, including the nonadjacent new pair x,y. Here H has independence number two, hence at most five vertices. Each new vertex sees at most two others in H. Of the old members of H, at most one can miss x. Otherwise two missing x both see y, making them independent with x. The same holds for y. Three old members cannot be independent.

Choose the nonadjacent pair with largest sum of degrees within H. Reject if replacing either member by another vertex gives a nonadjacent pair of larger sum. These comparisons leave at least one choice. Equal scores are retained.

## Testing one column and then nine

For any four deleted vertices D the number of lost edges is the sum of their degrees minus e(D). This cannot exceed M−14. For a column C of size s and five deleted vertices D, adjoin v and the owner of C to the remaining eleven. The necessary inequality is

    Σ deg_T(i) over D + |C ∩ D| − e(D) ≤ M + s − 13.

The code sorts by degree plus the hit indicator. In either test, if the number still to choose times the largest remaining charge fits the remaining budget, no continuation can violate it. Edges among the deleted vertices can only reduce the charge.

**Early column test.** Deleting the largest min(s,5) degrees in C loses exactly their sum. For s ≥ 5 this is at most M+s−13. For s = 2,3,4 the bound is M minus 24, 19, 16 respectively. Indeed every eleven vertices outside C span at least thirteen edges. The deletion floors are 16, 19, 23 at sizes 12, 13, 14. At 14, equality at 23 gives maximum degree four and at least four vertices of degree four. Deleting two nonadjacent ones leaves only fifteen edges. Columns of size zero or one cannot dominate T.

The program uses the Bron–Kerbosch algorithm on the complement to enumerate maximal independent sets. It requires a surviving column of size at least seven. Each nonedge of T without a common neighbor in T must be covered by a column containing both ends. Repeat these tests after the full five-deletion check.

**Joint search.** Order columns by decreasing size and then by mask. Choose nine in nondecreasing index order, allowing repetition. Each row i has capacity 9−deg_T(i). Enforce the truncated weight bound and never pass the last possible support of an uncovered pair. At completion require positive weights and the four-set inequality. The alternative search first chooses a column through a required pair, excluding earlier supports in later branches for that pair. Once all pairs are covered, fill the remaining slots by multisets. The replay compares the two terminal lists with multiplicities.

## Witnesses and replay

For a subset F of T and a choice of whether to take v, the remaining vertices of a half must come from A. The column fees are |C ∩ F| plus one if v is present. Taking the cheapest required number minimizes the cost for this choice. The search stops at its first witness. For example, the first 30-edge record has a sparse half given by the set below. The audit rebuilds each graph and verifies triangle-freeness, maximality, degree, half size and edge count.

    0, 1, 2, 3, 4, 5, 6, 19, 20, 21, 22, 23, 24

| M | Residual assignments tried | Screened inputs | Final assignments | Without a witness |
|---:|---:|---:|---:|---:|
| 30 | 17,926,534 | 2 | 39 | 0 |
| 31 | 450,218,810 | 11,942 | 96 | 0 |
| 32 | 2,940,675,046 | 9,318,138 | 1,560 | 0 |

These are search counts with possible repetitions and isomorphisms. Both completions start from the same screening program. The Python solver separately rules out all 541 distinct labeled residuals appearing in the terminal files, testing 74,545 assignments and 8,339,281 residual masks. It lacks the four-set prefilter, so its count differs. These checks do not independently establish completeness of the input generation.

Use Python 3.10 or later, GCC with C++17 and unsigned 128-bit integers, nauty 2.8.8 and Lean 4.33.1. Set GENG=geng if needed. The full enumeration uses several gigabytes of temporary storage. It retains the printed replay directory.

```bash
sha256sum -c SHA256SUMS
python3 -B check_witnesses.py --resolve
lean PivotWeights.lean
python3 -B -m unittest discover -v
JOBS=4 python3 -B replay.py
```

In results.json each screen row counts cores, retained cores, constructed residuals, those with an independent seven-set, those passing four deletions, those passing early column coverage and those passing full coverage. The completion row counts calls at depths zero through nine, positive assignments and terminals. The terminal files use sixteen adjacency masks, nine column masks for vertices 16–24 and a witness mask. The pivot is vertex 25.

For a quick audit omit --resolve and the full enumeration. For one residual, call pivot_completion with the arguments in example.json. A budget cutoff is inconclusive. The solver accepts a custom floor. An extension at a weaker floor need not obstruct the sparse-half bound.
