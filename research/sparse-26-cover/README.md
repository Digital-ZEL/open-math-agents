# Two cases for sparse halves at order 26

**Result.** Suppose a maximal triangle-free graph on 26 vertices has at least fourteen edges on every thirteen vertices. Choose a maximum-degree vertex x that leaves the fewest edges outside its closed neighborhood. The only remaining counts on the seventeen vertices there are **38 and 39**.

This is a computer-assisted partial result for [Erdős 128](https://www.erdosproblems.com/128). At order 26 the proposed bound is thirteen edges. Saturating a putative counterexample preserves the violation and can increase its maximum degree. The conclusions below concern the saturated graph.

| Maximum degree eight, nonregular | Previous range | New range |
|---|---:|---:|
| Any maximum-degree vertex | 36–42 | 38–42 |
| One minimizing the residual count | 36–39 | 38–39 |

We use the [marked-edge reduction](https://github.com/Digital-ZEL/open-math-agents/pull/86) and its predecessors. These force the maximum degree and nonregularity in the table. We exclude the two lower counts by constructing just one side of a marked edge. Every surviving candidate then fails a necessary coverage test on the other side.

The two programs agree on every core and on all 1,332,608 assignments reaching the last test. A separate Python audit checks all 1,304 of these at 36 and a sample of 2,131 at 37. Run it from this directory.

```bash
python3 -B check_sample.py
```

The finite verification through order 25 stands. Order 26 and the general conjecture remain open here. There is no prize claim.

## Marking one neighbor

Call a degree-eight vertex full. Let T be the graph outside x and its neighbors, and let m be its edge count. In the two cases under test, m is 36 or 37. By the [weight bound](https://github.com/Digital-ZEL/open-math-agents/pull/82), at least 51 edges join the eight neighbors of x to T. Each contributes at most seven, so at least three neighbors are full.

Choose a full neighbor y maximizing the edge count e outside N(x) and N(y). Write

    A = N(y) ∖ {x}       B = N(x) ∖ {y}
    Z = V ∖ (N(x) ∪ N(y))       T = G[A ∪ Z].

A and B are independent sets of size seven, and Z has ten vertices. Use the earlier bound q = m−e ≤ 31 for this choice of y. The q edges go from A to Z. Every nonedge has a common neighbor by maximality. In particular each vertex of Z meets both A and B.

**Columns.** For a neighbor b of x put C = N(b) ∩ T. This column is an independent dominating set of T. A missing edge from b to a vertex of T requires a common neighbor there, since no neighbor of x sees b. The column of y is A. A column has size at most seven, and a singleton cannot dominate seventeen vertices at this degree.

For each b in B with seven entries, b is full. Its outside graph relative to x is T with C removed. Since C is independent, the choice of y gives

    m − Σ deg_T(i) over i in C ≤ e.

Thus the sum must reach q. At least two vertices of B are full. In a relaxation allowing repetition it suffices to require one possible size-seven column.

## Bounds before assigning the masks

Let U be a set of s vertices in Z with c internal edges. Write L for its number of incidences into A. The same bounds apply with B in place of A. First L ≥ s. From the earlier deletion floors on subsets of a full vertex's residual we also have the following bounds on c+L.

| s | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Lower bound | 9 | 14 | 17 | 20 | 25 | 30 | 34 |

For s = 4 adjoin x to A and U and use the whole-graph twelve-vertex floor nine. For the other sizes use the residual on A and Z directly.

**Use both endpoints.** Include U, x and optionally y, writing h = 1 when y is included and zero otherwise. Take the k = 12−s−h cheapest vertices of A by their number of neighbors in U, provided 1 ≤ k ≤ 7. The resulting thirteen vertices require the selected fees to sum to at least

    t = max(0, 14−c−h(k+1)).

Since the most expensive of these k fees is at least ⌈t/k⌉, we have L ≥ t+(7−k)⌈t/k⌉. In particular every vertex of A or B has at least 12−e neighbors in Z, by taking both endpoints and all of Z.

Let f(U) be the largest of the lower bounds and D(U) the sum of 8−deg_Z(i) over U. Enforce

    f(U) ≤ L ≤ min(D(U)−f(U), q−f(Z ∖ U)).

The first upper bound reserves room for B. The second reserves incidences for the complement. Count only profiles with total exactly q. Adjacent rows must use disjoint subsets of A. Each residual degree is at most m−30 by deleting one vertex, and at most seven by maximality on its nonedge with x.

## Constructing the residual

Enumerate all 12,172 triangle-free cores on ten vertices up to isomorphism with nauty 2.8.8. Both programs use the entire stream for each m. Neither needs a preselected list of surviving core indices.

Order core vertices by most earlier neighbors, then largest degree, then smallest original label. A profile assigns each row its number of neighbors in A. Check the inequalities on all newly completed subsets as each load is fixed. The first program uses the fee formula. The second tries totals in order, maximizing the sum of the k cheapest fees by balancing the seven entries. Moving one unit from a largest to a smallest fee when they differ by at least two cannot decrease the sum of the k smallest.

**Symmetries.** Within each class of core vertices interchangeable by transposition, put the loads in increasing order, allowing equality. With these loads fixed, take a lexicographically least sequence of row masks under permutations of A and of equal-load twins. At each step the columns with identical earlier histories form consecutive blocks. Fill a given number of positions in a block from its low end. Otherwise an exchange would decrease the current mask.

For any earlier equal-load twin j, exchanging its row with the present one and minimizing the new mask within the blocks before j cannot decrease the mask at j. Both programs enforce this test. It preserves a representative, with no uniqueness assumption.

**Search order.** The first traversal groups profiles by prefix. For each partial column it bounds the number of additional rows by the independence number on the still eligible rows of Z, computed by including or excluding one vertex. Sum the resulting upper bounds and the required minima to test feasibility of q. The second traversal handles profiles separately, visits loads and masks in reverse order, and bounds remaining hits simply by the number of rows left.

## Deletion and coverage

For D in T write loss(D) for the sum of its degrees in T minus the number of edges within D. This counts edges removed exactly once. Keeping x with twelve vertices of T shows that deleting any five must lose at most m−14 edges.

For any prospective column C of size s, keep x, its owner and the eleven vertices of T outside a six-set D. They span m−loss(D)+1+s−|C ∩ D| edges. Consequently

    loss(D) + |C ∩ D| ≤ m+s−13.

Apply this first to A. For a column of size six, taking D = C bounds its degree sum by m−13. For size seven, deleting the largest six degrees in C bounds their sum by m−12. Apply these cheap tests before testing all D.

**Recovering the other side.** A column for B intersects Z in an independent set S. It contains exactly those vertices of A with no neighbor in S. Indeed A is independent, so omitting any such vertex would violate domination. Test domination on Z as well. The other program lists maximal cliques in the complement of T by the Bron–Kerbosch algorithm. Both enforce the support bound 12−e and the full-column comparison with q.

**Coverage.** Each row in Z needs a common neighbor with x in B. Each nonedge of T without a common neighbor in T needs a column containing both ends, except that y already covers pairs in A. Test these requirements first on the preliminary list of columns and again after removing columns that fail a six-deletion inequality.

This is a relaxation. Each requirement can use any surviving column, even if their collective demands would be incompatible. Failure of even one requirement precludes every completion. This happens in every case tested here.

## Cross-checking the enumeration

| Test passed | m = 36 | m = 37 |
|---|---:|---:|
| Cores with a profile | 362 | 1,162 |
| Exact profiles | 4,636 | 71,834 |
| Residual constructions | 182,720,278 | 6,673,239,290 |
| Five deletions | 20,333,110 | 563,189,928 |
| Marked column | 20,329,355 | 470,418,497 |
| Full candidate and union on Z | 45,679 | 17,184,486 |
| Preliminary coverage | 1,304 | 1,331,304 |
| Final coverage | 0 | 0 |

These count assignments with possible repetitions. Both programs check the initial deletions by descending degree, adding one on the marked column when applicable. One bounds the remaining loss by a prefix sum, the other by the largest remaining value times the number of choices left.

The first program uses the same prefix method for each final column. The other tries every subset of deleted core rows of size at most six. After fixing those rows the fees of the seven vertices of A are their remaining degrees plus the column indicators. They are independent, so taking the largest required fees maximizes the loss exactly.

The implementations share the mathematical bounds, labeling and symmetry convention. The replay compares all counts per core and the entire sorted multiset at preliminary coverage, with multiplicities. It stops on any survivor or mismatch.

**Direct audit.** In 3,435 selected records the Python code identifies an unmet requirement, enumerates every possible column covering it and checks each rejection. It directly recounts 38,984 sparse thirteen-sets. None of those rejections needed the comparison of outside counts. This audit does not establish exhaustiveness of the generation.

## The two remaining cases

For a minimizing x, only m = 38 and 39 remain. The lower bound 38 therefore also holds at every full vertex. The earlier upper bound 42 continues to apply to an arbitrary one.

For each of the two minima, repeat the subset screen with both choices of h. Also lift the lower bounds on incidences by summing across every bipartition of U, and by summing the bounds for one-row deletions and dividing by s−1, rounding upward. Each incidence occurs s−1 times in that sum. Require twice each bound to fit in D(U) and the bound on Z to fit in q ≤ 31.

| Minimum m | Edges in Z | Earlier cores | Revised cores |
|---|---:|---:|---:|
| 38 | 8–14 | 2,727 | 2,630 |
| 39 | 8–15 | 4,652 | 4,646 |

These lists can overlap. Passing this screen says nothing about existence of a completion. In particular the core support bound 12−e may now be zero or negative. A column with no core rows must be allowed when consistent with the other tests.

**Reusable check.** The residual_cover function accepts a labeled residual, the marked support and an optional maximizing hypothesis. Its output can give a missing row or pair with a reason for every rejected covering column. It also finds compulsory columns that uniquely cover a requirement. Charge each such column just once against the owner and degree budgets. At order 26 with maximum degree eight and floor at least fourteen, the eight column sizes must total at least 51.

In cover.json the uncovered row is zero. Each of its seven possible covering columns yields a direct sparse half. In forced.json the residual has 38 edges. Compulsory columns leave room for at most 48 incidences in all, excluding this particular marked residual. No general exclusion at 38 follows.

## Reproduction and scope

Use Python 3.10 or later, GCC with C++17, nauty 2.8.8 and Lean 4.33.1. Set GENG=geng if required. The full replay retains its temporary directory.

```bash
sha256sum -c SHA256SUMS
python3 -B check_sample.py | diff - sample-audit.txt
python3 -B -m unittest discover -v
python3 -B screen.py | diff - cores.json
g++ -O3 -std=c++17 check_cores.cpp -o check_cores
./check_cores > core-index.txt 2> totals.txt
diff totals.txt checked.txt
lean ColumnCover.lean
JOBS=4 python3 -B replay.py
```

The input core10.txt is the stream from `nauty-geng -tq 10`. Results are in results.json in the order of the count table. The per-core digest covers lines containing the zero-based index and seven counts from profiles onward, separated by single spaces and followed by LF. The record digest covers a two-byte big-endian core index followed by ten row-mask bytes per assignment, sorted by index and then by masks.

In sample.txt each line lists m, zero-based position in that sequence, core index and ten hexadecimal bytes. The file contains every record at 36. At 37 it includes the first and last record for each represented core and every position divisible by 4,096. The full replay regenerates this file.

The tests check small independent dominating sets, deletion witnesses against direct subset enumeration and every oriented edge of the Petersen and Wagner graphs. Lean checks four numerical implications concerning support, deletions, the marked choice and compulsory columns. The graph deductions and finite computations remain outside Lean.
