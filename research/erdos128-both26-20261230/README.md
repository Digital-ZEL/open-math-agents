# Both sides of a full edge in Erdős 128 at order 26

Testing the opposite side of the marked edge eliminates **32,738 more profiles and three entire cores** from the [previous enumeration](https://github.com/Digital-ZEL/open-math-agents/blob/2bc8208b9050b33314bfaf6d9a28e2372ea6aabf/research/erdos128-fees26-20261230/README.md). The two sides now satisfy their separate intersection tests with compatible core degrees. Edges between the sides remain to be tested.

| Core edges | Profiles before | Excluded | Profiles left | Cores before | Cores left |
|---:|---:|---:|---:|---:|---:|
| 8 | 282,876 | 17,890 | 264,986 | 186 | 186 |
| 9 | 421,002 | 9,985 | 411,017 | 393 | 392 |
| 10 | 424,129 | 3,575 | 420,554 | 746 | 744 |
| 11 | 250,715 | 1,288 | 249,427 | 1,247 | 1,247 |
| Total | 1,378,722 | 32,738 | 1,345,984 | 2,572 | 2,569 |

## Degree accounting

Keep the earlier hypotheses. A hypothetical maximal triangle-free counterexample on 26 vertices has at least 14 edges on each 13-set and maximum degree eight. Call a degree-eight vertex full. For a full vertex v let m(v) count edges outside its closed neighborhood. Choose x minimizing m, with m(x) = 39. Among full neighbors y maximize the number e of edges in the ten vertices Z outside both open neighborhoods.

Write A = N(y) ∖ {x} and B = N(x) ∖ {y}. Each is independent of size seven. The support of a member of either side is its set of neighbors in Z. At a core vertex i let aᵢ and bᵢ count the supports containing i on the respective sides. Both are positive by maximality. Put fᵢ = 8−deg(i). Then

    bᵢ = 8 − deg_Z(i) − aᵢ − fᵢ.

The sum of degrees on Z equals m(x)+m(y). Each core edge counts twice and each edge to A or B once. Hence the sum F of the deficits is at most 80−39−39 = 2, and m(y) = 41−F. Allow the empty deficit multiset, ten singletons and 55 pairs with repetition.

## Test on B

For each surviving A profile, ask whether at least one deficit multiset permits seven independent supports on B with the prescribed bᵢ. Retain the earlier subset floors and support sizes from 12−e through seven. For any U ⊆ Z spanning c edges, sort the seven intersection sizes with U as d₁ ≤ ⋯ ≤ d₇. For h in {0,1} put k = 12−|U|−h. Whenever 1 ≤ k ≤ 7 require

    c + d₁ + ⋯ + dₖ + h(k+1) ≥ 14.

Use U, y, the k cheapest members of B and optionally x when h = 1. A single assignment must work for every U and h. Count each original profile once regardless of its number of witnesses.

## A profile excluded by hand

Let Z have vertices 0 through 9 and edges (0,1), (0,2), (0,3), (2,4), (3,4), (0,5), (0,6), (1,7). Take the earlier surviving loads on A to be (1,2,3,3,3,3,3,2,4,7). Before deducting deficits, the capacities on B are

    (2,4,3,3,3,4,4,5,4,1).

Vertices 1 and 7 are adjacent, so their neighbors in B must be disjoint. Their combined capacity is nine. Both available deficit units must therefore fall on this pair. In particular b₀ = 2 and b₉ = 1.

Take U = Z ∖ {0}. It spans three edges and its B loads sum to 29. Using both endpoints and any two members of B, the two intersections with U must sum to at least eight. If one intersection has size d ≤ 3, the other six each have size at least 8−d. This gives at least 48−5d ≥ 33 incidences, contradicting 29.

Every support on B therefore meets U at least four times. One containing 0 must avoid its five neighbors, leaving only 4, 7, 8 and 9 in U. It must contain all four. Thus b₀ ≤ b₉, a contradiction.

## Checks and remaining question

The first enumeration used the equivalent deletion test on the graph induced by Z and B. Write L(D) for the number of edges incident to D, counted once. For five deletions require L(D) ≤ m(y)−14. For six require L(D)+|D ∩ B| ≤ m(y)−6. The latter keeps both endpoints and gains the edge xy and the edges from x to surviving members of B. All search cutoffs were resolved by deeper enumeration.

A second computation verified explicit supports for every survivor by direct intersection counts. For exclusions it considered all 66 deficit multisets and searched the support families by splitting equal prefixes, without the first computation's interval pruning. Both methods agreed on all profiles. They share the earlier inputs and reductions. There is no end-to-end formal verification.

In a maximal triangle-free completion, a member of A and a member of B must be adjacent exactly when their supports are disjoint. A common core neighbor forbids the edge, and any nonedge must have a common neighbor, necessarily in Z. The next question is which pairs of assignments accommodate these forced edges. Neither order 26 nor [Erdős 128](https://www.erdosproblems.com/128) is settled here.
