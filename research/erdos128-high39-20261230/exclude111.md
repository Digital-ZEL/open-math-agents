# Excluding 111 total edges at residual 40

In the [order-28 setup](endpoint40.md) with maximum degree nine, suppose deleting the closed neighborhood of a degree-nine vertex leaves 40 edges. **The whole graph has at least 112 edges.** Indeed the [incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/105) gives at least 9+40+62 = 111. We exclude equality by a computer-assisted argument.

Assume equality. Use T for the eighteen remaining rows, d for degree within T, w for weight into the nine owners and e for internal edge count. Write f(U) = w(U)+e(U), with w and d summed on sets. We have w(T) = 62. By [the preceding reduction](endpoint40.md), the rows of weight below four, called L, have sorted weights 22222, 222233 or 1233333. All other rows B have weight four. Put N = |B|.

## A tight triple

For any triple J in T give each outside row v the value

    c(v) = w(v) + |neighbors of v in J|.

The four-row and five-row inequalities from the preceding note give

    c(v) ≥ 11−f(J),
    c(u)+c(v)+1[uv is an edge] ≥ 16−f(J)   for distinct outside rows.

Deleting J removes at most 18 edges. Consequently

    Σ c(v) = 62−f(J)+d(J)−e(J) ≤ 80−f(J).

If f(J) ≤ 6, the fifteen values sum to at least 15(11−f(J)), exceeding this upper bound. Thus every triple has f(J) ≥ 7.

Call J tight when f(J) = 7. All fifteen values are at least four and any two fours must be adjacent. There are at most two fours by triangle-freeness. The upper bound is 73, so **exactly two values are four and the other thirteen are five**. In particular, for a tight triple inside L each row of B has at most one neighbor in J and at least N−2 rows of B meet J.

This already excludes 22222. Its five rows need at least six edges, so they induce the complete bipartite graph with parts of sizes two and three by equality in Mantel's bound. The independent part of size three has f = 6.

## Finite check for the remaining lists

Label L in the indicated weight order. The following recipe uses labeled graphs throughout.

1. Enumerate all triangle-free graphs on L. Require f ≥ 16 on every five-set of L. Reject any triple with f below seven. For each tight triple check the values on the other light rows: all must be four or five, with at most two fours, adjacent if there are two.
2. A possible neighborhood M in L of a row of B must be independent. Require f(U)+|M ∩ U| ≥ 12 on every four-set U of L by adjoining that row. For every tight triple J in L require |M ∩ J| ≤ 1. Enumerate all such M, including the empty set when allowed.
3. For each singleton or pair S in L compute

       R(S) = min(Σ over S of (9−w(i)), b + e(S)) − Σ over S of deg_L(i),

   where b is 8 for a singleton and 12 for a pair. These are the one- and two-row deletion bounds on d(S)−e(S). Thus at most R(S) edges join S to B.
4. For r = 0, 1, 2 in order, try every choice of r distinct tight triples in L and every such S. If **every** allowed M meeting all chosen triples also meets S, require R(S) ≥ N−2r. Indeed at most two rows of B miss each chosen triple. For r = 0 the implication tests all M. It holds vacuously if no M meets all chosen triples. Reject at the first violation.

The counts are numbers of labeled graphs remaining, with no identification of symmetries. All graphs passing the triple tests had a nonempty family of possible neighborhoods.

| Light weights | After five-set test | After triple tests | After r = 0 | After r = 1 | After r = 2 |
|---|---:|---:|---:|---:|---:|
| 22222 | 10 | 0 | 0 | 0 | 0 |
| 222233 | 286 | 150 | 6 | 6 | 0 |
| 1233333 | 3,505 | 650 | 350 | 80 | 0 |

For example, take the complete bipartite graph on two triples of weights 223 each, with the edge between the two threes deleted. Both parts are tight. A neighborhood meeting both parts must contain the two threes by independence. At least 12−4 = 8 rows must meet both, yet each three already has two light neighbors, leaving room for at most 9−3−2 = 4 more.

Two checks, one adding vertices with independent neighborhoods and one scanning all edge subsets, agreed on the first rejecting stage for each of the 800 graphs passing the triple tests. This excludes equality. The 40-edge residual at higher totals remains open here.
