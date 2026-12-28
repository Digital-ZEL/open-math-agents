# Erdős 23 at order 22 · Eleven residual edges without saturation

**Computer-assisted result.** Let G be triangle-free and seven-regular on 22 vertices. If some edge leaves eleven edges outside its two open neighborhoods, then a cut crosses at least 60 of the 77 edges. Together with the [previous Lean result](../Erdos23-eleven.md), a counterexample in this regular class must leave five through ten edges at every edge. Neither step needs saturation. The enumeration below is external to Lean. It does not discharge the formal hypothesis in [PR 390820](https://github.com/lefttosolve2/open-math-agents/pull/390820).

## How the search covers the case

Suppose all cuts cross at most 59 edges. Fix the edge xy. Its open neighborhoods A and B are disjoint independent seven-sets. The remaining eight vertices D have eleven edges. Write d, a, b for degrees into D, A and B. Each side has six rows after omitting y and x respectively. A row is the neighborhood in D of that side vertex. Empty and repeated rows are permitted.

1. For S in D, put v = 2e(S), c = sum of d over S minus v. The earlier Lean theorems regularEleven and rowPeak in [RegularPeak.lean from the previous archive](../Erdos23-eleven.zip) give 7|S| ≤ 47+v, c + (|S| mod 2) ≤ 10 and c + |a(S)−b(S)| ≤ 10. Here a(S), b(S) are sums. The last inequality follows by using both neighborhood tests and a+b+d=7. A row P is independent, has size at most four and satisfies |P| + sum of d over P ≤ 13.
2. Each vertex has a+b=7−d. The sums of a and b agree by counting edges between A and B from each end. They total 56−22=34, so each is 17. Individual entries may be zero and are at most six since the endpoints have no neighbors in D. Adjacent vertices of D share no neighbors, so each pair of entries sums to at most six on either side. Swapping the ends allows lexicographic a ≤ b.
3. **Local intersection bound.** A vertex p in A with row P has exactly 7−|P| neighbors in B. Every opposite row meeting P forces a nonneighbor of p by triangle-freeness. Hence at most |P| opposite rows meet P, counting repeats. This proves also b(i) ≤ |P| for each i in P. The reverse holds by symmetry. Equality need not be imposed. [RowHits.lean](RowHits.lean) proves the bound for any regular degree.
4. Generate all multisets of six rows realizing each side's counts by nondecreasing size and index, permitting the same index again. Prune only when remaining demand exceeds the slots, goes negative or cannot accommodate the minimum row size. Test every pair in both directions. None passes.

| Enumeration | Bases with 11 edges | Capacity splits | Row pairs | Compatible |
|---|---:|---:|---:|---:|
| Recursive augmentation in bases.py and hits.cpp | 41 | 27 | 15,214 | 0 |
| Seven-vertex atlas and eleven.py | 128 | 70 | 63,871 | 0 |

The first builds every triangle-free graph by adjoining a vertex with an independent neighborhood. It canonicalizes within equal degree and neighbor-degree signatures. The second removes a minimum-degree vertex, necessarily of degree at most two since 22 < 8×3. It tries all independent attachments to seven-vertex atlas graphs and retains overlapping labelings. It tests imbalance only up to size four because complements negate the imbalance and preserve c. The two counts must not be added. As a negative control, checking only that total intersections are at most 17 leaves 144 pairs in the atlas run.

## A separate Lean result for the earlier 127 systems

[RowTranslation.lean](RowTranslation.lean) proves the general multiplicity equations and residual inequalities used in the [one-sided argument](../Erdos23-eleven.md). At y put B=N(y), T outside B and y, and M(q)=N(q)∩T. Keep x in B fixed. Given a pool covering the other rows, take z(M) to count occurrences among those rows. This gives their total and all vertex demands simultaneously. For uv in T let U be the vertices of T adjacent to neither endpoint. The residual set in the full graph consists of U, y and the members of B whose rows miss both endpoints. B is independent, so each such row contributes 1+|M∩U| edges, including the edge to y. Lean counts both orientations. The theorem assumes the graph's residual bounds and pool coverage. The enumeration, relabeling and identification of the 127 concrete inputs still need formal verification.

A separate recount on 4,803 earlier records checked 134,484 edges of T, including 1,177 records with repeated unknown rows. Omitting each contributing row's edge to y changed 112,707 counts.

## Replay

Run Python 3.10 or newer with assertions, NetworkX 3.7 and g++ with C++17. Use the pinned Lean 4.33.1 and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474 for formal replay. Compile the Lean modules separately because their helper definitions overlap.

```sh
python3 verify.py
lake env python3 /absolute/path/to/verify.py --lean
# From the extracted previous archive with double/ in the working directory
python3 /absolute/path/to/recount.py
```

The two receipt files record the Math Harness reviews. This is partial progress. The cases with at most ten residual edges and the separate screened tests on 14 and 13 vertices remain outside this result.
