# Sparse halves through 25 vertices

**Finite theorem.** Every triangle-free graph on 24 or 25 vertices has twelve vertices spanning at most **eleven edges**. Together with the [verification through 23](https://github.com/Digital-ZEL/open-math-agents/pull/65), this gives the bound of ⌊n²/50⌋ edges on ⌊n/2⌋ vertices for every order through 25.

It suffices to handle order 24. At order 25 delete any vertex and take the same twelve-set. This gives eleven edges even though the permitted budget rises to twelve.

Suppose every twelve-set in a triangle-free graph on 24 vertices spans at least twelve edges. Add edges while preserving triangle-freeness until the graph is maximal. This preserves the obstruction and ensures that every nonedge has a common neighbor. By the [order-24 reduction](https://github.com/Digital-ZEL/open-math-agents/pull/66) the maximum degree is seven or eight. A maximum cut lets us treat both remaining cases in one search on graphs of maximum degree three.

| Cut sizes | Larger sides generated | Passing individual profiles | Sent to column search |
|---|---:|---:|---:|
| 11 and 13 | 9,680 | 3 | 0 |
| 10 and 14 | 34,480 | 20,618 | 12,559 |
| 9 and 15 | 16,793 | 0 | 0 |
| **Total** | **60,953** | **20,621** | **12,559** |

The column search leaves 24 assignments. All give one graph up to relabeling. A separate Python audit finds a sparse half in each assignment.

**Scope.** This is a computer-assisted finite result for [Erdős 128](https://www.erdosproblems.com/128). It relies on the earlier reduction, McKay’s published enumeration, nauty and the checks below. The general conjecture remains open here. We make no claim of priority or prize eligibility. The computation has no end-to-end Lean verification.

## Bounding the loss of a cut

The loss of a cut is the number of edges internal to its two sides. Write β for the minimum loss. Adding a vertex of degree d increases the attainable loss by at most ⌊d/2⌋, since the vertex can join the color containing fewer of its neighbors.

[Brendan McKay’s extremal graph catalogue](https://users.cecs.anu.edu.au/~bdm/data/graphs.html) gives maximum β equal to 20 at order 23 and 17 at order 22. We use the files with suffix x, which include nonmaximal graphs. The audit checks properties of the listed graphs. Their exhaustiveness is an external input.

All six extremal graphs on 23 vertices have maximum degree ten. Deleting any vertex from our graph therefore leaves loss at most 19. If any vertex has degree at most seven, delete and restore it to obtain β ≤ 22. Otherwise the graph is 8-regular. Restoration gives β ≤ 23, and every cut has even loss because there are 96 edges and the crossing count is even by summing degrees on one side. Again β ≤ 22.

**Two consequences when β = 22.** First, minimum degree is at least six, by the same deletion argument. Second, every neighbor of a degree-six vertex must have degree eight. Suppose u has degree six and its neighbor v has degree at most seven. Delete both. Restoring u first and v second costs at most 2 + 3. The graph left on 22 vertices must therefore attain β = 17.

Of the 1,076 listed extremal graphs on 22 vertices, 1,071 already contain twelve vertices spanning at most eleven edges. In each remaining graph try every independent five-set avoiding vertices of degree eight. These are all possibilities for the neighbors of u before v is restored. In every one of the 1,332 extensions the audit finds eleven old vertices that together with u span at most eleven edges. This proves the second consequence.

## The larger side has maximum degree three

Choose a cut of minimum loss, breaking ties by smallest difference of side sizes. A balanced cut would give one side with at most eleven edges. Write S for the smaller side and F for the larger, with sizes s and t. Let e and m count their respective internal edges.

Every eleven-set spans at least seven edges. Otherwise all thirteen remaining vertices see at least six of the eleven and are independent. Every ten-set spans at least two edges. Otherwise any two outside vertices need at least eleven edges into the ten-set and between themselves. If one sees at most four inside, the other thirteen see at least six each. Otherwise those with exactly five neighbors inside form a clique and number at most two. In both cases at least twelve see six or more and form an independent set, impossible.

If all (j−1)-sets span at least B edges, summing over deletions gives at least ⌈jB/(j−2)⌉ on j vertices. From twelve edges on twelve vertices the floors at sizes 13 through 16 are 15, 18, 21 and 24. Thus t ≤ 15. The following ranges use e+m ≤ 22.

| t | s | Range for m | Upper bound on e |
|---:|---:|---:|---:|
| 13 | 11 | 15 | 7 |
| 14 | 10 | 18–20 | 22−m |
| 15 | 9 | 21–22 | 22−m |

For i in F write dᵢ for its internal degree, Wᵢ for its neighborhood in S, and wᵢ for the size of Wᵢ. Moving i to S would improve balance, so it must strictly increase loss. Hence dᵢ+1 ≤ wᵢ ≤ 8−dᵢ and dᵢ ≤ 3. Write B(12) = 12, B(11) = 7 and B(10) = 2. Adjoining i to S gives

    wᵢ ≥ lᵢ = max(dᵢ+1, B(s+1) − (22−m)).

## Projecting neighborhoods onto one row

For each vertex x of internal degree three in F put P = Wₓ. Its size p is four or five. Each vertex i in F has a charge hᵢ = |Wᵢ ∩ P|. These charges obey

    hₓ = p,    max(0,lᵢ−s+p) ≤ hᵢ ≤ min(p,8−dᵢ),
    lᵢ+lⱼ−s+p ≤ hᵢ+hⱼ ≤ p     for each edge ij of F.

Adjacent vertices have disjoint neighborhoods in S, both inside P and outside it. In particular every neighbor of x has charge zero. Since P is independent, every (12−p)-set U in F must satisfy

    e(U) + sum of charges on U ≥ 12.

The program profiles.cpp assigns integer charges within the bounds, checking each edge as soon as both ends are assigned. It tries p = 5 first, then p = 4 when allowed and needed. A single feasible vector suffices to pass for x. A graph fails if some cubic vertex has no choice. No graph on 15 vertices passes.

**Three graphs on 13 vertices pass.** Here all lower bounds are at least five. The program computes the minimum of each coordinate over all feasible vectors for each cubic vertex. For adjacent cubic vertices x and y, the two projections are onto disjoint sets. Their minima at z must sum to at most eight minus the internal degree of z. In each of the three cases an isolated z needs at least five hits in each projection, impossible with capacity eight. The independent Python tests reproduce these six minima from projections.json.

**On 14 vertices**, no surviving graph allows p = 5 at any cubic vertex. There are at least eight cubic vertices since 36 ≤ 2m ≤ 28 + the number of cubic vertices. Two nonadjacent ones together with S span e+8 edges. Hence e ≥ 4, forcing e = 4, m = 18 and β = 22. Every wᵢ is at least four. If one were at most three, a cubic vertex missing it would give at most eleven edges with it and S. Such a vertex exists since dᵢ ≤ 3.

## Completing the 10 by 14 cut

There are nine triangle-free possibilities up to isomorphism for S with ten vertices and four edges. For each vertex u in S let r be its degree in S and Cᵤ its neighborhood in F. The program columns.cpp tries independent masks Cᵤ subject to the following necessary conditions.

- The column size is at least r by optimality of the cut. Total degrees lie between six and eight. No edge may join a degree-six vertex to one of degree at most seven. In particular a degree-six vertex cannot see a cubic vertex of F, whose total degree is seven.
- If r ≥ 2 the column contains at most two cubic vertices. Otherwise replace u in S by three such vertices. The cost is 4−r+3·3 ≤ 11.
- Adjacent vertices in S have disjoint columns. For two nonadjacent vertices u,v with at least one incident edge in S, their columns share at most three cubic vertices. Otherwise replace u,v by four common cubic neighbors. They are independent and the cost is at most 3+4·2 = 11.
- Every nonedge needs a common neighbor. Two nonadjacent vertices of S with no common neighbor there need intersecting columns. Once u and its S-neighbors have columns, the closed F-neighborhood of Cᵤ together with those neighboring columns must cover F. The program also checks nonedges within F at completion.

Count memberships in each row of F. Respect the upper degree bound and require that the remaining columns can still reach the lower bound. Cubic rows need exactly four memberships. An F-neighbor of a cubic vertex must have total degree at least seven. Equal open or equal closed neighborhoods in S permit exchanging those vertices, so their masks may be sorted in assignment order. Repeated masks remain allowed.

Of 12,559 larger sides, 8,069 admit a column for an isolated vertex of S, which always exists. The program starts 72,279 pairs of sides, assigns all columns 30 times and retains 24 records after the final checks. Every retained record has a sparse half, completing the proof.

## Verification and reuse

The first graph in terminal.txt has the twelve-set

    0, 1, 2, 3, 4, 5, 6, 7, 8, 19, 20, 21

with eleven edges. The labels 0–13 index F and 14–23 index S. The audit reconstructs each graph and verifies a witness in it. Naming the ten vertices of S by their distinct column masks identifies the same graph in all 24 records. This 7-regular graph has exactly 18 minimizing twelve-sets, each with nine edges. The nine-edge minimum concerns this example only.

**Replay.** Use Bash, Python 3.10 or later, GCC with C++17 and nauty 2.8.8. Set GENG=geng if necessary. The script downloads [McKay’s data](https://users.cecs.anu.edu.au/~bdm/data/minbip.tar) using curl or accepts a local copy via MINBIP_TAR. It reads the two files minbip22_17x.g6 and minbip23_20x.g6 without extracting the archive. Its required SHA-256 is

    0424c19d8a4b00eb449b4c148d27ff38e53a9f1348850451d925b9312f6f7215

Run from this directory.

```bash
sha256sum -c SHA256SUMS
bash run.sh
```

The script checks the generator counts, recursive search counts, all terminal records, three projection cases, the two external lists and seven tests. To replay the earlier evidence use the sibling research directories sparse-24 and sparse-halves. The previous reduction includes the degree-nine search. The present package handles the remaining degrees.

**Tools.** The function cut_profile checks one prescribed projection on a supplied larger side of at most 16 vertices. The caller supplies any additional uniform lower bound on crossing degrees. A surviving vector may have no graph realization. A budget cutoff returns no extrema. The function half_ranges separates the general arithmetic windows from the finite results used here. At order 24 the previous two windows remain visible for reproducibility. At order 26 the arithmetic ranges are only necessary conditions.
