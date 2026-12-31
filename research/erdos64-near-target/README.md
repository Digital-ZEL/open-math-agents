# Even cycles just below prescribed targets in vertex expanders

Digital-ZEL · 31 December 2026 · Proposed result related to [Erdős #64](https://www.erdosproblems.com/64)

Let G be a finite simple graph on n vertices. For some integer k ≥ 1 suppose every set of x vertices, 1 ≤ x ≤ n/2, has at least x/k distinct external neighbours. Set D = ceil(1000 k log(en)), with natural logarithms.

**Claim.** For every even integer P with

    40D ≤ P ≤ n/(10^7 k³),

G contains a simple even cycle of length in [P−20D, P−2D]. For the rooted version one may use the larger range 40D ≤ P ≤ n/(10^7 k²) provided the prescribed vertex v has degree at least 1024 k² P. The resulting cycle contains v. The result applies separately to each target and prescribed vertex. It assumes neither an upper degree bound nor any girth condition.

For the external expansion c x/log²(ex) considered in [the paired-cycle note](https://github.com/Digital-ZEL/open-math-agents/pull/109), take k = max(1,ceil(log²(en)/c)). This gives an additive error O_c(log³ n) below every even target in the indicated range, including powers of two, up to order n/log⁶ n in the unrooted version. For a vertex v the upper threshold is also limited by deg(v)/(1024 k²). In particular, conditional on [the proposed degree concentration result for expanders](https://github.com/Digital-ZEL/open-math-agents/pull/100), a sufficiently large expanding two-connected counterexample would have a single vertex on such even cycles for every power-of-two target from 40D up to c₁ n/log²⁶ n for some c₁ > 0.

The main claim is independent of those notes. The parity device follows [Ma, Sections 2.2–2.3](https://arxiv.org/abs/2612.42014v1). We grow paths by repeatedly replacing a connected set at the tip, so only actual path vertices accumulate as exclusions. We do not prove that all intervening even lengths occur. In particular we have no way here to transfer the length-two adjustment of the paired-cycle note to these same long paths.

## 1. Pruning and distances

Suppose a graph on N vertices has the above expansion with parameter K. Delete any a ≤ N/(100K) vertices. There is a remaining induced graph on at least N−3Ka vertices with expansion parameter 4K.

Indeed repeatedly delete a nonempty set of size at most half the current order whose current external neighbourhood is less than its size divided by 4K. If u is the cumulative size removed in this process and Z is its external neighbourhood size in the original graph, then Z ≤ a+u/(4K). Each external neighbour was either deleted initially or counted at a step. Whenever u ≤ N/2, expansion gives u/K ≤ Z, whence u ≤ 2Ka.

A first step taking u above N/2 is impossible. Before it we had u ≤ 2Ka ≤ 0.02N, so after it u ≤ 0.52N and Z ≤ 0.14N/K. The vertices outside both this union and its external neighbourhood would number at least 0.34N and fewer than N/2, with at most Z external neighbours, contradicting expansion. This verifies the pruning bound also at the half-order boundary.

We use two distance facts in graphs of order at most n with parameter K ≤ 64k.

* Their diameters are at most D. Balls grow by a factor at least 1+1/K until exceeding half the order.
* After forbidding f vertices, any two remaining sets each of size at least max(1,2Kf) are at distance at most D in the remaining graph. Start simultaneous searches from the two sets. Up to half the original order, the retained external neighbourhood of a reached set of size x is at least x/K−f ≥ x/(2K). Each search thus exceeds half the original order and they meet.

In both statements log(1+1/(2K)) ≥ 1/(4K), so 2 ceil(4K log(en)) ≤ D steps suffice in total. From any of the unpunctured graphs we may take a connected set of any specified feasible size with a spanning tree of diameter at most 2D, by taking a breadth-first prefix.

## 2. Two end sets and the interior graph

Write b = 128kP and m = 8kb = 1024k²P. All pruning below is relative to the indicated graph, with no cumulative loss charged twice.

Choose a connected end set T of size m with a tree of diameter at most 2D. In the prescribed-vertex case use T = {v} instead. Apply pruning to G after deleting T to obtain G₁ with parameter 4k. Choose a connected end set S of size b in G₁, with a tree of diameter at most 2D. Prune G₁ after deleting S to obtain G₂ with parameter 16k. The interior of each path will avoid both S and T.

The unrooted size condition gives m ≤ n/(100k). In the rooted case the first deletion has size one. For the second pruning b ≤ |G₁|/(400k) in both versions. During construction we will also prune G₂ after at most b+3P deletions at once, giving parameter 64k. Indeed b+3P ≤ 131kP ≤ |G₂|/(1600k), since each previous pruning retains at least 97 percent of its input. All these graphs have more than n/2 vertices, well above b. The last pruning always starts afresh from G₂.

## 3. Moving the path endpoint

Build three S-to-T paths in succession, each meeting S and T only at its endpoints and with all interiors pairwise disjoint. Endpoints in S or T can coincide. We aim for path length in [L,L+7D] where L = P/2−10D ≥ 10D.

Throughout a construction let F contain the interior vertices of previously completed paths and the interior vertices of the current partial path other than its tip. Thus |F| ≤ 3P since every completed or partial path will have length less than P. Once a path ends its final interior vertices are all included in F for the next path.

**Start.** Take a connected set X of size b with a tree of diameter at most 2D from G₂ pruned after deleting F there. Join S to X in G₁ avoiding F by a shortest path between the sets. It has length at most D by the distance bound with K=4k. Its only contacts with S and X are the endpoints. The current tip is in X and the rest of the partial path avoids X.

**Extend.** While the length is less than L, take another such set Y in G₂ pruned after deleting X and F there. Join X to Y by a shortest path between the two sets in G₂ avoiding F. Its length is between one and D since b ≥ 2·16k·3P. The path avoids S and T and meets X and Y only at its ends. Inside the tree of X connect the current tip to the start of this new segment. The resulting path is simple since the partial path met X only at its tip, and everything else on that partial path was either in S or in F. Its length increases by at least one and at most 3D. Replace X by Y. Only the new tip is in Y.

The first crossing of L thus gives a length between L and L+3D. Unused portions of earlier sets are available again. This is why the total cost of previous steps is proportional to path length.

**Finish.** Grow from all of the current X inside G₂ avoiding F. The distance argument with K=16k gives more than half of G₂ within ceil(64k log(en)) steps. In particular this reached set has at least m vertices. Now allow the rest of G outside S and F. The forbidden size is at most b+3P and 2k(b+3P) ≤ m/2. In the unrooted case join the reached set to T. In the rooted case use the set consisting of v and all its neighbours outside S and F, of size at least m−b−3P ≥ m/2, and append the edge to v if needed.

The second search uses at most 2 ceil(4k log(en)) steps. Combining the searches gives a walk of length at most D from X to T in G avoiding S and F, including any last edge. Use a shortest path between X and T there, so only its first and last vertices belong to the respective sets. Connect its start to the current tip by the tree of X. This adds at most 3D. The claimed upper bound L+7D follows with slack, and the same argument works for the next path.

## 4. Parity and length

For each pair of paths include the unique tree paths between their starts in S and their ends in T, allowing either tree path to be trivial. The union is a simple cycle by the internal disjointness and the separation of S and T. The sum of the three cycle lengths is even. Each constructed path occurs twice, and each tree edge separates the three terminals on its side into two classes, giving either zero or two uses, counting repeated terminals with multiplicity. Hence at least one cycle has even length. Its length lies between 2L and 2(L+7D)+4D, as desired.

## 5. Limits of the argument

This method does not make the additive error zero. Even at high degree and with expansion, minimum degree two allows a persistent arithmetic obstruction. Take a connected cubic expander and add a universal vertex, then replace every edge of the resulting graph by a path of length three, using fresh internal vertices. All cycle lengths are divisible by three, so there is no power-of-two cycle. The universal vertex retains degree linear in the new order and the graph is 2-connected.

For completeness, expansion stays bounded below uniformly along any family of cubic graphs with fixed positive vertex expansion. Remove the universal vertex after subdivision. Group each original vertex with its adjacent internal subdivision vertices on old edges and both internal vertices of its spoke, giving connected groups of six. The edges between groups realize the original cubic graph. For any set of x vertices up to half this grouped graph, each partially occupied group contributes an external neighbour. If there are fewer than ηx such groups, at least (1−6η)x/6 groups are full and at most half the groups are full. By original expansion, at least c(1−6η)x/6 groups outside the full groups touch them, where c is the base expansion constant. Subtract at most ηx partial groups and count a distinct external neighbour in each remaining empty group. This is positive linear in x for small fixed η. Restoring the universal vertex preserves expansion up to a constant factor: the grouped graph has even order, so the half-order floor is unchanged, and removing that vertex from a tested set costs at most one in its size. A singleton has a neighbour. For 2-connectivity use connectivity of the base and the universal vertex before subdivision, then preservation under subdivision.

Thus the missing degree-three hypothesis would need to enter a further argument for exact powers. The proof gives no guarantee that a particular length adjustment from a short cycle can be inserted into the long paths.

## Checks

Near.certificate in Lean 4.33.1 checks the numerical pruning implication, interval bounds and parity inference. The graph arguments, search estimates and dependence on the earlier expansion result for the stated application are outside Lean. The Python script exercises the construction on small graphs with reduced size parameters and checks a failure example. These finite tests do not certify the asymptotic hypotheses.

    lean Near.lean
    python3 checks.py
