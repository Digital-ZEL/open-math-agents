# One minimum remains at order 26

**Result.** Suppose a maximal triangle-free graph on 26 vertices has at least fourteen edges on every thirteen vertices. Among its maximum-degree vertices choose x leaving the fewest edges outside its closed neighborhood. It must leave **exactly 39 edges on seventeen vertices**.

This continues the [column coverage argument](https://github.com/Digital-ZEL/open-math-agents/pull/90) for [Erdős 128](https://www.erdosproblems.com/128). That result and its predecessors force a nonregular graph of maximum degree eight after saturation. They left the two minima 38 and 39. This note excludes 38 and part of the search at 39.

Call a degree-eight vertex full. Choose a full neighbor y of x maximizing the number e of edges outside both open neighborhoods. The ten vertices there form a core Z.

| Necessary condition | Before | Now |
|---|---:|---:|
| Residual edges at a minimizing full vertex | 38–39 | 39 |
| Residual edges at any full vertex | 38–42 | 39–41 |
| Core edges at minimum 39 | 8–15 | 8–11 |
| Candidate cores at minimum 39 | 4,646 | 2,623 |

The new test uses the degree capacity on a few rows at a time. Four remaining columns that each need at least two hits on three rows, for instance, cannot fit if those rows have total capacity seven.

The target at order 26 is a thirteen-set spanning at most thirteen edges. Adding edges to reach maximality preserves a violation and can raise the maximum degree. This is a computer-assisted partial result. The verification through 25 stands. Order 26 and the general conjecture remain open here. No prize claim is made.

## What a completion requires

Write A = N(y) ∖ {x}, B = N(x) ∖ {y} and T = G[Z ∪ A]. Both sides have size seven and are independent. Write m for the edges in T. A neighbor b of x has a column C consisting of its neighbors in T. The column of y is A. Each column is an independent dominating set of T, by triangle-freeness and maximality.

Every row in Z needs a column from B, since it must share a neighbor with x. Every nonedge in T without a common neighbor there also needs a column containing both endpoints, except that y covers all pairs in A. Call these the requirements.

**Compulsory columns.** Start with the list of possible columns from the preceding search. A requirement with just one possible column forces that column at least once. Collect the distinct forced masks F, charging each only once even when it covers several requirements. Repeated columns remain allowed.

The marked column and F leave the following quantities.

    s = 7 − |F|                         remaining slots
    P = 7 + Σ |C| over F                 paid incidences
    rᵢ = 8 − deg_T(i) − 1[i ∈ A] − Σ 1[i ∈ C] over F

A negative slot count or row capacity is impossible. The [weight bound](https://github.com/Digital-ZEL/open-math-agents/pull/82) gives at least 51 total column incidences. Hence P+7s must reach 51.

Remove from the available list every mask meeting a row with rᵢ = 0. Those masks may already have a charged occurrence. They cannot supply another. If s is positive and the list is empty, the assignment fails.

## A certificate on at most three rows

Take any set J of rows and let R be the sum of their remaining capacities. On the available list let a be the minimum number of hits in J and b the maximum number outside J. For s positive, every completion must satisfy both inequalities

    s a ≤ R                    P + R + s b ≥ 51.

Indeed, the s columns jointly use at least s a incidences in J but at most R. They can contribute at most s b outside. These arguments apply even when columns repeat. The empty set J is useful in the second test.

The search tries subsets of size at most three among rows with 0 < rᵢ < s. Skipping other subsets is safe because every rejection has its own necessary inequality. In the absence of a rejection nothing is inferred.

**Three examples.** Rows are numbered from zero. The first ten are the core, followed by the seven vertices of A.

| Input | Remaining slots | Certificate |
|---|---:|---|
| capacity.json | 4 | Rows 7, 9, 12 require eight hits and have room for seven. |
| capacity-size.json | 4 | Rows 3, 16 have room for four. At most five hits per column fall outside. Only 24 extra hits fit but 25 are needed. |
| capacity-pack.json | 5 | All 11,628 extra multisets fail the degree or total size bound. |

If the short tests fail to decide, the optional fallback tries all multisets of s masks from the original list. This larger list is valid because capacities are tested explicitly. There is no need to impose the remaining pair requirements if even the capacity and size conditions are impossible.

The column_capacity function reports retained if its relaxation permits an assignment. A positive max_multisets enables the fallback. A cutoff is inconclusive. The default leaves this fallback off.

## Generating every residual

We use the [previous derivation](https://github.com/Digital-ZEL/open-math-agents/pull/90) of the subset inequalities, symmetries and coverage test. For clarity, these are the inputs and changes for the present calculation.

Enumerate every ten-vertex triangle-free core up to isomorphism. Choose ten loads counting the neighbors in A, in total q = m−e ≤ 31. At adjacent rows the corresponding masks must be disjoint. Each row must meet both sides. Every degree in T is at most seven, since each row must share a neighbor with x.

For a subset of u core rows spanning c edges, enforce the earlier residual floors on its union with A. The bounds on the sum of its fees into A also use x and optionally y. With h equal to zero or one, take the cheapest k = 12−u−h owners, when 1 ≤ k ≤ 7. They must supply t = max(0,14−c−h(k+1)) edges. The total fees must reach t+(7−k)⌈t/k⌉. Reserve the same lower bound for B in the row capacities, and the complementary subset's lower bound in q.

**Empty intersections matter.** Every owner on either side has at least 12−e neighbors in Z by adjoining that owner and both endpoints to Z. At e ≥ 12 allow zero. In particular an additional owner with exactly the marked column is possible in the enumeration.

The prefix traversal groups profiles with common prefixes and bounds future column sizes by independent sets. The other traversal handles one profile at a time in descending order, using balanced fees and a remaining-row bound. Both use the same greedy labeling, equal-load twin symmetry and interchangeable owner blocks described in the preceding proof.

## Testing each column list

Write L(D) for the edges of T incident to D, counting each once. Keeping x and twelve vertices of T gives L(D) ≤ m−14 for five deletions. Keeping x, one owner and eleven vertices of T gives

    L(D) + |C ∩ D| ≤ m + |C| − 13

for six deletions and the owner's column C. Use this first for A and then for each candidate. A size-seven column must also have degree sum in T at least q. Otherwise the corresponding full neighbor would have more edges outside the two neighborhoods than y.

The first traversal takes an independent subset of Z and adds exactly the vertices in A avoiding that subset. It checks domination on Z. The second lists maximal cliques in the complement of T. Both apply the size, support, degree-sum and coverage tests. The degree-sum shortcuts on six and seven entries follow by deleting six members. The initial test requires a full candidate because at least three neighbors of x are full by the weight bound.

**Comparison.** The two searches agree on counts per core through the full column test. The first emits assignments passing the compulsory tests. The other emits every assignment passing coverage. Applying the compulsory tests in Python to the latter gives exactly the former multiset with all column lists.

**Direct check.** Independently enumerate all 1,024 possible core intersections, including the empty one. Rebuild the columns with sets. For each of the 12,376 eleven-sets in T count its edges directly and test the pivot and each candidate owner against it. This reproduces the final column list. Find compulsory masks afresh and try all remaining multisets when slots and initial degree capacities permit. This check bypasses the small-row inequalities.

These comparisons share core data and mathematical assumptions. The direct check verifies every terminal record. Completeness of the earlier generation still depends on the written argument and finite computation.

## Excluding 38

At m = 38 both traversals cover all 12,172 input cores. The following counts allow repeated or isomorphic assignments.

| Stage | Count |
|---|---:|
| Cores admitting exact loads | 2,571 |
| Exact load profiles | 477,574 |
| Residual constructions | 33,580,515,131 |
| Five deletions | 4,670,249,427 |
| Marked column | 3,845,296,432 |
| Preliminary full column and union | 474,018,032 |
| Preliminary coverage | 87,336,469 |
| Coverage after six-deletion tests | 1,362 |
| Compulsory tests passed | 571 |
| Capacity tests passed | 0 |

Of the 571, three have no available column. The minimum-hit test excludes 180 with one row, 23 with two and 17 with three. The total-size test excludes 33 with no rows, 179 with one and 136 with two. These counts use the first failing subset in the programmed order.

The independent multiset check on all 1,362 records tries 404,435 extra multisets. None fits. Run the short check or the direct enumeration from this directory.

```bash
python3 -B check_capacity.py
python3 -B check_capacity.py --direct
```

Thus every full vertex has residual count at least 39. The [earlier upper bound](https://github.com/Digital-ZEL/open-math-agents/pull/86) on the minimum is 39. Each full vertex has a full neighbor, and their two counts sum to at most 80 by the marked-edge identity. This gives the new upper bound 41 at an arbitrary full vertex.

## Restricting the last minimum

At m = 39 the full stream gives 4,635 cores with 1,960,884 exact profiles. The search in this note assigns masks only when e ≥ 12. This includes all cases permitting an empty core intersection.

| e | Cores | Profiles | Constructions | Covered | After compulsory tests |
|---:|---:|---:|---:|---:|---:|
| 12 | 1,376 | 65,605 | 1,368,434,355 | 31,946 | 7,234 |
| 13 | 585 | 4,041 | 138,418,090 | 2,757 | 619 |
| 14 | 47 | 125 | 10,731,490 | 21 | 7 |
| 15 | 4 | 6 | 888,025 | 0 | 0 |

Of 7,860 assignments after compulsory tests, the small-row checks exclude all but seven. All seven have twelve core edges. The fallback exhausts their 49,233 multisets and excludes every one. The direct audit of all 34,724 coverage survivors checks 50,152,334 extra multisets with the same conclusion.

**Remaining work.** The maximizing neighbor must therefore give e between eight and eleven. The remaining exact profiles are as follows.

| e | Cores | Profiles |
|---:|---:|---:|
| 8 | 199 | 422,059 |
| 9 | 413 | 583,392 |
| 10 | 761 | 565,862 |
| 11 | 1,250 | 319,794 |
| **Total** | **2,623** | **1,891,107** |

No completion of these profiles is claimed. At any full edge, the degree sum over its ten outside vertices equals the two residual counts added together and is at least 78. The total degree deficit there from ten eights is at most two.

## Replay and file formats

Use Python 3.10 or later, GCC with C++17, nauty 2.8.8 and Lean 4.33.1. Set GENG=geng if necessary. The full runs keep temporary directories.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover -v
python3 -B check_capacity.py --direct
JOBS=4 python3 -B tail.py
lean ColumnCapacity.lean
JOBS=4 python3 -B replay.py
JOBS=4 python3 -B tail.py --replay
```

The last two commands regenerate the 38 search and the part of the 39 search with e ≥ 12. Both compare the two C++ programs, then audit the saved outputs. The file profiles39.txt lists zero-based core index, edge count and number of exact profiles. Regenerate it by compiling profiles39.cpp with C++17 and running it in this directory.

Each C++ search takes m, an inclusive start index and an exclusive stop index, reading core10.txt from standard input. For example, to try the first listed profile at 39, run the following after compiling the programs.

```bash
./prefix 39 51 52 < core10.txt
./alternate 39 51 52 < core10.txt
```

The T lines encode seventeen adjacency masks, a column count and its masks. The prefix traversal also gives m and core index before these masks. The replay normalizes both formats. In terminal.txt each line begins with the index followed by the alternate record without its tag. In tail.txt the index is followed by ten hexadecimal bytes, one A mask per core row.

The counts in tail.json follow the 38 table through the compulsory tests. Full runs used the two traversal kernels. After repackaging their drivers we rechecked 113 cores at 38 and the complete e ≥ 12 search at 39. Lean checks four arithmetic implications about capacities and adjacent residual counts. Graph identities, code, finite searches and the earlier results remain external.
