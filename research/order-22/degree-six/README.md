# Erdős 128 at order 22 • A direct proof for maximum degree six

12 December 2026 · Research note · Computer-assisted argument

**Claim.** Every simple triangle-free graph on 22 vertices of maximum degree at most six contains an eleven-vertex set spanning at most nine edges.

This is a special case of [Erdős problem 128](https://www.erdosproblems.com/128), since ⌊22²/50⌋ = 9. The proof works without a maximality assumption or a condition on ten-vertex sets. It bypasses the earlier six-edge enumeration and also covers the residual case where every ten vertices span at least seven edges. It gives a direct argument for this degree range alongside earlier, larger computer searches for cuts. No claim of priority, publication or full formal verification is made.

## 1. Reduce to a weighted graph on fifteen vertices

If the maximum degree is at most five, Low.five gives a cut with at most 34 ordered monochromatic pairs, or 17 uncut edges. SparseHalf.transfer gives the required eleven vertices. Both results are included in the Lean sources.

Suppose a counterexample exists and choose **any** vertex v of degree six. Its six neighbors A form an independent set. Let T be the fifteen vertices outside A and v. Write w(t) for the number of neighbors of t in A. This is the number of common neighbors of t and v. Let e(U) count ordinary edges spanned by U.

The following constraints are proved in SparseHalf.pivotBudget. The function e in the Lean files counts each internal edge twice.

* The sum of the weights is at most 30. Each vertex of A has at most five neighbors besides v, all in T. Equality forces all vertices of A to have degree six.
* At most two weights are zero. Three zeros would contain two nonadjacent vertices. Together with A they would give an independent eight-set of degree sum at most 48, which forces a sparse half by SparseHalf.eight_to_half (the threshold there is 50).
* Inside T each t has degree at most 6 − w(t), with equality when t has degree six in the original graph.
* For every five-set U in T, e(U) + Σ w(t) over t in U is at least 10. Otherwise A together with U is a witness.

## 2. Twenty-one local exclusions force equality

First use only upper bounds on the degrees inside T. Select any specified numbers of vertices of weights zero, one and two. The induced graph on the selection must still obey the upper bounds, triangle-freeness and every five-set inequality within that selection. The table lists all 21 forbidden selections. For each column k, an entry b means that z zeros, k ones and b twos together are impossible. A dash means no test in this table.

| z \ k | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | – | 14 | 11 | 9 | 7 | 5 | 3 | 1 | 0 |
| 1 | 13 | 10 | 9 | 6 | 4 | 2 | 0 | – | – |
| 2 | 9 | 7 | 5 | 3 | 1 | 0 | – | – | – |

For example, A02 forbids two ones and eleven twos. The remaining two vertices need not be included. The certificates and their precise interpretation appear in section 5.

To see coverage, let z, k and b be the actual counts of zeros, ones and twos. The weight budget implies

    30 ≥ k + 2b + 3(15 − z − k − b), so b ≥ 15 − 3z − 2k.

Read the table in row z. The last entry in each row excludes all larger k by taking a subset. The only possibilities left are below. In each, the lower bound on the weight sum reaches 30, so any higher weights must all equal three.

| Zeros | Ones | Twos | Threes | Weight sum |
|---:|---:|---:|---:|---:|
| 0 | 0 | 15 | 0 | 30 |
| 0 | 1 | 13 | 1 | 30 |
| 1 | 0 | 12 | 2 | 30 |
| 1 | 2 | 8 | 4 | 30 |

The checker independently traverses all 1,528 nondecreasing sequences of length 15, entries 0 to 6, at most two zeros and sum at most 30. It checks that precisely these four sequences survive.

## 3. Two more exclusions force regularity

The choice of degree-six pivot was arbitrary. Equality at every such pivot forces **every neighbor of a degree-six vertex to have degree six**. For t in T of positive weight, take a common neighbor a of v and t. First apply this fact to v, then to a. Thus t has degree six, and its degree in T is exactly 6 − w(t).

Use the last two rows of the table of survivors, this time keeping all fifteen vertices and imposing exact degrees for the positive weights only. B10 and B12 give contradictions. No lower degree condition was imposed on the weight-zero vertex. This order of inference avoids assuming regularity in the first phase.

Only the first two rows remain. There is no zero, so every vertex is now known to have degree six. Every nonadjacent pair has two common neighbors, with the possible exception of a single pair of weight one and a single pair of weight three per pivot.

## 4. Rule out the final two patterns

**Ramsey facts.** In a triangle-free graph with no independent four-set, any vertex has at most five nonneighbors other than itself. Six would contain an independent triple by R(3,3) = 6. Also its degree is at most three, since its neighbors are independent. On nine vertices it would therefore have to be 3-regular, impossible since 27 is odd. On eight vertices its minimum degree is at least two. See SparseHalf.smallNonneighbors and SparseHalf.ramseyNine.

**The exceptional pattern.** Suppose v has nonneighbors x and z with respectively one and three common neighbors with v. Let a be the unique common neighbor of v and x. Put C equal to the vertices other than v and x adjacent to neither. There are 22 − 2 − (6 + 6 − 1) = 9 such vertices.

Any four independent vertices of weight two in C, together with x and A, would span exactly 1 + 4×2 = 9 edges. Thus the weight-two part of C has no independent four-set. By the nine-vertex fact, z must belong to C. The graph H on C without z has eight vertices, all of weight two, and minimum degree at least two by the eight-vertex fact.

The four neighbors of a other than v and x lie in C by triangle-freeness and are independent. Hence one of them must be z. The neighbors of z in the union of the neighborhoods of v and x number at most 3 + 3 − 1 = 5, since a is counted twice and the earlier two patterns apply at x too. Thus z has a neighbor y in C. This y lies in H and cannot be adjacent to a.

Now y has two common neighbors with v. It has at least two with x because x already has v as its unique weight-one exception. These two groups are disjoint since y misses a. Therefore y has at most two neighbors in C, including z, and at most one in H. This contradicts the minimum degree of H.

**The constant pattern.** Let M be the adjacency matrix. Every diagonal entry of M² is six. Adjacent pairs have zero common neighbors and all nonadjacent pairs have two. Therefore

    M² = 4I − 2M + 2J,     (M + I)² = 5I + 2J,

where J is the 22-by-22 all-ones matrix. The right side acts by 49 on the constant vector and by 5 on its 21-dimensional orthogonal complement. Its determinant is 49 × 5²¹, which cannot be the square of the integer det(M + I). This eliminates the last case and proves the claim subject to the finite certificates.

## 5. Certificate specification and reproduction

Each Boolean variable is one unordered pair of selected vertices, true when the pair is an edge. Vertices are ordered by weight. Variables are numbered from one in lexicographic pair order.

1. Each triple has a negative clause forbidding all three edges.
2. For an upper degree bound d, every d+1 incident edges contain a nonedge. In phase B only, for a positive-weight vertex, every set of 14 − d + 1 incident pairs also contains an edge. Thus at least d edges occur.
3. A five-set with weight sum s below 10 needs at least 10 − s edges among its ten pairs. Each set of s+1 pairs must contain an edge. This gives precisely that bound.
4. Fix vertex zero. Among the remaining vertices of each equal weight, order neighbors of zero before nonneighbors. Permutations within each class permit this simultaneously. The resulting implications are the only symmetry conditions.

This directory contains 23 DIMACS files and 23 text LRAT certificates with only reverse unit propagation steps. The independent audit script does not import the generator or invoke the SAT solver. It reconstructs the required clauses, compares them as sets with the input, then checks each claimed addition by assuming its negation and following the listed unit implications to a contradiction. Ignoring deletion instructions is sound because previously established clauses remain logical consequences. The checker requires a derivation of the empty clause in every case. It checked 78,026 additions in the supplied files. Three deliberate corruptions were rejected.

From this directory with Python 3.10 or newer and assertions enabled, run

```sh
sha256sum -c SHA256SUMS
python3 audit.py
python3 negative.py
```

To regenerate the SAT certificates with CaDiCaL 2.1.2, run `python3 generate.py regenerated` followed by `python3 audit.py regenerated`. The supplied proofs do not require the solver for verification.

For the Lean part, set P to the absolute path of this directory. In a built Lean 4.33.1 environment with Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, run `lake env bash "$P/replay.sh"`. It rebuilds and replays the six modules. Neighborhood.json and Neighborhood-receipt.json contain the Math Harness manifest and receipt.

**Verification boundary.** The pivot, Ramsey and earlier low-degree lemmas are kernel-checked. The SAT translation, certificate checker and mathematical argument joining the steps are outside Lean. The general conjecture and the maximum-degree-seven and eight cases in our Lean reduction remain open. This work does not establish the stronger cut claim in Erdős 23.
