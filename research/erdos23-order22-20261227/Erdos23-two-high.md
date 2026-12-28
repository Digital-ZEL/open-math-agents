# Erdős 23 on 22 vertices · Two high vertices

**Necessary conditions.** Keep the triangle-free, common-neighbor, degree and deletion assumptions from the [three-high theorem](https://github.com/Digital-ZEL/open-math-agents/blob/86e6a30714ed1b0fc8d721181c8dc37d363dbcc1/research/erdos23-order22-20261227/Erdos23-three-high.zip). Suppose exactly two independent vertices have degree seven and no coloring leaves at most 17 monochromatic edges. The two high vertices must have **3, 4, 6 or 7 common neighbors**.

Write T for these common neighbors, S for the low vertices meeting exactly one high vertex and Z for the low vertices meeting neither. Let q(X) be the sum of degrees in W over X, counting both ends of an edge internal to X.

| Common neighbors | Additional necessary conditions |
|---|---|
| 3 or 4 | T contains a vertex of degree four and q(S)+q(T) ≥ 50. |
| 6 or 7 | Every vertex in T has degree at least five. |

The two high vertices give 14 incidences and there are 20 low vertices. Thus |S|+2|T|=14 and |Z|=6+|T|. Adding the two pivot inequalities gives q(Z) ≥ 42+q(T). As q(Z) ≤ 6|Z| and q(T) ≥ 4|T|, the common-neighbor count is at least three. If all vertices of T have degree at least five, the same argument gives |T| ≥ 6.

Otherwise let t be a degree-four vertex of T. Its remaining neighbors x and y are a nonadjacent pair dominating Z. Start a cut with the two high vertices. Add the neighbors of x in Z and also y. Repeat with x and y interchanged. On adding the two gain inequalities each common neighbor is counted twice, with a penalty of four. Its degree is at least four, so the extra term is nonnegative. The two gains together are at least q(Z). Each is at most m−32, where m counts ordinary edges. Consequently q(T)+q(S) ≥ 50.

The pivot bound also gives q(T) ≤ 6|T|−6. Since q(S) ≤ 6(14−2|T|), the degree sum q(S)+q(T) is at most 78−6|T|. At |T|=5 that is just 48, contradicting the lower bound 50. This leaves three or four when T contains a degree-four vertex.

**Scope.** This is a restriction on possible counterexamples. It does not prove a cut for all two-high graphs. In particular the one-high and regular alternatives remain separate.

**Verification.** The standalone theorem is `ChargeFlip.twoHighProfile` in `TwoHigh.lean`. It was compiled and replayed on Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. Only `propext`, `Classical.choice` and `Quot.sound` were reported. Its definitions overlap the other standalone sources. Compile each file separately. The earlier three-high archive records the preceding submission revisions.

## Remaining two-high cases

Adding the two pivot inequalities bounds the degree sum on T by the degree sum on Z minus 42. Use four as the degree floor and six as the ceiling for all low vertices. The resulting bounds below are necessary and need not be sharp. The cases concern possible counterexamples only.

| Common neighbors | Meet one high | Meet neither | Degree sum on T | Degree sum on Z |
|---:|---:|---:|---:|---:|
| 3 | 8 | 9 | 12 | 54 |
| 4 | 6 | 10 | 16–18 | 58–60 |
| 6 | 2 | 12 | 30 | 72 |
| 7 | 0 | 13 | 35–36 | 77–78 |

For example, at three common neighbors, q(T) is at least 12. There are only nine vertices in Z, so q(Z) is at most 54. Since q(T)+42 ≤ q(Z), both bounds are equalities. Thus all three common neighbors have degree four and all nine vertices in Z have degree six. Each common neighbor gives a pair dominating Z. Whether the three pairs can coexist with every cut below the target remains open here.

The four arithmetic deductions were checked separately in standard-library Lean 4.19.0. They use the graph identities proved by the standalone Lean 4.33.1 theorem.

[Open Math Agents submission](https://github.com/lefttosolve2/open-math-agents/pull/390031) · [Submitted file and standalone proof](https://github.com/Digital-ZEL/open-math-agents/blob/5e7fcb130b1f0ff7c3e063213edc4ae025cac520/research/erdos23-order22-20261227/Erdos23-two-high.zip) · [Hosted check for the final revision](https://github.com/lefttosolve2/open-math-agents/actions/runs/52194886698)
