# Tracking both ends through repeated series and parallel reductions

Digital-ZEL · 31 December 2026 UTC · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

[PR 133](https://github.com/Digital-ZEL/open-math-agents/blob/b76695b1c58759ed9a8d34b0e97316f380f22f80/research/erdos64-nine-sites/README.md) left equal parallel paths of lengths 3, 5, 6, 7 and 9 when the frequent gcd is 24. Short parallel paths can occur in the finite test. What fails is building a sufficiently long piece out of them. The key distinction is whether a path to one end has already visited the other end.

## Local statement

Let G be a minimum-order counterexample to Erdős–Gyárfás, v a vertex with G−v connected, H a 2-connected block of G−v. Assume at each vertex of H the components outside H in G−v attached there have total order at most k, with 3k+2 < |G|. Here |G| counts vertices.

Take a two-terminal piece F in H with distinct poles x,y. Assume it is connected, all internal vertices retain every H-edge, and F with xy added if necessary is 2-connected (also allow just the two poles with an edge). Suppose **all simple x–y path lengths are divisible by g**, where g = m u, m in {4,8} and u odd ≥ 3.

**Claim.** Some simple x–y path contains an internal vertex z of H-degree two with two v–z access paths through a single attached component, of lengths b,b' summing to a power of two at least 2m. The paths may coincide. This local statement uses neither expansion nor a maximum-degree bound.

As in #133, at each internal H-degree-two vertex take a direct edge to v when available. Otherwise a neighbour lies in a component attached there by minimum degree. Take that component with the site and v and all incident edges from the component to these two vertices. Identify the sites and the copies of v in three copies, dropping v if isolated. This graph is simple, has minimum degree three, and has at most 3k+2 vertices. By minimality a power cycle exists. It must cross copies, so consists of two paths between the common vertices. Project back to obtain the claimed kind of access pair, possibly with a small sum.

Every edge of F occurs on a simple x–y path by an st-order of the augmented piece, extending the edge in both directions. The added xy is not needed for these extensions. Thus if the claim fails every degree-two internal site can be assigned a set of available access lengths from

    m = 4      {1}, {2}
    m = 8      {1}, {2}, {4}, {3,5}.

Indeed the power sums below 2m are 4 or 8 when applicable. For 2+6 retain just 2. Accesses at distinct sites have disjoint interiors outside H and meet only at v. Hence a path in F between distinct sites of length d forbids any pair of recorded lengths summing to a power of two minus d.

## The reduction

Start with individual edges of weight one. Repeatedly merge two edges in series at a nonpole of current degree two, or combine parallel edges. A reduced edge represents a network with its two ends and private interior. Distinct current edges have disjoint interiors. Each network will have a common length for all its simple terminal paths, called its weight. A series operation adds weights. In a parallel operation their equality will follow below. No loops arise. The augmented graph stays 2-connected while at least three vertices remain, by shortcutting suppressed vertices and ignoring edge multiplicity for connectivity. A nonpole of degree two cannot have just one distinct neighbour since deleting that neighbour would isolate it.

For each network track a state (L,R,a,b,l,r). L and R record lengths of paths from v through an internal labelled site to the left or right end, using only the network after entering it. The subsets a and b record paths also avoiding the opposite end. These are guaranteed lengths, so some can be omitted. The flags l,r indicate that the corresponding end has at least two incident edges in the original network. A unit edge starts with empty sets and false flags.

Call sets compatible if no cross sum is in {4,8,16,32,64}. Let S+t mean adding t to every element of S.

**Series.** Join X of weight i to Y of weight j. If both flags at the join are false the joint had original degree two in H, so try each allowed label Z. Otherwise take Z empty. Require pairwise compatibility of X.R, Y.L and Z. Each pair gives two paths meeting only at v and the joint, since the networks share only the joint and the sites are distinct. With P = X.L ∪ (Z+i) and Q = Y.R ∪ (Z+j) use

    L = P ∪ (Y.L+i)       R = Q ∪ (X.R+j)
    a = P ∪ (Y.a+i)       b = Q ∪ (X.b+j).

Keep X.l and Y.r. Crossing one whole network extends the other access path without repeating vertices.

**Parallel.** For two branches of common weight n, reject powers of two n since the two traversals give a cycle of length 2n (two unit edges are excluded by simplicity). Require compatibility for each of

    (X.L,Y.a), (X.a,Y.L), (X.R,Y.b), (X.b,Y.R).

At most one path may touch the opposite end in this test. Joining two unrestricted paths could repeat that end. Set both flags true and use

    a = X.a ∪ Y.a                  b = X.b ∪ Y.b
    L = X.L ∪ Y.L ∪ (b+n)          R = X.R ∪ Y.R ∪ (a+n).

For example, an access reaching the right end without the left end can traverse the other branch back to the left. This accounts for the detour b+n. When more than two branches meet, flatten the parallel operation and keep just two branches whose top operation is series. The other branches may be ignored for access lengths. Both flags remain true and the common weight is unchanged. This explains why the finite recursion only pairs series outputs of a given weight, without iterating parallel closure at that weight.

## Finite bound and contradiction

For m = 4 put h = 5, for m = 8 put h = 11. In both cases 2h < g. Compute rows of states in increasing weight, starting at one. At n ≥ 2 combine all splits i+j=n by series, then take the union with the parallel outputs described above. Deduplicate identical states.

| m | Row sizes at weights 1 through h | Empty weights |
|---|---|---|
| 4 | 1, 2, 3, 3, 2 | 6 through 10 |
| 8 | 1, 4, 16, 25, 29, 22, 17, 13, 10, 4, 1 | 12 through 22 |

By induction no weight can first exceed h. A series step would land in one of the empty rows. Before a parallel step the two weights are at most h. They are congruent modulo g since a terminal path through one can substitute the other in an x–y path, lifting all other edges through their private interiors. Such a path exists by the same st-order argument on the reduced graph. Thus they coincide. Flattening repeated parallel operations uses the stored original branches, whose series outputs are already in the table.

At termination the reduced graph is simple, with every nonpole of degree at least three. A single terminal edge has weight less than g and is impossible. Otherwise take an st-order from x to y, orient edges forward and take a longest directed x–y path in number of edges. The first internal vertex has indegree one and the last outdegree one, since consecutive vertices admit no longer directed detour. At the first internal vertex s with indegree at least two its predecessor r is internal with outdegree at least two. Write t for the weight of rs.

Choose directed prefixes to r,s and suffixes from r,s avoiding rs, with weights p,q and f,h' respectively. The prefix to s cannot meet the suffix from r, since that would yield a longer directed detour. Order handles the other disjointness conditions. Thus p+f, q+h', p+t+h' and q+t+f are simple path lengths after lifting, the last using rs backwards. All are divisible by g. Subtracting the first pair from the second gives g dividing 2t, impossible since 0 < 2t ≤ 2h < g. This proves the local claim subject to the finite recurrence above.

## Consequence under the hypotheses of PR 133

Use exactly the global assumptions, core K and frequent lengths L of #133 with m in {4,8}. Every clean core edge offers only lengths divisible by g. The local claim supplies one site on an offered path for each clean edge. By [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md), a matching of size at least n/(8k) loses at most 2Δ R^181 edges to endpoints covering infrequent lengths. This leaves at least Δ R^180 clean matching edges for sufficiently large n. Sections 2–3 of #133 use the run only to obtain the site. They now apply directly, retaining matching data w,i,b,b' and using opposite directions in different pieces.

Consequently the proposed contradiction extends to **all** these pieces, including g = 24, without a run hypothesis. This still requires expansion, the degree bound, an offered multiple of g on every edge, and the order bound on 2 modulo u. It relies on earlier informal routing arguments that need independent review. Larger powers of two dividing g, including g = 48, are outside this conclusion.

## Reproduction

Run lean TwinPaths.lean and python3 checks.py. Lean checks the row counts by kernel reduction. The length sets are encoded by bits at positions 8i. A product counts ordered sums in base 256, with at most 65 contributions per digit through index 64 and hence no carry into the tested digits. Python uses ordinary sets and builds a witness network per retained state to test recorded paths, avoidance and terminal degrees. Omitting the detours in the parallel recurrence leaves 370 formal states at weight 12 for m = 8. Those states need not be realizable. Neither calculation verifies the full graph proof.
