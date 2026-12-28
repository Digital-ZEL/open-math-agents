# Erdős 23 at order 22 · Sharp regular bound without saturation

**Every simple triangle-free seven-regular graph on 22 vertices has a cut crossing at least 61 of its 77 edges. The bound is sharp even among nonsaturated graphs.** Equivalently, the smallest number of monochromatic edges under a two-coloring is at most 16, or 32 counting both orientations.

This is a computer-assisted result. Lean checks the local inequalities and all 32 final cut counts. The two finite enumerations, the translation to concrete edge lists and the exhaustive sharpness check run outside Lean. The result strengthens the [earlier saturated case](../Erdos23-seven-pivot.md) and includes the [eleven-edge case](../row-hits/). It does not settle the full order-22 problem or discharge the Lean hypotheses of [PR 390820](https://github.com/lefttosolve2/open-math-agents/pull/390820).

## Reduction to an edge with maximum residual count

Suppose every cut crosses at most 60 edges. For any edge xy the open neighborhoods A=N(x) and B=N(y) are disjoint independent sets of size seven. Let D be the remaining eight vertices, and write m=e(D). Pick xy maximizing m. For i in D write d(i), a(i), b(i) for its degrees into D, A, B. Use d(S), a(S), b(S) for sums over a subset S of D, and put v=2e(S).

The cut of any set Z crosses 7|Z|−2e(Z) edges. Apply this to S together with both endpoints, then to S together with A or B. This gives

```
7|S| ≤ 48+v
7|S| ≤ 11+v+2a(S)
7|S| ≤ 11+v+2b(S).
```

The last two are equivalent to d(S)−v+|a(S)−b(S)| ≤ 11. Taking S=D in the first gives m≥4 at every edge. A triangle-free eight-vertex graph has at most 16 edges. For any edge uv whose residual count is r, the ten-set consisting of the residual vertices and the two endpoints crosses 68−2r edges. So r≤3 supplies a cut immediately, while r>m contradicts the choice of xy.

## Rows and completions

1. Each side has six vertices after its endpoint is removed. Neither endpoint sees D. Thus 0≤a(i),b(i)≤6 and a(i)+b(i)=7−d(i). The sums of a and b are equal by counting edges between A and B from each side. Each equals 28−m. Adjacent vertices in D have disjoint neighbors in A and likewise in B, so a and b separately sum to at most six on each such pair.
2. For p in A other than y, its row P=N(p)∩D is independent. Write k=|P|. Exactly k vertices of B are nonneighbors of p, since its degree into B is 7−k. These nonneighbors exclude x. Therefore k≤6 and any opposite row meeting P consumes one of those k slots. In particular b(i)≤k for every i in P. The analogous bound holds on the other side. See the general [Lean intersection bound](../row-hits/RowHits.lean).
3. The cut of (A minus p) together with P gives 42+9k ≤ 60+2a(P). The B test on P gives 7k ≤ 11+2b(P). Adding and using a(P)+b(P)+d(P)=7k yields 2(k+d(P))≤29. Thus k+d(P)≤14. [SharpRow.lean](SharpRow.lean) proves this as ChargeFlip.sharpRow and includes ChargeFlip.sixteenTests.
4. Between the two lists of six vertices, choose a zero-one matrix of missing edges. Its row and column sums are the corresponding row sizes. Every intersection forces a missing edge. **Disjoint rows may also have a missing edge.** This freedom and the zero capacities above allow nonsaturated graphs. Conversely such a completion has the required degrees and cannot create a triangle. Edges within D were checked initially, rows are independent, and a cross edge has disjoint rows.
5. Test the residual interval [4,m] at every edge of each completion. For each retained primary record, [cuts.json](cuts.json) provides an explicit coloring with 61 crossings. [FinalCuts.lean](FinalCuts.lean) checks the 32 counts by kernel computation on lists of undirected edges. Every hypothetical counterexample would reach this stage, a contradiction.

## Two ways to enumerate

The primary search starts with the empty graph, adding a vertex with an arbitrary independent neighborhood. It canonicalizes by degree and neighbor-degree signatures, trying all permutations within each signature class. This covers all 410 triangle-free bases up to isomorphism, including 402 with four or more edges. It swaps endpoints to keep a lexicographically no larger than b. It builds multisets of independent rows in nondecreasing size and index, allowing repeats and empty rows. Each step respects outstanding demands and the remaining slot count. Missing edges are chosen one row at a time. Forced intersections and columns requiring every remaining slot are compulsory. All subsets of the other columns with positive demand are tried.

The second search adjoins a vertex to every triangle-free seven-vertex graph in the NetworkX atlas, retaining different labels and checking the canonical catalogue against the first. Both orientations of the capacity vectors are allowed. It places each vertex of D into its required number of slots. Slots with identical contents are interchangeable, so only an initial segment of each equal group need be selected. It constructs **present** edges by columns with the required sums, excluding intersecting rows. It counts the complementary twelve-set cut directly at each edge and finds a cut for every remaining record by fixing vertex zero and optimizing its independent neighbors after coloring the other fourteen vertices.

| Search | Row pairs | Completed graphs | In residual interval | Without a 61-edge cut |
|---|---:|---:|---:|---:|
| Missing edges by rows | 5,992,489,175 | 1,105,826 | 32 | 0 |
| Present edges by columns | 11,974,133,538 | 2,211,107 | 55 | 0 |

Counts include overlapping records. They do not count distinct graph isomorphism classes. In [primary.txt](primary.txt) the columns give m, bases, capacity splits, left lists, right lists, row pairs, locally compatible pairs, completions and interval survivors. In [secondary.txt](secondary.txt) they give m, splits, pairs, completions and survivors. The primary has four survivors at m=11 and 28 at m=12. At m=10, 416,708 completed graphs all fail the interval test. The earlier 17-loss search used tighter filters.

## A sharp nonsaturated example

The second line of [records.txt](records.txt) gives m followed by 22 adjacency masks, with bit j denoting vertex j. The corresponding edge list is graph01 in FinalCuts.lean. Its nonadjacent pairs with no common neighbor are (2,12), (3,18) and (4,17). Each could be joined individually without a triangle. [sharp.py](sharp.py) fixes vertex 21 on one side and tries all 2,097,152 cuts up to color exchange. Exactly ten attain the maximum of 61. Thus even with saturation explicitly excluded, 15 monochromatic edges cannot always be achieved.

## Reproduce

Use Python 3.10 or newer with assertions enabled. The full searches also use NetworkX 3.7 and g++ with C++17. The Lean replay uses Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.

```sh
python3 verify.py
python3 search.py
# In the pinned Mathlib environment
lake env python3 /absolute/path/to/verify.py --lean
```

The verifier reconstructs the Lean witness file from the masks and Math Harness colorings, checks the example and optionally rebuilds and replays the two standalone Lean modules. The search regenerates both base catalogues, checks the complete count tables and compares the primary records byte for byte. JOBS sets the worker limit and defaults to six. Math Harness receipts 218 and 233 cover the two Lean theorems. The separate sums receipt checks arithmetic only. No formal coverage claim is made for the search programs.
