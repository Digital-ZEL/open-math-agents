# Excluding eleven core edges at the minimizing full vertex

**Conditional result for Erdős 128 at order 26.** Under the [previous reductions](https://github.com/Digital-ZEL/open-math-agents/pull/101), the maximizing core at a minimizing full vertex has **8, 9 or 10 edges**. The last 920 profiles with eleven core edges were exhausted without a search cutoff. None permits a completion.

This is a computer-assisted partial result. The other three cases remain open in this work, as does [the general conjecture](https://www.erdosproblems.com/128).

## Setup and consequence

Assume a maximal triangle-free graph on 26 vertices has at least 14 edges on every 13 vertices. Use the earlier conclusions that the maximum degree is eight and the minimum number of edges outside a full vertex's closed neighborhood is 39. Here full means degree eight.

Take a minimizing full vertex x and choose a full neighbor y maximizing the number e of edges on Z, the ten vertices outside both open neighborhoods. Write A = N(y) ∖ {x}, B = N(x) ∖ {y}. These independent sets each have seven members. Let T be the graph induced on Z ∪ A. Its 39 edges consist of the e core edges and the incidences from A into Z. A profile records the core and the ten numbers of neighbors in A. A support is the neighborhood in Z of a member of A or B.

The [prior capacity argument](https://github.com/Digital-ZEL/open-math-agents/pull/92) left 8 ≤ e ≤ 11. The computation below excludes e = 11. Consequently **every full neighbor** of this x gives a core of at most ten edges, by the maximizing choice. For any such neighbor, form the corresponding Z, A and B afresh. Each member of A or B has at least two neighbors in that Z. Indeed, take all ten core vertices, both endpoints and that member. These 13 vertices span the core edges, two edges involving the endpoints and the member's incidences into Z. At least 14 edges are required, so the support has size at least 12−e and hence at least two. The A side has at least 29 incidences into Z since 39−e ≥ 29.

## Accounting for the eleven-edge case

The table follows the same labeled profile convention as the earlier notes. An open profile can represent many assignments. A cutoff always stayed open until a subsequent search exhausted the profile.

| Stage | Profiles open | Cores open |
|---|---:|---:|
| Initial eleven-edge list | 319,794 | 1,250 |
| [Single supports and deficits](https://github.com/Digital-ZEL/open-math-agents/blob/2c294ebaad22617a6ce5a2058c604aa3e886ff13/research/erdos128-deficit26-20261230/README.md) | 291,963 | 1,249 |
| [Joint loads](https://github.com/Digital-ZEL/open-math-agents/blob/4f2f70c754ab3ccd52d70b9eed96f7bb4af03b14/research/erdos128-joint26-20261230/README.md) | 263,987 | 1,247 |
| [Simultaneous intersection bounds](https://github.com/Digital-ZEL/open-math-agents/blob/2bc8208b9050b33314bfaf6d9a28e2372ea6aabf/research/erdos128-fees26-20261230/README.md) | 250,715 | 1,247 |
| [Compatible loads on both sides](https://github.com/Digital-ZEL/open-math-agents/blob/e62b70b05f6d46f6ff17e84b9375587ec5356634/research/erdos128-both26-20261230/README.md) | 249,427 | 1,247 |
| [Forced cross edges](https://github.com/Digital-ZEL/open-math-agents/blob/a7519728ba1e8f53979e9fded6287a357f527dd0/research/erdos128-cross26-20261230/README.md) | 61,819 | 1,237 |
| [Joint columns](https://github.com/Digital-ZEL/open-math-agents/blob/8816187109d8b00763b15b2cd3a6da04eab495a6/research/erdos128-columns26-20261230/README.md) | 25,350 | 1,192 |
| [Marked pair tests](https://github.com/Digital-ZEL/open-math-agents/blob/58a714a1436975993cda0c40c8f1e947977dbe35/research/erdos128-eleven26-20261230/README.md) | 6,103 | 704 |
| [Subset bound](https://github.com/Digital-ZEL/open-math-agents/pull/101) | 920 | 224 |
| Uncapped enumeration | 0 | 0 |

For the earlier stages we compared the set of retained core identifiers and packed load vectors with the entire input set of the next stage, rejecting duplicates. This checks continuity of the enumeration. It does not independently establish the starting reduction.

## Last 920 profiles

For each profile enumerate all seven supports on A up to permutation, allowing repetitions. Enforce independence, the prescribed row loads and the earlier necessary support and intersection conditions. For each resulting T, enumerate possible columns C = N(b) ∩ T for b in B. These are independent dominating sets of T. Their intersections with Z determine their intersections with A because a cross edge is present exactly when the two supports are disjoint.

After the earlier preliminary coverage tests, 8,033 assignments remained. For each candidate column and every ten-set U in T, require

    edges in U + 2 + |U ∩ A| + |U ∩ C| ≥ 14.

This counts the edges on U together with x, y and b. This test removed 45,774 of 95,489 candidate occurrences. The remaining lists failed as follows.

| First obstruction | Assignments |
|---|---:|
| Missing required coverage | 7,045 |
| No column of size seven | 484 |
| Subset deficit inequality | 504 |
| Total | 8,033 |

Coverage is necessary because every nonedge in a maximal triangle-free graph has a common neighbor. The [incidence bound](https://github.com/Digital-ZEL/open-math-agents/pull/82) requires at least 44 incidences in the seven columns from B. Seven columns of size at most six cannot supply them.

For the final 504 assignments let J be a subset of Z and h(J) the maximum intersection of J with a remaining column. Necessarily

    Σ over i in J of (8−deg_T(i)) − 2 ≤ 7 h(J).

The two residual edge counts at x and y sum to the sum of degrees over Z, hence at least 78. This leaves at most two missing degree units on Z. The left side therefore bounds the required incidences from B below and the right side bounds their supply above. Searching subsets in order of increasing size gave a first violation on three vertices for 125 assignments, four for 369 and six for 10.

## Verification and remaining cases

A separate uncapped traversal split equal column prefixes without the first traversal's interval pruning. It generated maximal independent sets by enumerating maximal cliques in the complement and reproduced all preliminary assignments and candidate lists. Direct ten-set counts agreed on every column. A separate search over seven-column multisets with repeated choices, degree pruning and total-size pruning also found no surviving assignment. The computations share the prior inputs and mathematical assumptions. There is no end-to-end formal verification.

| Core edges | Open profiles | Open cores |
|---:|---:|---:|
| 8 | 130,418 | 186 |
| 9 | 179,536 | 390 |
| 10 | 143,610 | 743 |
| **Total** | **453,564** | **1,319** |
