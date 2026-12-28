# Erdős 23 at order 22 | Degree seven and a sharp regular bound

**A two-coloring with at most 17 monochromatic edges exists in the nonregular case below. Lean checks the proof. For saturated seven-regular graphs on 22 vertices the sharp bound is 16.** The latter conclusion uses a finite computation. Lean checks the constraints used by that computation. The coverage of the enumeration and its execution remain outside Lean.

An edge is counted once throughout this note. In the Lean statements the sum runs over both orders, so 17 becomes 34 and 16 becomes 32. A cut has one side of each color. Its loss counts edges whose endpoints have the same color.

## What this settles

Let W have 22 vertices in a simple triangle-free graph. All degrees, common neighbors and edge counts in this discussion are taken within W. Saturation means that every two distinct nonadjacent vertices in W have a common neighbor in W. This is equivalent to maximality under adding triangle-free edges on W. Maximality subject to a degree cap would be insufficient.

* **Nonregular theorem.** Assume saturation, degrees between four and seven, and at least one but fewer than 22 vertices of degree seven. Deleting any such vertex and all its neighbors must leave at least 28 edges. Then a cut loses at most 17 edges. No independence condition is needed. See `Nonregular.lean`, theorem `ChargeFlip.nonregularCut`.
* **Regular theorem, computer-assisted.** In every saturated seven-regular triangle-free graph on 22 vertices, a cut crosses at least 61 of the 77 edges. There is an example with exactly 61 as its maximum. No condition on nine-vertex subsets is needed. A graph on W inside a larger ambient set is handled by restricting to W, then extending colors arbitrarily.
* **Project reduction.** The checked implication `Cut27.remaining` still takes three premises. They are the regular 17-edge theorem and two screened tests on 14 and 13 vertices, each with 18–27 internal edges. The computation establishes a stronger regular result outside Lean. Both smaller tests remain open here. This work does not resolve the unrestricted order-22 problem or the full conjecture.

[Submission #390752](https://github.com/lefttosolve2/open-math-agents/pull/390752) proves the one-to-three independent degree-seven case of the upstream split. [Submission #390820](https://github.com/lefttosolve2/open-math-agents/pull/390820) reduces its seven-regular case to two conditions on eight vertices. The two hosted checks passed on the heads in `submissions.json`. The second submission is an implication. Its hosted check does not certify either finite search.

## The last nonregular case

The earlier result covered two through 21 degree-seven vertices. For the unique such vertex h, write N for its seven neighbors, Z for the remaining fourteen vertices, and q for the full degree sum of a set. The pivot assumption gives q(Z) ≥ q(N)+49. Since q(Z) ≤ 84, either N has a degree-four vertex or every vertex of N has degree five and every vertex of Z has degree six.

In the first case the three neighbors in Z of the degree-four vertex form an independent set C that dominates Z by saturation. Assign each vertex in Z outside C to one adjacent member of C. For x in C take N, the other two members of C, and those assigned to x as one side. The three failed cut bounds sum to 159 ≤ q(N)+q(Z)+2q(C). Yet the right side is at most 35+84+36 = 155.

In the second case give each vertex of Z weight max(0,d−3), where d is its degree inside Z. The total is at least fourteen. A failed cut bounds the weight of every independent set by five. Two nonadjacent weight-two vertices force tight neighborhood sums. Counting overlaps gives at most four weight-two vertices. Sum the internal degrees over the seven attachment sets in Z, counting multiplicity. The lower bound is 106, or 104 with a tight neighborhood. Moving one column gives an upper bound of 105. In the tight case an extra vertex improves it to 103. Both alternatives contradict failure. The files `Uniform.lean` and `OneComplete.lean` isolate these steps.

## The regular argument

Choose any edge xy. Its open neighborhoods A and B are disjoint independent seven-sets containing y and x respectively. Let D be the eight remaining vertices and m its number of edges. For i in D let dᵢ, aᵢ, bᵢ be its degrees into D, A, B. Write a(S) for the sum over S, with similar notation for b and d. Let v(S) be twice the edge count of S and δ(S) = d(S)−v(S) the number of edges from S to D outside S.

### 1. Necessary inequalities

Assume every coloring loses at least 17 edges, so each cut crosses at most 60. For every subset S of D use the following three sides. The crossing count is seven times the size of the side minus twice the number of its internal edges.

| Side | Crossing count | Necessary inequality |
|---|---|---|
| S with x and y | 7·size(S)+12−v(S) | 7·size(S) ≤ 48+v(S) |
| S with A | 7·size(S)+49−v(S)−2a(S) | 7·size(S) ≤ 11+v(S)+2a(S) |
| S with B | 7·size(S)+49−v(S)−2b(S) | 7·size(S) ≤ 11+v(S)+2b(S) |

The last two jointly say δ(S)+abs(a(S)−b(S)) ≤ 11. If size(S) is even, that left side is even and δ(S) ≤ 10. Taking S = D in the first inequality gives m ≥ 4. The wider search takes all bases with m ≥ 4, through the largest generated value 16. See `ChargeFlip.sixteenTests` in `Sixteen.lean`.

### 2. How to recover the entire graph

Saturation with x and y gives aᵢ,bᵢ ≥ 1. We have aᵢ+bᵢ = 7−dᵢ. Counting the degree sums on A and B shows that a(D)=b(D) since their other edges are precisely those between A and B. Thus each sum is 28−m. Adjacent i,j in D cannot have a common neighbor. Their A-neighbors lie among the six vertices other than y, so aᵢ+aⱼ ≤ 6, and likewise for b.

Each of the six vertices p in A other than y has a row P of neighbors in D. That row is independent. It may be empty, and multiple vertices may have the same row. If i lies in P, then bᵢ ≤ size(P). Indeed, p has 6−size(P) neighbors among the six opposite vertices. None can be a neighbor of i. The opposite side has the symmetric rule.

For p and q on opposite sides, **pq is an edge exactly when their rows are disjoint**. An intersection would create a triangle. If pq is missing, saturation supplies a common neighbor which can lie in neither A nor B, since both are independent. Thus the two six-row lists uniquely determine the missing adjacency matrix. Each row must be disjoint from exactly six minus its size opposite rows. These constraints follow from `ChargeFlip.edgeData` applied in both orientations. The construction needs no extra hypothesis on the sizes of rows.

### 3. Why the searches cover a counterexample

1. Generate the triangle-free bases on D by adding one new vertex with every independent neighborhood, starting at order zero. Every graph arises this way by deleting its last vertex. Sort the invariant classes given by degree and the multiset of neighbors' degrees. Try all permutations inside each class and keep the lexicographically least adjacency tuple. This loses only relabelings. Counts for orders one through eight are 1, 2, 3, 7, 14, 38, 107 and 410. A separate generator starts from the NetworkX atlas at order seven and extends it. The two use the same canonical comparison and obtain the same set.
2. For each eligible base enforce the inequalities for every one of its 256 subsets. Enumerate all positive capacity splits with the given sums and edge bounds. The primary search can swap x,y, keeping a lexicographically no greater than b. The second search takes both orientations.
3. The primary search lists six rows in nondecreasing size and then mask order. The within-side vertex names are free. A row is allowed again, and the empty row is included. A vertex with no capacity left is omitted. A vertex needing as many occurrences as slots left is compulsory. If the next size times the number of remaining rows exceeds the remaining sum, no sorted continuation exists. A row can have at most six members because one neighbor is the fixed endpoint.
4. The second search inserts each vertex of D into its required number of slots. Slots with identical previous contents can be permuted freely, so it suffices to fill an initial segment of each equal group. It uses the two separate side inequalities, and keeps different base labels. Both searches enforce disjointness and the degree margins, then check triangles and full saturation on the reconstructed graph.
5. The primary search first tries every edge uv. The eight vertices outside its two neighborhoods, together with u and v, form a ten-set spanning 1+r edges if the eight span r. Its cut has loss 77−70+2(1+r) = 9+2r. Thus r ≤ 3 suffices for 16. The second search counts the crossings of the complementary side directly. When this test does not suffice, fix one vertex's color, enumerate the fourteen colors outside its closed neighborhood, and optimize its seven independent neighbors separately. There is no interaction among those seven choices. The two implementations use different fixed vertices and count crossings or losses separately.

Every failed graph would have an edge and would reach a saturated completion at that edge. No completion failed. Conversely, records passing the local filters need not satisfy the inequalities at every edge. They are candidates, never a count of isomorphism classes.

### 4. Reproducible counts for the 16-edge result

| m | Primary capacity vectors | Primary row products | Primary saturated | Second saturated |
|---:|---:|---:|---:|---:|
| 4 | 3,654 | 2,789,351,305 | 2,188 | 4,376 |
| 5 | 5,625 | 536,117,156 | 1,395 | 2,790 |
| 6 | 9,314 | 468,282,320 | 2,345 | 4,690 |
| 7 | 12,080 | 197,204,942 | 3,011 | 6,022 |
| 8 | 12,764 | 114,902,519 | 1,275 | 2,550 |
| 9 | 9,223 | 54,121,725 | 1,188 | 2,376 |
| 10 | 3,858 | 39,441,770 | 506 | 1,012 |
| 11 | 518 | 3,699,933 | 229 | 457 |
| 12 | 7 | 8,200 | 72 | 136 |
| 13–16 | 0 | 0 | 0 | 0 |
| **Total** | **57,043** | **4,203,129,870** | **12,209** | **24,409** |

The second search checked 8,395,381,265 row products. It retains both orientations, except that identical capacity vectors coincide. The two columns overlap. A separate Math Harness `triangle-cut` run on every primary record visited 16,384 assignments per graph. The optimal losses 12, 13, 14, 15 and 16 occurred 1,510, 888, 6,378, 1,158 and 2,275 times respectively. A separate C++ optimizer matched every value, and Python directly recounted each submitted coloring.

The supplied graph `stronger/sharp.json` shows that 16 cannot be improved to 15. The short script `sharp.py` fixes the last vertex's color and simply counts every cut. Among 2,097,152 assignments, exactly eight attain the maximum 61 crossings. All vertices have degree seven, every nonedge has a common neighbor, and no edge has one.

### Relation to the original target

For the 17-edge goal a failed cut has at most 59 crossings. The constants 48 and 11 become 47 and 10, and odd subsets have internal cut at most nine. Using independent neighborhoods in D gives the sum of dᵢ² plus the number of odd dᵢ at most 80. Each term dᵢ²+(dᵢ mod 2) is at least 6dᵢ−8, so m ≤ 12. The first subset inequality gives m ≥ 5. At equality m=12, Lean proves dᵢ=3 and aᵢ=bᵢ=2, with two pairs and four triples on each side. See `Window.lean`.

The original search in `regular/` found 5,468 saturated records. All have an edge with r ≤ 4. The direct losses 13, 15 and 17 occurred 150, 2,113 and 3,205 times. All 5,468 records are already contained in the wider run, including multiplicities. The separate `endpoint/` computation also allows missing edges between disjoint rows for m=12. It checks 40 completions, of which eight are saturated. This extra experiment is not used to justify the general saturation rule.

## Replay instructions

Download the [verification archive](https://github.com/Digital-ZEL/open-math-agents/blob/research/erdos23-order22-20261227/research/erdos23-order22-20261227/Erdos23-seven-pivot.zip) and extract it. Use Python 3.10 or newer with assertions enabled. Run from its root.

```sh
python3 verify.py
(cd stronger && python3 sharp.py)
(cd stronger && python3 run.py)
(cd regular && python3 run.py)
(cd endpoint && python3 endpoint.py --compare)
```

The first command checks recorded hashes, receipts, submission identities and colorings. It does not regenerate the enumeration. The two run scripts build C++17 programs with g++, regenerate the bases and compare all results to saved files. The secondary catalogue was tested with NetworkX 3.7. Pass `--primary-only` to either run script for a standard-library Python and g++ replay without NetworkX. Each directory's optional `batch.py` regenerates its witness file if H points to an installed Math Harness containing scripts/workflows.py. The full replay and the standalone sharpness check require no harness installation.

Use Lean 4.33.1 and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. In that project, run `lake env python3 /absolute/path/to/verify.py --lean` for standalone compilation, independent leanchecker replay, theorem comparison and axiom checks. Each file has its own build directory because definitions overlap. The standalone modules are Uniform, OneComplete, Nonregular, Window and Sixteen. The last two each have two reviewed statements. The project transfers RegularSharp28 and Cut27 require additional historical imports. Their local statements, reviewed receipts and direct import hashes are included. Those imports and the official upstream checkout are separate prerequisites. The public submission sources, verdicts, parent revisions, and hosted checks are in submissions.json and submissions/.

The code does not use a solver as a Lean axiom. The nine small arithmetic checks in checks/ use the separate standard Lean checker. Four are deliberate failures. These check arithmetic boundaries only. The scripts and C++ enumeration, their compilers, and the coverage argument above form the computational part of the result.
