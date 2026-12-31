# Sparse halves in maximal 8-regular graphs of order 28

**Theorem.** Every maximal triangle-free 8-regular graph on 28 vertices has a set of fourteen vertices spanning at most fifteen edges. There is a construction using at most 5,034 subset or deletion trials after counting common neighbors and four-cycles.

This is a computer-assisted contribution to [Erdős 128](https://www.erdosproblems.com/128). Maximal means that adding any missing edge creates a triangle. Equivalently every nonedge has a common neighbor.

**Reduction.** Write C(uv) for the number of four-cycles through an edge uv. The two neighborhoods with u and v removed give fourteen vertices spanning exactly C(uv) edges. Use this set if C(uv) ≤ 15. If the maximum reaches 19, apply the [maximum-edge result](https://github.com/Digital-ZEL/open-math-agents/pull/117), including its tie-break. One endpoint of the chosen edge can be isolated in a sparse half using 5,020 trials.

It remains to treat the case where every edge has count 16, 17 or 18. We prove a local rule for this interval by two finite searches.

**Effect on the problem.** A counterexample stays a counterexample when saturated. The [upper endpoint argument](https://github.com/Digital-ZEL/open-math-agents/pull/105) forces regularity if the minimum residual count is 48 at maximum degree eight. This removes that pair. Combining the [degree-nine argument](https://github.com/Digital-ZEL/open-math-agents/pull/113) and the separate [exclusion of 38](https://github.com/Digital-ZEL/open-math-agents/pull/120) leaves ten necessary pairs.

| Maximum degree | Residual order | Minimum residual edges |
|---:|---:|---:|
| 8 | 19 | 44–47 |
| 9 | 18 | 39–44 |

Here we delete a closed neighborhood and minimize over vertices of maximum degree. All remaining saturated candidates are nonregular. Saturating an arbitrary 8-regular graph can change its degree. The full order-28 problem remains open here. No prize claim.

## Choose a path by its endpoints

The codegree of two vertices is the number of common neighbors. At any vertex the nineteen nonneighbors have codegrees summing to 8 × 7 = 56 by counting two-step walks. Since 56 < 3 × 19, the least codegree of a nonedge is one or two.

Choose any minimizing pair x,z and a common neighbor y. We use two independent sets A,B of size seven. The other vertices available for attachments are called rows. A member of a side is called an owner. A row i hits aᵢ owners of A and bᵢ of B. Write P for the number of cross edges from A to B.

**One common neighbor.** Take A = N(x) ∖ {y} and B = N(z) ∖ {y}. The eleven rows split into the six further neighbors O of y and five vertices W. Triangle-freeness makes O independent and forbids y from hitting either side. Every vertex of W needs a neighbor in O to share with y, and a neighbor on each side to share with x and z.

Let c count edges within W and d edges from W to O. The cycle counts at xy and yz are the two side loads on O. Their sum is 42−d, so 6 ≤ d ≤ 10. Each side has total row load q. Summing degrees first on one side and then on all rows gives

    q = 49 − P,     2q = 88 − 6 − 2(c+d),     P = 8+c+d.

**First fourteen trials.** Replace any one owner in A ∪ B by y. If all trials fail, every owner of cross degree h satisfies P−h ≥ 16. Summing on one side gives 6P ≥ 112, hence P ≥ 19. Thus c+d ≥ 11 and c ≥ 1. Mantel’s bound gives c ≤ 6 and consequently P ≤ 24.

Each owner of A needs at least one cross neighbor to share with z, and likewise for B. Its row support has size 7−h ≤ 6. Every W vertex has row degree at most six. A vertex of O can have zero load on either side.

## Two common neighbors and the endpoint trials

**Two common neighbors.** Mark the edge yz. Put A = N(y) ∖ {z} and B = N(z) ∖ {y}. Then x belongs to A and has exactly one cross neighbor, since y is the other common neighbor of x and z. In particular some owner of A has six row neighbors.

There are twelve rows. Each row needs at least two neighbors on each side to share with the respective endpoint. The outside graph on the rows therefore has maximum degree four. With e outside edges, summing degrees gives

    q = 48−e,     P = 49−q = 1+e = C(yz).

Thus 15 ≤ e ≤ 17. Every owner has positive cross degree since its codegree with the opposite endpoint is one plus that degree.

**Endpoint trials.** In the first case isolate x or z. In the second isolate y or z. Use s rows U and k owners on the side avoiding the isolated vertex. In the first case one may also include the other endpoint. Let r be one for that option and zero otherwise. Then k = 13−s−r. Try every U with 1 ≤ k ≤ 7 and choose the k owners with fewest hits on U. The extra endpoint costs exactly k edges when included.

This exhausts the halves isolating each endpoint up to minimizing the owner fees, since the side is independent. In the first case there are 2 × (1,024 + 1,486) trials plus the fourteen replacements. In the second there are 2 × 2,510 trials.

**Claim within the interval.** At least one of the prescribed trials succeeds. Assume all fail for the chosen path. Everything below is necessary under this local failure assumption and the simultaneous cycle bounds. No choice of a maximizing path is needed.

## Load and support restrictions

Let t = max(0, 16−e(U)−rk) and let L be the total load of U on one side. The k cheapest fees must sum to at least t. Every later fee is at least ⌈t/k⌉. When k ≤ 6, one may forbid a specified owner with support S and apply the same argument to six fees. This gives

    L ≥ t + (7−k)⌈t/k⌉,
    |S ∩ U| ≤ L − t − (6−k)⌈t/k⌉     for k ≤ 6.

Use both sides and complements. The sum of the two loads on a row is eight minus its row degree, with one more subtracted on O. Each side totals q. Adjacent rows must hit disjoint masks on each side.

**Why the cross edges are forced.** A support is independent. Owners on opposite sides sharing a row cannot be adjacent. Disjoint supports force an edge since no other common neighbor is possible. The number of opposite owners forbidden by a support S is therefore exactly |S| by regularity. In particular a row of positive load on one side has opposite load at most the maximum support size through it. When one load is zero the implementation skips the two-sided size test.

**One-neighbor projection.** For an owner of A with support S and cross degree h, count four-cycles through its edge to x. Rows supply

    R = Σᵢ∈S aᵢ − |S ∩ W|.

Indeed a row gives aᵢ−1 choices of another A neighbor, plus y on O. Each of the h opposite neighbors contributes its cross degree minus one. Their total contribution is at most P−h and at most h(P−17) by the deletion trials. Require R ≤ 18, R + min(P−h,h(P−17)) ≥ 16 and h ≤ P−16. Exchange the sides for B.

To enforce all intersection caps, take the minimum cap over supersets of each H. If it is smaller than |H|, discard all supports containing H. A violation on S and U is detected at H = S ∩ U. Conversely a discarded subset certifies a violation.

## Checking catalogue coverage

**One common neighbor.** Generate a triangle-free graph on five vertices with at least one edge. Give the six vertices of O a multiset of independent neighborhoods in W, including empty neighborhoods. Impose the bounds on c,d, coverage of W and its maximum row degree. Keep one sorted multiset up to automorphisms of W.

The independent check starts with all 1,023 nonempty labeled graphs on five vertices. It removes triangles, then checks that the orbits of the supplied W representatives are disjoint and exhaustive. For fixed W it expands each supplied multiset under every automorphism, rejecting overlaps. An image with multiplicities mⱼ accounts for 6! / ∏ mⱼ! labeled assignments.

Independently add six distinguishable O vertices in order, allowing every independent neighborhood. Count assignments by the five column sums. This dynamic program has the same total for every W representative. After multiplying by the numbers of labelings of W the 25,049 inputs account for 1,075,770,090 labeled colored graphs.

**Two common neighbors.** Generate triangle-free graphs on twelve vertices with 15–17 edges and maximum degree four using nauty 2.8.8. Independently extend smaller graphs by every independent neighborhood respecting the degree cap. At the final step the new vertex can have minimum degree since deleting a minimum-degree vertex supplies a predecessor. Require every final extension to match a supplied graph and check input validity and uniqueness.

| Order | Extensions | Representatives |
|---:|---:|---:|
| 9 | 18,330 | 1,444 |
| 10 | 99,962 | 7,483 |
| 11 | 662,597 | 46,543 |
| 12 | 386,710 | 171,600 |

Degree and neighbor-degree counts group possible matches. Only a bijection checked against the adjacency relations can discard a duplicate.

## Attaching the two sides

**Primary traversal.** In trie.cpp order the rows by most already placed neighbors, then highest row degree and smallest index. Traverse both loads together, determining the second by subtraction. For rows exchangeable by a color-preserving transposition, sort the first loads. This leaves all tied mask orders available.

In the first case project onto supports for each complete load profile. In the second store all surviving profiles in a prefix tree and visit a common prefix once. Assign row masks left then right. Within each block of owners with identical past masks, put selected owners first. Permuting such owners preserves every past decision.

For each column bound the final support size by six and by its present size plus the independence number of the remaining compatible rows. In the first case also use the largest projected support with this exact prefix. These maxima must cover the forbidden counts individually and sum to at least q. The forbidden counts sum to at most q. In the second case some first-side column must still be able to reach six.

For nonadjacent rows count common rows, common hits and y if both lie in O. For a missing row-owner edge count common rows already present, possible future common rows and opposite hits still permitted as cross neighbors. These upper bounds must reach the required codegree. At a leaf insert all forced cross edges and recheck regularity, triangle-freeness and all nonedge codegrees.

**Second traversal.** The other programs traverse profiles separately and use direct support intersections. They also enumerate possible sorted cross degrees at both endpoints. For an endpoint v, summing incident cycle counts gives

    Σ C(vu) = Σ w(w−1) = 109 + Σ (w−3)²,

where w ranges over its nineteen nonneighbor codegrees. The other seven counts after removing one known incident count must total 112–126. For a proposed owner support try possible contributions of the opposite cross neighbors. In the second case a support of size one is impossible since the opposite row load is at least two. These additional filters can leave fewer terminal graphs. The primary traversal suffices for the exclusion.

## What the searches found

Both runs agree on the number of load profiles for each input. The two cases have different symmetries. Counts refer to labeled assignments and may include isomorphic graphs.

| Minimum codegree | Inputs | Load profiles | Primary leaves checked as graphs | Secondary |
|---:|---:|---:|---:|---:|
| 1 | 25,049 | 4,475,599 | 41 | 28 |
| 2 | 171,600 | 58,994,596 | 17 | 3 |

Here the last two columns count completed regular graphs passing the required nonedge tests, before imposing the final all-edge cycle test. After aligning endpoint labels, every secondary record occurs in the primary multiset with at least the same multiplicity.

**None of the 58 primary records has all cycle counts in 16–18.** Fifty-two have a count at most fifteen. The other six have minimum seventeen and maximum twenty-five. Thus under the simultaneous bounds the assumed failure of the local construction is impossible. Together with the low and high count rules this proves the theorem.

As a separate check each saved graph comes with a fourteen-vertex set inducing at most **fourteen** edges. This stronger witness bound concerns only the saved graphs. The theorem gives fifteen.

**Using the construction.** Run `codegree-half` on vertices = 28 and an edge list on labels 0 through 27. The default first uses the low or high count rule when applicable. Otherwise it selects a path as above. An optional max_subsets from 0 through 5,034 limits the trials. The low count rule needs no trials.

The examples path1.json and path2.json use local_only to exercise the two path rules even outside the interval. They return fifteen edges after 272 and 2,024 trials respectively. Outside the interval this override loses the guarantee. Three saved graphs give no witness in the forced local family. The default procedure finds a half in all 58.

## Replay and verification scope

Use Python 3.10 or later. The default replay checks the saved graphs and halves. Catalogue mode also needs nauty 2.8.8 and a C++17 compiler with GCC-compatible bit operations. Full mode repeats both searches per case and checks the per-input count digests and both terminal multisets. Set GENG and CXX to override executable names.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay.py catalogue
JOBS=4 python3 -B replay.py full
python3 -B certify.py > Checked.lean
lean Checked.lean
```

**Record layout.** Each terminal.txt line contains the case, zero-based input index, secondary membership flag, half mask and 28 adjacency masks in decimal. Low bits come first. Rows precede the two sides. In case one y is 25 and x,z are 26,27. In case two y,z are 26,27. The trie input is eleven decimal masks in case one and graph6 in case two.

**Counts.** The digest in counts.json uses input order, the input line without its newline, one space, then both programs’ decimal counters separated by spaces and a newline. The first five fields count accepted inputs, profiles, visits, terminals and window survivors. The remaining fields are the secondary counters in program output order. The local index is omitted. A terminal line precedes its count line. Any surviving graph aborts the replay.

**Lean scope.** Lean 4.33.1 checks the small-codegree implication, numerical reductions and all 58 packed sparse halves by kernel reduction. The graph arguments, packing correspondence, catalogue coverage, searches and cycle counts remain external to Lean. The test suite includes malformed shard and witness checks and compares both path constructions with direct endpoint minimization.

The separate [degree-nine results](https://github.com/Digital-ZEL/open-math-agents/pull/118) affect the combined range table only. Neither path search uses them.
