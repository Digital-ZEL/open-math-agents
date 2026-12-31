# A four-cycle test for 8-regular graphs

**Result.** Let G be a maximal triangle-free 8-regular graph on 28 vertices. If any edge lies in at least nineteen four-cycles, choose an edge lying in as many four-cycles as possible. Among ties prefer an edge whose endpoints each have a neighborhood different from every other vertex’s, if such an edge exists. One of its endpoints can be isolated in a set of fourteen vertices spanning at most fifteen edges.

At the other extreme, an edge in at most fifteen four-cycles immediately gives such a set by taking the two neighborhoods and deleting the endpoints.

Thus a counterexample to [Erdős 128](https://www.erdosproblems.com/128) in this class must have **16, 17 or 18 four-cycles through every edge**. This is a condition on all 112 edges simultaneously. The upper bound uses a computer-assisted proof. The lower bound is elementary.

**Remaining cases.** Saturating a counterexample preserves its half-set lower bound. The [previous result](https://github.com/Digital-ZEL/open-math-agents/pull/113) left the following necessary pairs, minimizing the number of edges outside a closed neighborhood over vertices of maximum degree.

| Degree | Possible minimum | Nonregular | Regular |
|---:|---:|---:|---:|
| 8 | 44–48 | 44–47 | 48 |
| 9 | 38–44 | 38–44 | None |

All twelve pairs remain open here. The new test narrows the only remaining regular case. We assume maximality for the high-count test. Saturating an arbitrary 8-regular graph can change its degree. This is partial research with no prize claim.

## The two neighborhoods

For an edge xy let A consist of the neighbors of y other than x, and B the neighbors of x other than y. Both are independent seven-sets and they are disjoint. The cross edges between them correspond bijectively to four-cycles through xy. Write C(xy) for the number of these cycles. The set A ∪ B gives the low-count construction.

The twelve remaining vertices form the **outside graph** Z. Let e count its edges. We call its vertices rows and the members of each side owners. Write Aᵢ and Bᵢ for the owners adjacent to row i, and aᵢ, bᵢ for their respective counts. Both counts are positive because each nonedge from i to an endpoint needs a common neighbor. In particular the outside degrees are at most six.

The residual outside the closed neighborhood of x is A ∪ Z. It has 48 edges. Indeed exactly 64 of the 112 edges touch the eight independent neighbors of x. The corresponding statement holds for y. Thus

    aᵢ + bᵢ = 8 − deg_Z(i)
    Σ aᵢ = Σ bᵢ = 48 − e = q
    56 = 7 + q + C(xy),       C(xy) = 1 + e.

For the upper bound it suffices to examine e ≥ 18. We mark an arbitrary such edge. No maximizing assumption is imposed during the search.

**Testing the endpoints.** To isolate x choose s rows U and k = 13−s owners from A. Each owner has a fee equal to its number of neighbors in U. Use the k cheapest. Together with x this is a half. For y exchange the two sides. The choices have 6 ≤ s ≤ 12. Both endpoint minima can therefore be found with 2 Σ binom(12,s) = 5,020 choices.

## What a single column can cost

Suppose neither endpoint can be isolated below sixteen edges. For a set U of s rows write c for its edge count, t = max(0, 16−c), and L for its total load on a given side. At 6 ≤ s ≤ 12 the k cheapest fees must sum to at least t. Every remaining fee is at least ⌈t/k⌉. Thus

    L ≥ t + (7−k)⌈t/k⌉.

Also L ≥ s for all s. These bounds apply to each side, whose loads on U sum to the known quantity Σᵢ∈U (8−deg_Z(i)). We use the resulting intervals on U and its complement, using the known total q.

**Remove one owner.** Its support S is the set of rows adjacent to it. If 7 ≤ s ≤ 12, the k cheapest of the other six must still cost at least t. The remaining 6−k fees cost at least ⌈t/k⌉ each. Consequently

    |S ∩ U| ≤ L − t − (6−k)⌈t/k⌉.

This bound can exclude a profile even when all total-load inequalities pass. For the example in projection.json both sides need 29 hits. On the second side the support test removes 155 independent sets from the 212 satisfying the size and opposite-load conditions. None of the remaining 57 sets has more than four vertices. Seven columns can supply at most 28 hits.

**A second derivation.** For a fixed total, the sum of the k cheapest fees is maximized by balancing. Transferring one unit from a largest to a smallest fee when they differ by two or more cannot decrease that sum. For r fees totaling rh+b with 0 ≤ b < r the balanced sum is kh + max(0,k+b−r). Use r = 7 on totals and r = 6 after deleting an owner. The two implementations use these different forms.

## Independent supports and forbidden pairs

Each support S is independent in Z. For an owner in A with this support, precisely the opposite owners in the union F of Bᵢ over i in S must be nonneighbors. A common row forbids the edge by triangle-freeness. Disjoint supports force the edge by maximality because no other common neighbor is possible. Counting the edge to y, the hits and the cross edges gives

    8 = 1 + |S| + 7 − |F|,        |F| = |S|.

Thus |S| ≥ bᵢ for every i in S. Likewise an owner in B containing i needs at least aᵢ rows. Since every row has neighbors on both sides, both its loads are at most the largest independent-set size through it.

**Filtering supports.** The first program stores the cap for every U. For each H it computes the minimum cap over supersets of H by successively allowing each bit to be added. If the minimum is below |H|, forbid H and all supersets. This is equivalent to checking every intersection. A violation for S and U forbids H = S ∩ U. Conversely, if H ⊆ S is forbidden by U containing H then |S ∩ U| ≥ |H| violates the cap. The second program tests intersections directly, skipping caps at least the independence number of U.

For each side let M be the largest remaining size, and Mᵢ the largest through row i. A row with load aᵢ must occur in that many columns. Require

    q ≤ aᵢ Mᵢ + (7−aᵢ) M.

A row with no possible support fails immediately. At each assignment depth record the largest surviving size extending each exact column prefix. It must cover the number of forbidden pairs already in that column. The seven maxima must sum to at least q. Empty supports are allowed.

## Why the enumeration covers the cases

Generate the triangle-free graphs of order twelve with maximum degree six and 15 through 36 edges, using nauty 2.8.8. The list includes the lower counts for future work. Only the portion with at least eighteen edges enters the two attachment searches.

**Independent coverage check.** Start at order zero. Add a new vertex with every independent neighborhood preserving the degree bound. At order twelve require at least fifteen edges and take the added vertex to have minimum degree. Every required graph occurs since one can delete a minimum-degree vertex. Group by vertex degrees and neighbor-degree counts. Only an explicit adjacency-preserving bijection permits a duplicate to be discarded. At order twelve preload the supplied stream, checking validity and uniqueness, and require every extension to match.

| Order | Extensions | Representatives |
|---:|---:|---:|
| 9 | 23,989 | 1,888 |
| 10 | 161,707 | 12,073 |
| 11 | 1,477,400 | 103,626 |
| 12 | 2,760,551 | 1,152,070 |

**Labels.** Order rows by most already ordered neighbors, then highest degree, then smallest input label. Try all paired load profiles satisfying the bounds. Adjacent rows need disjoint masks on each side. When a transposition preserves Z, put the first-side loads in nondecreasing order within that class. The second-side loads then decrease. No order is imposed on the masks of tied rows.

Permute owners independently on each side. Within every block of owners with identical histories, place the selected bits first at the next row. This preserves every earlier assignment. Splitting each block into selected and unselected parts retains a representative of every orbit.

## Two traversals and the final check

**Rectangles.** The first traversal assigns left loads and tries left masks before right masks. It updates forbidden pairs by union with the new rectangle Aᵢ × Bᵢ. It uses the subset transform for fees and tests some required and forbidden bits before trying right masks.

**Domains.** The second assigns right loads and tries right masks before left masks. It rebuilds forbidden sets from the current column supports and tests both sides after choosing a mask pair. It uses balanced totals and direct support intersections.

Nonadjacent rows without a common row must meet on a side. For a missing row-to-owner edge, once every outside neighbor of the row is assigned, require a common row or a still possible cross edge to an opposite neighbor of that row. Future rectangles can only destroy cross edges. Finally insert all cross edges between disjoint supports and check the degrees.

The programs share mathematical conditions, row labels and symmetry conventions. They agree on the following counts per core, including search visits, and on the multiset of all labeled completions. Counts can include isomorphic graphs.

| Outside edges | Input | Total-load test | Profiles | After support test | Completions |
|---:|---:|---:|---:|---:|---:|
| 18 | 196,996 | 116,754 | 23,758,769 | 13,833,508 | 346 |
| 19 | 192,321 | 35,241 | 815,329 | 107,603 | 5 |
| 20 | 157,719 | 1,678 | 6,463 | 3,820 | 0 |
| 21 | 108,981 | 3 | 7 | 3 | 0 |
| 22–36 | 124,013 | 0 | 0 | 0 | 0 |

**Conclusion.** Each record either supplies an edge winning the comparison or gives a half isolating a marked endpoint. Thus a maximizing edge with at least nineteen four-cycles, chosen with the stated tie-break, cannot fail at both endpoints. Each record also includes a sparse half.

**Local consequence.** If every edge has at least fifteen four-cycles, any edge with at least nineteen works for endpoint isolation. Indeed every record without a direct endpoint certificate has an edge in at most fourteen four-cycles. The saved check verifies this minimum separately.

## What remains at degree eight

Fix a vertex x. Each of its nineteen nonneighbors other than itself has a codegree w with x, namely the number of shared neighbors. There are 56 length-two walks from x ending away from x. Counting ordered pairs of distinct common neighbors gives

    Σ w = 56
    Σ C(xy) over y adjacent to x = Σ w(w−1)
                                = 109 + Σ (w−3)².

In a counterexample the left side lies between 128 and 144. Thus the squared deviations from three sum to **19 through 35** at every vertex. Moreover the sum of the incident counts is even. The edges with count seventeen form a subgraph with all degrees even.

**The next search.** All outside graphs now have 15–17 edges. For a maximizing edge with e outside edges the deviation sum at each endpoint is at most 8(1+e)−109. On the seven vertices of A the codegrees with x are one plus their respective cross degrees. They sum to 8+e. Since an integer square is at least its base, these seven terms contribute at least e−13. The other twelve terms come from the loads bᵢ. Consequently

    Σ (bᵢ−3)² ≤ 7e−88,       Σ (aᵢ−3)² ≤ 7e−88.

These conditions may be applied before assigning masks. Passing all of them does not certify a graph.

**Why maximize.** In eight.json edge 26–27 lies in twenty four-cycles. Direct deletion of six vertices in each residual gives minimum sixteen on both sides. Yet edge 0–4 lies in twenty-two four-cycles. The maximum rule finds a half with twelve edges.

**A tie matters.** In tie.json the lexicographically first maximizing edge 0–1 reaches nineteen, but both isolated-endpoint minima are sixteen. Both endpoints have twins, meaning other vertices with the same neighborhood. The rule chooses 2–10 instead and finds a half with twelve edges. Across all records, 347 have a strict cycle improvement, 2 use the tie-break and 2 supply a direct endpoint witness.

## Replay and interpretation

Use Python 3.10 or later. For full reproduction add nauty 2.8.8, a C++17 compiler with GCC-compatible bit operations and Lean 4.33.1. Run from this directory.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B survey.py
python3 -B replay.py catalogue
JOBS=4 python3 -B replay.py full
python3 -B certify.py > Checked.lean
lean Checked.lean
```

The saved checks need neither nauty nor a compiler. The catalogue mode runs `nauty-geng -qtD6 12 15:36` and checks all extensions. Set GENG or CXX to change the executable names. The full run also repeats both searches and compares every count and terminal record before checking the table digests. It is CPU intensive.

In counts.json group 19 covers outside counts 19–36 and group 18 covers eighteen. Each digest uses input order, with the graph6 string, a space and the profile, projected, terminal and visit counts separated by spaces, then a newline. Failed initial screens use just the graph6 string, space and newline.

In terminal.txt each line contains the graph6 core, twelve paired hexadecimal masks in row order, a better edge (26 27 for a direct endpoint witness) and a hexadecimal half. Vertices run through Z, A, B, x, y. Low bits come first. The survey checks both endpoint minima by enumerating all 27,132 deletions of six vertices from each residual.

**Lean scope.** The kernel checks arithmetic implications and packed witnesses for every saved assignment. The graph arguments, encoding, catalogue, enumeration and endpoint survey remain external.

**Math Harness.** Use cycle-window with eight.json and support-projection with projection.json. A cutoff without a witness is inconclusive. The latter workflow can use a prefix of paired masks. It also bounds columns missing each row.
