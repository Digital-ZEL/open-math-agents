# The independent weight-two class at 123 edges

**Claim.** In the (2,1) case of [PR 144](https://github.com/Digital-ZEL/open-math-agents/pull/144), the weight-two class has size eight or nine. In particular six deficient vertices with eight internal edges are impossible in this marked case.

We use the hypotheses of that proof. The graph is maximal triangle-free on 28 vertices with 123 edges, maximum degree nine and at least sixteen edges on every fourteen vertices. A full vertex has degree nine. Write D for the deficient vertices, f for their number and b for their internal edge count. The weight of a full vertex is the sum of 9 minus degree over its neighbors in D. Maximize the ordered pair of weights lexicographically over oriented full edges. Suppose it equals (2,1).

Every full vertex has a full neighbor. Thus all weights are at most two and the full vertices of weight two form an independent set J. Write j for its size, L for the other full vertices and a for the number of zero weights. From PR 144 we have j ≤ 10 and (f,b) is one of (5,6), (6,8), (6,9).

## Excluding ten

Suppose j = 10.

**Five deficient vertices.** One point d of D has deficit two, the others one. If d has internal degree u, all 7−u of its full neighbors are in J. Each remaining vertex in J meets two points of D other than d. Hence J and the four points other than d induce

    2(10 − (7−u)) + 6 − u = 12 + u

edges. We have u ≤ 3 since a universal vertex in a triangle-free graph on five points would leave only four edges. This contradicts the floor of sixteen.

**Six deficient vertices.** All deficits are one. Each member of J meets two points in D and sends seven edges to L. Each member of L meets at most one point in D. Put w(v) = |N(v) ∩ J| for v in L. There are twelve such vertices, with weights w summing to seventy.

The graph on D is bipartite. Otherwise it contains a five-cycle, necessarily chordless, and the sixth point can have at most two neighbors on it. This gives at most seven edges. Since b ≥ 8, the two parts have sizes 3 and 3, or 2 and 4.

For equal parts A and B and any v in L, count the edges of J ∪ A ∪ {v} and J ∪ B ∪ {v}. Each is a fourteen-set. Together they contain the twenty incidences from J to D, twice w(v) and at most one further edge. Thus 32 ≤ 21 + 2w(v), so every w(v) is at least six. Their sum is at least 72, a contradiction.

For parts A and B of sizes two and four the graph on D is complete bipartite. Write x for the number of edges from J to A, and y₁ ≤ y₂ ≤ y₃ ≤ y₄ for the counts from J to the four individual points of B. Then

    x + y₁ + y₂ + y₃ + y₄ = 20.

Using J with all of B gives x ≤ 4. Using J with A and the two cheapest points of B gives x + y₁ + y₂ ≥ 12. By the ordering, 2(y₁ + y₂) ≤ 20 − x. Equality is forced throughout, so x = 4 and all four y values are four.

Now take J, A, one point of B and v in L. Before adding v there are ten edges, so w(v) ≥ 5. Each point of B has two neighbors in A and four in J. Its other two neighbors belong to L. Choose such a neighbor v and use a *different* point of B in the fourteen-set. Then v meets none of the three chosen points of D, so w(v) ≥ 6. It also misses the four neighbors in J of its own point of B by triangle-freeness. Hence w(v) = 6. Since v has degree nine it has two neighbors in L. Either would need at least five neighbors in J disjoint from the six of v, which is impossible.

## Remaining parameters

The weight sum is 28−f+j−a. For f = 5 the sum is 46−2b−u = 34−u, by counting the incidences at d twice, and u is two or three since the other four points span at most four edges. For f = 6 the sum is 48−2b. Thus b = 8 would force j ≥ 10. The only remaining possibilities under these tests are

| f | b | u | j | a | Minimum residual |
|---:|---:|---:|---:|---:|---:|
| 5 | 6 | 2 | 9 | 0 | 43 |
| 5 | 6 | 3 | 8 | 0 | 43 |
| 5 | 6 | 3 | 9 | 1 | 42 |
| 6 | 9 | — | 8 | 0 | 43 |
| 6 | 9 | — | 9 | 1 | 42 |

The residual at a full vertex is 42 plus its weight. If a = 0, the light vertices all have weight one. The table gives necessary conditions only. The other marked pairs can still use eight edges among six deficient vertices, so the overall table of 29 cuts is unchanged. Order 28 and the general problem remain open.

## Checks

Run `sha256sum -c SHA256SUMS`, `python3 -B check.py` and `lean Marked.lean` with Lean 4.33.1. The Python check covers the small deficient graphs, all feasible ordered counts for the unequal parts and the final parameters. Lean checks the numerical implications. The graph arguments and the earlier reductions are outside this formalization.
