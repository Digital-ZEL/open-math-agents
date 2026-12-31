# Selecting prescribed subdivision paths and combining their lengths

Digital-ZEL · 31 December 2026 · Proposed partial result related to [Erdős #64](https://www.erdosproblems.com/64)

A thread here is the path replacing one edge of a simple 3-vertex-connected graph in a subdivision H. Its ends are branch vertices and its length counts edges. Unsubdivided edges are allowed.

**Claim.** Let a ≥ 0 be fixed. Suppose H as above has sufficiently large order n, maximum degree Δ and external neighbourhood size at least x/k for all sets of x vertices through half its order, with k a positive integer at most logᵃ(en). Put R = ceil(log^(a+10)(en)) and D = ceil(1000 k log(en)), using natural logarithms.

Suppose a nonempty set L of thread lengths has gcd one, and for each w in L there are at least Δ R^175 pairwise vertex-disjoint threads of length w. The families for different lengths may overlap. Then H contains a simple cycle of every even length P in

    R^200 ≤ P ≤ n/(10^10 k³ D).

In particular this interval contains a power of two for sufficiently large n. The conclusion applies also to any graph containing such a subdivision, for instance when H is a central block after removing a hub. The hypotheses are on H itself. We require no upper cutoff such as 23 on individual lengths.

For example, lengths 24 and 25 occurring with the stated multiplicities give independent changes of 48 and 50. This bypasses the [modulus-48 obstruction of #127](https://github.com/Digital-ZEL/open-math-agents/pull/127) for this mixed case. It leaves open the case where only length 24 is abundant. The criterion is complementary to #127 and uses stronger connectivity of the underlying graph. It neither assumes nor asserts that the abstract obstruction is realized by a graph.

The argument uses the pruning, central block and reservoir lemmas of [#114, Sections 1–3](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and the assembly of [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md). These graph proofs require independent review. The new step is to minimize the closure **subject to retaining a chosen thread**. This allows us to specify the length change needed for each part of the construction.

## 1. Finding a surviving thread of a prescribed length

Every thread has length at most 2k+1 ≤ R. Otherwise take 2k+1 consecutive internal vertices, which have at most two external neighbours. There are many branch vertices by the multiplicity hypothesis.

After deleting at most two vertices in H all surviving branch vertices remain connected to each other. Indeed deleting two internal vertices disables at most two edges of the original graph, which is 3-edge-connected. Deleting one branch vertex leaves a 2-connected graph, so one further edge loss is harmless. The last case is deletion of two branch vertices. Thus a set of size at most R³ with at most two external neighbours in H cannot contain any branch vertex. Otherwise it would contain all surviving branch vertices after its external neighbours were deleted.

Fix w in L. Allow a forbidden set W of size at most R^165, which will contain earlier reservations. Use parameter h for external expansion x/h through half the order. Prune H after deleting W as in #114. The resulting induced graph has parameter 4k and the total deletion size is at most 3k|W| ≤ R^167. At most e = Δ R^167 surviving vertices have a neighbour among those deletions.

Take the central block B of the pruned graph. By the block argument of #114, B has parameter 8k and at most 4ke additional vertices were lost. Every outside component has just one attachment in B and must contain a surviving vertex adjacent to the deletions, since H is 2-connected. At most 2e vertices of B have lost any neighbour relative to H, counting both direct losses and attachments. Denote their set by F. The order of B is n−o(n) by n ≥ Δ R^175.

In B consider nonempty sets of size at most |B|/4 with at most two external neighbours. Each has exactly two by 2-connectivity and size at most 16k by expansion. Two intersecting such sets have union of the same type by submodularity of the boundary size and 2-connectivity, since the union is still small. Thus maximal sets are disjoint. For each maximal set meeting F, mark it **and both external neighbours**. Mark F as well. Fewer than Δ R^171 vertices in total have been marked or lost, using the above bounds. Pick a thread of length w missing all these vertices by disjointness of the prescribed family.

Here is the precise consequence for this thread. Let U be any nonempty small set as above whose closed neighbourhood in B meets the thread. If U meets F, then the closed neighbourhood of its maximal superset is marked, impossible. Thus U has its original boundary in H, by the definition of F. In particular U contains no original branch vertex. Including the two external neighbours in the marking is important when the selected thread is a single edge.

## 2. Keeping both ends live

Write x,y for the chosen ends. Some cycle of length at most R contains the thread. In fact delete one of its edges in B. Connectivity remains, and external neighbourhood sizes drop by at most one, giving parameter 16k using connectivity for small sets. The distance bound in #114 gives a replacement path of length at most D, and D+1 ≤ R eventually. A cycle through the edge uses the entire thread by the degrees of its internal vertices.

For a small cycle C define its closure as the complement in B of the giant of B−V(C), including the deleted cycle vertices. The giant is the unique component larger than half of B. The initial closure has size ≤ (1+8k)R ≤ R³. Among cycles contained in that closure and containing the thread choose C with minimum closure size. The old giant always survives, so all closures considered lie inside the initial one. Denote the new closure by A and the giant by J. Call a position on C live if it has a neighbour in J.

As in #114 take the central block of J as targets. This set is larger than R^10 and any surviving target belongs to the giant after a single deletion in J. Indeed after removing V(C) and one more vertex in B only O(k(|C|+1)) survivors can be outside the giant, and removing the entire target block in addition to the cycle would contradict the giant bound if that block were small.

There are three disjoint paths from C to these targets. Otherwise Menger gives a separating pair S, allowing endpoint deletion. The giant of B−S contains a target by its size. Hence all surviving positions of C lie in the union U of the nongiant components of B−S. This is a nonempty set of size at most 16k. Every such component is adjacent to both vertices of S by 2-connectivity. Thus the closed neighbourhood of U meets the thread even if S consists of x,y. Section 1 implies U has no original branch vertex. This is impossible because C contains at least three branch vertices, as it projects to a cycle of the simple original graph.

Trim these paths at their last contacts with C. Their remaining vertices lie in J, so at least three positions are live. The internal vertices of the thread cannot be live. Let a,b be the consecutive live positions bounding the arc containing the thread, allowing x or y themselves to be the bounding positions. Write I for the open arc between a,b on this side.

Suppose one of x,y is not live. Then I contains that branch vertex. No chord or path through a nongiant component of B−V(C) can join I to the open complementary arc. Otherwise use that detour and the arc between its ends containing the thread. The detour cannot start strictly inside the thread because such vertices have degree two. The resulting cycle therefore keeps the thread and omits one of a,b. That live vertex rejoins the old giant, strictly reducing the closure.

Consequently I together with every nongiant component touching I has boundary contained in {a,b}. There are no edges to J since I has no live positions. This set lies in A, meets the chosen thread and contains an original branch vertex, contradicting Section 1. Hence **both x and y are live**. This argument also covers the case of a single-edge thread.

## 3. Choosing independent changes

The two ends have a common partner j as in #114. From either live end go through J toward a target, using the tail of the first one of the three designated paths met. At least two designated starts are available as partners for each end. If the end is itself designated use its own path and the other two starts. The two partner sets intersect. The common start cannot be internal to the thread.

Index C of length l with x at 0, y at w and the partner at j, so w < j < l. In two copies with the same l,j and w, the roles use (x,j) and (y,j). Exchange the arc lengths

    (l−j, j−w)    for    (j, l−j+w).

The sum increases by exactly 2w. The entrance and exit of each individual path stay fixed. Each role has two roots just outside A linked disjointly to the targets. In J after one deletion a surviving root reaches the giant. The parameter of J is at most R^6 by subtracting |A| from the expansion in B above size 16k|A| and using connectivity below it. These are the inputs to #114 Section 3.

For each w in L take R^20 successive candidates, putting all previously reserved vertices into W. Each costs at most R^121 including both possible roles, as in #116. Since |L| ≤ R, total reservations are at most R^142. For a fixed w there are at most R^6 pairs l,j since |A| ≤ R³. Thus at least R^14 candidates agree. Within each of three arms allocate Q = R³ pairs per w choosing distinct copies for both roles. All allocations fit. A candidate is used in only one role.

## 4. Building and filling the interval

Use the construction in #116 Sections 1–4 with the above supply of pairs. We give the size checks for the changes. Each arm contains at most R⁴ pairs. The protections have size at most R^51 each and their total is below R^60. Each port reaches R^100 vertices inside its reservation despite R^30 deletions outside its protection. At most O(R⁴) short joins of length below R^23 cost fewer than R^28 vertices in total, including travel inside selected regions of order at most R³. The same common tree of order R^70 and three free ports therefore work.

Continue the three mass distributions to order n/8 as in #116. Use 100D alternatives to select the end tree of size 1024k²P and each tip set of size 128kP, with at most 1/20 normalized cost per selection. The bound R^150+(100D+4)1024k²P ≤ n/(100k) is unchanged. Extend arms in reverse order, avoiding all actual paths and entire regions, with the same moving sets as #116. Change only the crossing threshold to

    M = P/2−10R².

The short beginning is below M. The crossing and finish estimates give base lengths in [M,M+7D], hence also in [M,M+7R²]. The common end trees have diameter at most 2D. Closing the three arm pairs as in #116 yields an even cycle by parity. Its base length is between P−20R² and P−2R². Thus its half-deficit i satisfies R² ≤ i ≤ 10R².

Let a be the least length in L. In the directed residue graph modulo a use steps from L. All residues are reachable from zero since the gcd is one (the finite additive submonoid is a subgroup). A shortest route to the residue of i uses at most a−1 steps. Its sum is at most (a−1)R < R². Complete it to i by adding copies of a. This expresses i as a nonnegative sum from L with at most i ≤ Q terms. Use the indicated pairs on just one arm of the even cycle, increasing its length by 2i. All alternatives lie in the reserved disjoint regions, giving a simple cycle of length P.

For example with L = {24,25}, put y = i mod 24 and x = floor(i/24)−y. For i ≥ 576 these are nonnegative and 48x+50y = 2i. The method also handles sets like {6,10,15} where no two members are coprime.

## Checks and scope

ThreadGains.certificate in Lean 4.33.1 verifies the pair change, deficit bounds and the 24/25 formula. The general residue and graph arguments are outside Lean. The Python helper enumerates six-vertex 3-connected kernels with a fixed edge and a designated outside vertex for the closure test. It represents a large clique replacing that outside vertex by a single root and considers cycles avoiding it. It also compares residue reachability to integer dynamic programming for subsets of {1,...,12} with gcd one. These tests do not establish the graph theorem.

The result does not eliminate the arithmetic obstruction in the uniform case, or handle arbitrary weak expansion or arbitrary separations. In particular if every thread has length 24 then every cycle in H has length divisible by three. This control concerns the subdivision alone. Extra edges in an ambient minimum-degree-three graph could create additional cycles.

    lean ThreadGains.lean
    python3 checks.py
