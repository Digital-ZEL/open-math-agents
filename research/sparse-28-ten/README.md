# Sparse halves at order 28

**Finite result.** Every triangle-free graph on 28 vertices with maximum degree at least ten has fourteen vertices spanning at most fifteen edges. This is a computer-assisted result. Every counterexample also has independence number at most ten, by a separate written argument.

After adding edges until the graph is maximal triangle-free, choose a vertex of maximum degree leaving the fewest edges outside its closed neighborhood. The [previous reduction](https://github.com/Digital-ZEL/open-math-agents/pull/99) and the degree-ten calculation here reduce the number of possible pairs of degree and residual edge count from 30 to **17**.

| Degree | Residual vertices | Any full vertex | Minimizing vertex |
|---:|---:|---:|---:|
| 8 | 19 | 42–53 | 42–48 |
| 9 | 18 | 36–51 | 36–45 |
| 10 | 17 | Excluded | Excluded |

The remaining intervals are necessary conditions. The result through order 27 stands. Order 28 and the general [Erdős 128 problem](https://www.erdosproblems.com/128) remain open here. This work makes no priority or prize claim.

**Two ways to check the result.** The short audit reconstructs 2,148 terminal assignments and counts a supplied fourteen-set in each one. The full replay also regenerates the two core catalogues, compares the complete load lists and repeats two attachment searches. Both traversals share the production load routine, symmetry conventions and final graph tests.

Lean 4.33.1 checks the packed witnesses, an abstract counting argument and numerical implications. The graph reasoning, enumeration, generation of the packed data and earlier results remain external to Lean. In particular the earlier exclusion of maximum degree at most seven uses McKay’s catalogue.

## Growing an independent set

Let G be triangle-free on n vertices and k = ⌊n/2⌋. Suppose we know an independent set I of size a < k. Write r = k−a and p = ⌊a/2⌋. We give a direct construction with the following integer bound.

    If p ≥ max(r, 2r−3), some k vertices span at most rp edges.

An independent set of size at least k immediately suffices. If the maximum degree exceeds a, replace I by a larger neighborhood. The hypothesis persists and the bound cannot increase. In one increment the new product is at most (r−1)(p+1) ≤ rp. Thus we may assume that every degree is at most a.

**Two disjoint sets.** Give each vertex outside I weight w equal to its number of neighbors in I. Those of weight greater than p form an independent set, since two of them have a common neighbor in I. If there are at least a such vertices, let J consist of a of them.

Grow I and J one vertex at a time, assigning any unassigned vertex to the side where it has fewer neighbors. Every addition costs at most p because its two counts sum to at most a. One side reaches k, having added r vertices. This branch requires no information about the edges among unassigned vertices.

**The other branch.** There are at least n−2a+1 ≥ 2r+1 vertices of weight at most p. Call them low, with deficit δ = p−w. We seek r low vertices inducing at most their total deficit in edges. Then adjoining them to I costs at most rp.

Reserve up to r low vertices of deficit at least r−1, taking all of them if there are fewer than r. Each can pay for every edge it has within the final r, and if r are already reserved we are done.

## Counting the remaining incidences

We still need s ≥ 1 vertices. Among the remaining low vertices, numbering ℓ ≥ 2s+1, every weight satisfies

    w ≥ p−r+2 ≥ r−1 ≥ s−1.

Indeed all remaining deficits are at most r−2. Let D be their sum. For each i in I, let Cᵢ consist of its remaining low neighbors. These vertices are independent. If any column Cᵢ has at least s entries, take s of them and finish with the reserved vertices.

Otherwise let tᵢ = s−|Cᵢ|. Since a ≤ 2p+1 and p ≥ s, we have as ≤ pℓ. Counting incidences and then counting deficits with multiplicity gives

    Σ tᵢ = as − Σ w = as − pℓ + D ≤ D,
    Σᵢ Σ_{u in Cᵢ} δᵤ = Σ wᵤ δᵤ ≥ (s−1)D.

Some column therefore has total deficit at least (s−1)tᵢ. Take the whole column and any tᵢ more remaining low vertices outside it. Every edge within these s vertices meets an added vertex. There are at most (s−1)tᵢ such edges. The reserved vertices cover all other internal edges of the r-set. This proves the construction.

**Scope and comparison.** [Razborov](https://arxiv.org/pdf/2104.09406) already proved the large-independence result, including the two-fifths threshold. His Theorem 3.6 gives α(1/2−α)n²/2 for relative independence number 3/8 ≤ α ≤ 1/2. See Section 4.5. Here we use the integer product with a supplied independent set and give an explicit selection rule. For n = 10t+8 and a = 4t+3 we obtain (t+1)(2t+1) ≤ n²/50. In particular a = 11 suffices at n = 28. Every neighborhood is independent, so maximum degree at least eleven is covered as well.

## The two degree-ten cases

Suppose every fourteen vertices span at least sixteen edges. Add edges preserving triangle-freeness until no more can be added. All missing edges now have a common neighbor. If we started at maximum degree at least ten we still have maximum degree at least ten. By the construction it is exactly ten. Call a vertex of degree ten full.

Write E for the edge count and Mᵥ for the number of edges in the residual outside the closed neighborhood of v. Thus Mᵥ is E minus the sum of degrees on the independent neighborhood of v. Write Wᵥ for the number of edges from that neighborhood into the residual.

We use the following [incidence and pivot bounds](https://github.com/Digital-ZEL/open-math-agents/pull/99) for full vertices. Wᵥ ≥ 71, strengthened to 72 if the full vertices are independent. In the latter case at most ten are full and a minimizing full vertex has Mᵥ ≤ 44. The incidence argument is recalled on the next page.

**Adjacent full vertices.** Choose a full edge xy with Mₓ ≤ Mᵧ by orienting any such edge. Their open neighborhoods are independent and disjoint. The two residuals count each edge outside the two neighborhoods twice and each edge leaving that region once. Hence Mₓ+Mᵧ is the degree sum there, at most 80.

**Independent full vertices.** Choose x minimizing M among full vertices. Its ten neighbors have degree sum at least 82, so some have degree nine. Among those choose y maximizing the number of edges outside both open neighborhoods.

| Degrees of x, y | Outside vertices | m = Mₓ | Lower bound on Mᵧ |
|---|---:|---:|---:|
| 10, 10 | 8 | 32–40 | m |
| 10, 9 | 9 | 32–44 | 36 |

The lower bounds come from the residual floors below. The first case does not assume a globally minimizing x.

## Why a degree-nine neighbor exists

For a full vertex let I be its neighborhood. Every one of the seventeen residual vertices has positive weight into I by maximality. Four of them, with I, cost at least sixteen edges. Let L be those of weight at most four, ℓ its size and D the sum of deficits from four.

If ℓ < 4 then W ≥ 85−4ℓ ≥ 73. Otherwise the four lightest weights sum to at least twelve by Mantel’s bound. At most four weights are below four, since five such vertices would need four edges on every four, forcing at least seven edges on five. Hence D ≤ 4.

Every owner in I sees at most four members of L. Five would be independent and would cost at most fifteen with the other nine owners. Thus 4ℓ−D ≤ 40. At ℓ = 11 equality forces every owner to see four such vertices, all of weight four by independence. Positive weights contradict D = 4. Therefore ℓ ≤ 10 and W ≥ 85−ℓ−D ≥ 71.

Suppose W = 71. Then ℓ = 10, D = 4 and the remaining seven weights are five. The owners have total shortfall four from four L-neighbors each. Every owner meeting a vertex of weight below four contributes at least one shortfall. Any four members of L including every vertex of weight below four must induce a four-cycle. If three or four have weight below four, two such adjacent vertices have combined weight at least five. Their disjoint owners exceed the shortfall.

Thus two have weight below four. They cannot be adjacent, since every pair among the other eight would then be adjacent. Both see all eight and have weight two by the degree cap. The eight need at least eight distinct owners, so the light pair share two owners. Each shared owner sees at most one of the seven heavier vertices, since 2+2+5+5 < 16. If all full vertices are independent the other eight owners each have room for only four heavier neighbors. This supplies at most 34 of 35 incidences, impossible.

## Counting edges around the marked pair

Let A = N(y) ∖ {x}, B = N(x) ∖ {y}, and Z be the outside graph. Put e = |E(Z)|. The sizes of A and B are respectively 9 and 9 in the first case, 8 and 9 in the second. For each row i in Z, let aᵢ and bᵢ count its neighbors in A and B. Both are positive, by maximality applied to the two nonedges to the endpoints.

    q = Σ aᵢ = m−e,      w = Σ bᵢ = Mᵧ−e,
    aᵢ + bᵢ ≤ 10−deg_Z(i).

Let C count the cross edges between A and B. A cross pair is missing exactly when the two vertices have a common row neighbor. The pair of masks at one row thus rules out an entire rectangle of cross edges.

**Full pair.** From Wᵧ = 9+C+q ≥ 71, at most 19+q of the 81 pairs are missing. On each side the sum of deficits from degree ten is at most 19, by the neighborhood degree sum of at least 81 at the opposite endpoint.

**Mixed pair.** All nine members of B have degree at most nine. Five members of A with B require at least sixteen edges. The other three have cross degree at least four when the five cheapest are chosen. Therefore C ≥ 28 and at most 44 pairs are missing.

    64 ≤ C+w ≤ 72,      w ≤ 44.

The first lower bound uses Wₓ = 8+C+w ≥ 72. The total degree deficit below nine on B is at most eight. If f rows are full, at most min(8,9−f) members of A are full. Hence C+q ≤ 64+min(8,9−f) and q ≤ w+min(8,9−f). Finally 2E ≥ 2(m+82). Summing the positive shortfalls from nine costs at most 28·9+10−2E ≤ 98−2m. Apply this also to Z alone.

## Enumerating the loads

Adjoining the pivot to thirteen residual vertices shows they span at least sixteen edges. The [independent deletion bounds](https://github.com/Digital-ZEL/open-math-agents/pull/99) give the following floors. They apply at either endpoint, including a degree-nine endpoint.

| Residual size | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---:|---:|---:|---:|---:|---:|
| Edge floor | 16 | 19 | 22 | 27 | 32 | 36 |

Every thirteen vertices in the whole graph have at least nine edges. If they have c, count edges leaving them to get 15(16−c) ≤ 130−2c.

Generate all triangle-free graphs on eight and nine vertices up to isomorphism with nauty. Relabel greedily by most earlier neighbors, then highest degree, then least original label. For each subset U of s rows with c internal edges and a side of size h, lower-bound the total load there by s and by the floor at h+s minus c. At h+s = 12 include the nonadjacent endpoint and use the whole-graph floor nine.

Take U and the nonadjacent endpoint. Optionally add the other endpoint with indicator j. Complete the half with k = 13−s−j cheapest owners on the side when 1 ≤ k ≤ h. Each fee is the number of that owner's neighbors in U. Those k fees sum to at least t = max(0,16−c−j(k+1)). The kth fee is at least ⌈t/k⌉. This gives the further lower bound

    t + (h−k)⌈t/k⌉.

Reserve each side’s lower bound on every subset before using the remaining degree capacity on the other. Also enforce the first total q using complementary subsets. Adjacent rows use disjoint masks on each side. In the mixed case forbid adjacent full rows and impose the bounds above. A second load generator uses balanced fees to maximize the sum of the cheapest k at each proposed total. The complete sorted lists agree before attachment.

## Assigning the masks

Order load pairs lexicographically within each class of twin rows. Two rows are twins if swapping them preserves Z. Use eight bits per pair, four per load after subtracting one. A prefix of this sequence occupies a contiguous interval in the sorted list.

On each side, owners with identical histories are interchangeable. In each such block put the chosen bits first. For twins of equal loads also require that no later pair, minimized within the blocks available just before the earlier row, beats that earlier pair. Compare A before B. A lexicographically least permissible labeling survives since a transposition of twins and permutations within the earlier owner blocks preserve the prefix.

**Prefix fees.** Once s rows have been assigned, try those rows with the nonadjacent endpoint and the 13−s cheapest owners on each side. If the actual fees fail, all completions have the same witness. For example, the first five rows in prefix.json are independent. The eight cheapest fees on A are 0, 1, 1, 1, 1, 3, 4, 4. They sum to fifteen. This test removes 89 of 157 terminal assignments from a pilot traversal of the full-pair case.

**Cross edges.** For a side opposite h owners, take the 13−h smallest cross degrees. They must sum to at least 16−(13−h) by taking the opposite side and the endpoint seeing those chosen vertices. Taking one more vertex instead of that endpoint requires at least sixteen. These tests apply to current upper bounds on the cross degrees. For a bound on future row hits at an owner, compute the independence number of the remaining rows avoiding neighbors of its current hits. Add possible cross edges and one anchor edge. Sum positive shortfalls and enforce the side budgets.

**Missing edges.** Nonadjacent rows without a common core neighbor must intersect on some side. When a row’s core neighbors are fixed, any missing link to an owner requires a core witness or a still possible cross partner. If a new rectangle would destroy the last such partner for an earlier closed row, forbid that choice. The reverse traversal tries B first and recomputes missing cross pairs from the column supports.

## What the two traversals establish

Reconstruct the graph at every leaf and test degree caps. At every full vertex require the neighborhood degree sum and residual minimum appropriate to the case. In the mixed case also check independence of the full vertices and the maximizing choice of y. For each full vertex try its entire neighborhood with every four residual vertices. Discard an assignment as soon as such a half costs at most fifteen.

| Count | Full pair | Mixed pair |
|---|---:|---:|
| Core graphs | 410 | 1,897 |
| Core and residual count pairs | 3,690 | 24,661 |
| First load vectors | 27,819 | 11,225,655 |
| Paired profiles | 251,928 | 104,461,763 |
| Pass degree caps | 7,547 | 283,132 |
| Pass pivot checks | 4,299 | 71,851 |
| Terminal assignments | 68 | 2,080 |

Both traversals agree on the 104,713,691 paired profiles and the entire terminal multiset. Counts include isomorphic graphs and repeated assignments. For each terminal graph the program tries extending neighborhoods of size at least seven, then uses unrestricted search if necessary. It stops with an error if no sparse half exists.

**Audit.** Python rebuilds the terminal graphs with ordinary sets, checks maximality and the pivot conditions, and recounts the supplied halves.

| Induced edges | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Witnesses | 6 | 1 | 2 | 1 | 462 | 525 | 1,151 |

For Lean, bit 28i+j of the packed graph encodes edge i < j. A separate bit mask selects the vertices. The kernel checks 68 groups of packed certificates. Earlier discards, including the direct neighborhood searches, are computational steps outside Lean. This excludes both degree-ten branches under the stated dependencies.

## Replay and reuse

Use Python 3.10 or later, GCC with C++17 and unsigned 128-bit integers, nauty 2.8.8 and Lean 4.33.1. Run in the directory containing this file.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover -v
python3 -B check_witnesses.py
python3 -B replay.py --saved
lean Ten.lean
lean Independent.lean
python3 -B certify.py > Checked.lean
lean Checked.lean
JOBS=4 python3 -B replay.py --profiles
JOBS=4 python3 -B replay.py --full
```

Set GENG=geng if required. The saved audit checks the supplied counts and witnesses. The profiles run regenerates both graph6 streams and compares both complete load lists. The full run also repeats the two attachment searches. Independent.lean proves a list version of the owner argument given the incidence identities. Ten.lean checks arithmetic implications given graph inequalities.

In counts.txt the first four numbers are outside order, m, zero-based core index and e, with zero in the last field when the initial screen fails. Next come the initial pass indicator, first loads, pairs before and after the final mixed bound, degree passes, pivot passes, terminal count, recursive calls and leaves. The last four numbers give degree passes, pivot passes, calls and leaves for the reverse traversal.

A terminal.txt record gives T, outside order, m, core index, paired masks in row order and the witness in hexadecimal. Each side mask occupies three hex digits. Labels run through Z, A, B, x, y.

**Math Harness.** Use independent-half with independent.json to construct a witness from a supplied independent set. Use anchor-prefix with prefix.json to find a witness fixed by partial masks. Set all_subsets to true for up to fourteen assigned rows. The half-ranges workflow keeps the earlier order-28 intervals separately. A surviving interval does not imply a graph exists.
