# Two tests for Erdős 128 at order 26

The tests exclude **220,149 of 1,891,107 load profiles** at minimum residual 39. They eliminate every profile on 49 of the 2,623 candidate cores. A profile specifies how many neighbors each core vertex has on one side of a marked edge. It does not specify the graph.

| Core edges | Cores before | Cores left | Profiles before | Profiles left |
|---:|---:|---:|---:|---:|
| 8 | 199 | 186 | 422,059 | 355,718 |
| 9 | 413 | 393 | 583,392 | 514,303 |
| 10 | 761 | 746 | 565,862 | 508,974 |
| 11 | 1,250 | 1,249 | 319,794 | 291,963 |
| Total | 2,623 | 2,574 | 1,891,107 | 1,670,958 |

These are necessary conditions. The counts measure the search space under the earlier enumeration conventions. No completion is claimed. Both order 26 and [the general problem](https://www.erdosproblems.com/128) remain open in this work.

## Assumptions and notation

Use the [prior reduction](https://github.com/Digital-ZEL/open-math-agents/pull/92) and [subset bounds](https://github.com/Digital-ZEL/open-math-agents/pull/90). Suppose a maximal triangle-free graph on 26 vertices has at least 14 edges on every 13 vertices. The prior reduction gives maximum degree eight. Call a degree-eight vertex full. Select a full vertex x minimizing the number of edges outside its closed neighborhood. This minimum is 39. Among full neighbors y of x maximize the number e of edges in the ten vertices Z outside both open neighborhoods. Then 8 ≤ e ≤ 11.

A = N(y) ∖ {x} and B = N(x) ∖ {y} are independent sets of size seven. For i in Z write aᵢ and bᵢ for its numbers of neighbors in A and B. Both are positive by maximality applied to the nonedges iy and ix. We have a(Z) = 39−e, using parentheses for sums over subsets. A support is the set of neighbors in Z of a single vertex of A or B. Every support is independent and has size at most seven.

For U ⊆ Z write s = |U|, c for its internal edge count, and α for its independence number. A fee is the intersection size of a support with U. For h in {0,1} put k = 12−s−h. When 1 ≤ k ≤ 7, the k smallest fees on A must sum to at least t = max(0,14−c−h(k+1)). Indeed take U, x, optionally y when h = 1, and the k cheapest vertices of A. Exchange x and y for B. Taking U = Z and h = 1 gives minimum support size 12−e.

Let L(U) be the maximum of s, F[s]−c and all applicable t+(7−k)⌈t/k⌉, with the prior floors F = (0,0,0,0,9,14,17,20,25,30,34). The last term charges the unselected fees at least the largest selected fee. Thus each side contributes between L(U) and 7α incidences.

## Fix one support on A

For a candidate support W fix its fee d = |W ∩ U|. The other six fees have sum a(U)−d, necessarily between 0 and 6α. Write that sum as 6q+r with 0 ≤ r < 6. The sum of the first j sorted fees among those six is at most

    j q + max(0,r+j−6).

Indeed choose a threshold m separating the first j from the rest, allowing ties. If m ≤ q the first j cost at most jq. Otherwise the remaining 6−j cost at least (6−j)(q+1). Subtract from the total. Only this scalar bound was formally checked in Lean 4.33.1 with Mathlib. The graph reduction and enumeration rely on the written argument and computation.

The balanced list of 6−r copies of q and r copies of q+1 attains every bound at once. Inserting d still maximizes every cheapest prefix, since we take the smaller of the prefix omitting d and the prefix including d with one fewer other fee. For k = 7 only the latter is possible.

Discard W if any U fails a fee requirement even after balancing. Every row must occur in some surviving W because its load is positive. This test allows repeated supports and does not require that seven surviving supports jointly realize the loads.

## Use the same deficits throughout B

Set fᵢ = 8−deg(i). The sum of degrees over Z equals the sum of the two residual edge counts at x and y. Both count internal edges of Z once each, and together count every edge to A or B once. Thus f(Z) ≤ 80−39−39 = 2. Put b₀ᵢ = 8−deg_Z(i)−aᵢ. Since bᵢ = b₀ᵢ−fᵢ, require simultaneously for every U

    b₀(U)−7α ≤ f(U) ≤ b₀(U)−L(U).

Try the empty multiset, ten singletons and 55 unordered pairs of rows with repetition. If none works, discard the profile.

## Worked example

Consider the core on vertices 0 through 9 with edges (0,1), (1,2), (0,3), (2,3), (2,4), (0,5), (0,6), (0,7) and loads into A given by (1,3,1,3,1,4,4,4,5,5). The loads sum to 31 as required for e = 8.

Vertices 2 and 4 have core degrees 3 and 1. Each has one neighbor in A. At full degree they would need 4 and 6 neighbors in B respectively. Since 2 and 4 are adjacent, their neighbor sets in B must be disjoint. Only seven vertices are available in B, so at least three degree units must be missing on this pair. The entire core allows at most two. This excludes the profile.

## Computational scope

Two implementations agreed on the decision for every enumerated profile. They shared the earlier assumptions and core data. One used the prefix formula and explicit deficit choices. The other sorted the balanced fees and intersected sets of admissible deficit choices. The table reports the combined effect of the tests. Some profiles can fail both.

The next question is whether a multiset of seven surviving supports can realize all ten loads and the subset bounds simultaneously.
