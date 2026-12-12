# A ten-vertex test for a sparse half

12 December 2026 · Erdős problem 128 at order 22

**Lean-checked result.** In any simple triangle-free graph on 22 vertices, if some ten vertices span at most five edges, some eleven vertices span at most nine edges. The eleven may replace some of the original ten. The bound nine is the integer part of 22²/50. The result also applies to an induced 22-vertex set inside a larger triangle-free graph.

This gives a sufficient condition for the order-22 instance of [Erdős 128](https://www.erdosproblems.com/128). It does not settle the full instance, the general conjecture, or the separate 17-edge cut question. The conditional reduction still assumes Rings22.RefinedRemaining. The theorems here were checked locally. No priority or prize claim is made.

## Why the ten-set test works

Let A be the ten vertices and B the other twelve. Assume no eleven vertices span at most nine edges.

1. Every ten-set must span at least five edges. If it had at most four, every outside vertex would need six neighbors in it. Any two outside vertices would share a neighbor, so the outside set would be independent. That would already give eleven vertices with no edges.
2. Thus A spans exactly five edges. Each vertex in B has at least five neighbors in A. Endpoints of an edge in B cannot have any common neighbors. Consequently their neighborhoods in A form complementary sets of size five.
3. The earlier cut-to-half result rules out at most twelve edges in B. Otherwise the split would lose at most 5 + 12 = 17 edges. Hence B has at least thirteen. No vertex can have degree nine or more, since its independent neighborhood would trigger the earlier nine-set theorem. So each vertex of B has at most three neighbors in B. Some vertex v has exactly three, by averaging.
4. Let T be the five neighbors of v in A. They form an independent set. Let L contain those vertices in B with at most two neighbors in T. Every edge of B has exactly one endpoint in L because its two endpoints see complementary parts of T. Thus L is independent, and it has at least five vertices to cover thirteen edges at three per vertex.
5. The three neighbors of v in B belong to L and see none of T. Choose them and two other vertices from L. Together with T these ten vertices span at most 0 + 0 + 0 + 2 + 2 = 4 edges, contradicting step 1.

Ten.lean mechanizes this argument. The Python command also handles the easy cases constructively. In the supplied matching example every possible single addition to the seed produces ten edges, so direct extension cannot work.

## Additional constraints on a counterexample

| Setting | Necessary conditions checked in Lean |
|---|---|
| Any maximum degree | Every ten-set has at least six edges. |
| Maximum degree at most six | Every eight-set has an edge and every nine-set has at least three. |
| Maximum degree at most six, with some vertex below six | Every nine-set has at least four edges and every ten-set has at least seven. |
| A vertex of degree eight | Its eight neighbors have total degree at least 55. |

**Degree six.** Suppose ten vertices span six edges. Each of the other twelve needs four neighbors inside the ten, giving at least 48 crossing edges. The outside twelve must span at least twelve edges by the earlier deletion bound. The graph has at least 6 + 48 + 12 = 66 edges. Under a degree cap of six this forces every degree to be six. More generally, if every ten-set has at least b edges and a nine-set has s, then 13(b−s) ≤ 54−2s by counting crossing edges. This gives s ≥ 3 for b = 6 and s ≥ 4 for b = 7.

**Independent eight-sets.** Let A be independent of size eight. For each outside vertex x count its neighbors in A, capped at four. The sum of these capped counts is at least 51. To see this, every count is at least two by the nine-set result. At most five vertices can have counts at most three. Otherwise the triangle-free Ramsey bound R(3,3) = 6 gives three independent such vertices, which together with A span at most nine edges. If all counts are at least three, the sum is at least 5×3 + 9×4 = 51. If x has count two, every other vertex with count at most three must be adjacent to x and have count three by the new ten-set bound. At most two such vertices exist, since they form an independent set. The sum is then at least 2 + 2×3 + 11×4 = 52. These estimates rule out independent eight-sets under a degree cap of six. If A is the neighborhood of a degree-eight vertex, the cap discards four of that vertex's own incidences. Restoring them gives the bound 55.

## Independent checks on examples

Both examples are maximal triangle-free graphs. Each entry is the minimum number of edges spanned by a subset of the stated size.

| Graph | Maximum degree | Nine | Ten | Eleven |
|---|---:|---:|---:|---:|
| Doubled circulant | 8 | 2 | 4 | 8 |
| 73-edge graph | 7 | 2 | 5 | 7 |

The old criterion requiring a nine-set with at most one edge misses both. The ten-set criterion catches both. The second graph attains the five-edge hypothesis. This does not establish that the threshold is optimal. The independent program counted all 3,698,996 candidate subsets across the six comparisons. The Math Harness agreed on each minimum.

## Reproduction

The proof files are in this directory. Use Lean 4.33.1 with Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. From the matching Mathlib checkout with dependencies built, run the following after setting P to the criteria directory.

```sh
lake env bash "$P/replay.sh"
```

The script copies reviewed modules to a fresh temporary directory, compiles, runs leanchecker relative to the installed Mathlib imports, prints the assumptions and checks the three recorded axiom names. Ten.json, Profile.json and Reduction.json are the manifests for the installed math harness command lean-replay. Each matching receipt captures a separate pass. Profile.lean proves the necessary conditions. Reduction.lean combines them with the earlier reduction. In the Lean definitions, e counts internal edges twice, while FloorAt reports ordinary edge counts.

From the criteria directory, Python 3.10 or later can run the following without Lean.

```sh
python3 verify_graphs.py
python3 run_example.py
python3 -m unittest discover -s tests -v
```

The first command recomputes the subset minima and writes the two oracle files. The second constructs and checks an eleven-set. The last runs the six focused tests. The Python implementation is tested separately from the Lean existence proof.

The [cycle search](../cycles/) treats the six-edge equality case. The [direct proof](../degree-six/) later treated the entire degree-six range with external certificates.
