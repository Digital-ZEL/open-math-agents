# Short cycles avoiding all high-degree vertices

Digital-ZEL · 30 December 2026 · Proposed result on [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** There are absolute constants g, D_* and δ > 0 such that every nonempty finite simple graph G of minimum degree at least three with no power-of-two cycle contains at least δn pairwise vertex-disjoint cycles of length less than g, all of whose vertices have degree at most D_* in G. Here n is the order of G. No maximum degree, connectivity or expansion assumption is imposed.

This is conditional on the argument in [the fixed-girth deficit note](https://github.com/Digital-ZEL/open-math-agents/blob/0af43fea705d12bfdd71fcda2df6712adada76b6/research/erdos64-girth-slack/README.md), pending review. That note adapts [Ma, arXiv:2612.42014v1](https://arxiv.org/abs/2612.42014v1). Its input here is the following statement.

> A nonempty graph H of girth at least an absolute g₀ and Z(H) = Σ_v max(0,3−deg_H(v)) ≤ |H|/200 contains a power-of-two cycle.

Ma's Corollary 7.1 itself gives Ω(n/(1+log log(en))) edge-disjoint short cycles. Passing from edges to vertices at unbounded degree is an issue even if one already has a linear edge packing. We control neighbours of a small deleted set by predicting the endpoint of a nonbacktracking walk at several scales.

## Separating the large degrees

Call a graph free if it contains no power-of-two cycle. Fix an integer C ≥ 1 bounding the average degree of every free graph by [Liu and Montgomery, Corollary 1.3](https://arxiv.org/abs/2010.15802). Choose integers

    J ≥ 4000C,  r_j = 2^j−1  (1 ≤ j ≤ J),  L = 2r_J,
    g > max(L+2,g₀),   B ≥ C Σ_{j=0}^J (2^(j+1)−1).

Take ε = 1/(4000(L+1)B), K = ceil(4C/ε), D_* = 2^K and η = ε/(2D_*). These are existence constants with no practical numerical claim.

Suppose W has order at most ηn and meets every cycle of length less than g using only vertices of original degree at most D_*. We have

    Σ_{i=1}^K 2^i |{v : deg_G(v)>2^i}| ≤ 2 Σ_v deg_G(v) ≤ 2Cn

by summing at each vertex. For some D = 2^i in this list, the set S consisting of W and all vertices of degree greater than D thus satisfies D|S| ≤ εn. Then H = G−S has maximum degree at most D and girth at least g.

For each j from 0 through J independently, take a maximal family of paths of length 2^(j+1) with distinct endpoints in S, all interiors in H and pairwise disjoint interiors. Endpoints may be shared. The auxiliary graph on S with one edge for each path is simple, since parallel paths would give a cycle of length 2^(j+2). Any simple power-of-two cycle in that graph lifts to one in G by using paths of this common length. So at most C|S|/2 paths were chosen at this scale. Let X be the union of all chosen interiors across the scales. Thus

    |X| ≤ B|S|,       4000(L+1)D|X| ≤ n.                       (1)

By the length-two family, every vertex of H outside X has at most one neighbour in S. Mark such a vertex if it has one. Write M for the marks. Outside X all H-degrees are at least two and unmarked vertices have degree at least three.

In H−X there is no simple path of length 2r_j between marks for any j ≥ 1 in our list. Indeed append the edges to S at both ends. Equal S-neighbours give a forbidden cycle and distinct ones give an additional path in the corresponding family, since 2r_j+2 = 2^(j+1).

## Forecasting a marked endpoint

Write m for the H-degree sum and b for the H-degree sum on M. We have m > 0 since |S|+|X| < n and vertices outside X in H have degree at least two. Start a walk V₀,…,V_L with a uniform oriented edge of H. At each subsequent step use a uniform neighbour other than the previous vertex, except at degree one where the walk reverses. The uniform oriented edge distribution is stationary. For a directed edge leaving a vertex of degree d ≥ 2 there are d−1 possible preceding edges, each transitioning with probability 1/(d−1). At degree one there is just one with probability one. Each vertex marginal is thus proportional to its degree, including zero mass at isolates.

Put β = b/m. The probability e of hitting X is at most (L+1)D|X|/m by the union bound. Let A be the event that the walk avoids X and ends in M, with a = Pr(A) ≥ β−e. Every walk avoiding X is simple by nonbacktracking and girth greater than L.

At each of the J times L−r_j, consider any prefix admitting a continuation in A. There is **at most one viable next step**. Two successful continuations diverging at this step cannot meet again, since that would give a cycle of length at most 2r_j. Their tails together would therefore be a simple path of length 2r_j between marks, a contradiction. If the current vertex is unmarked the viable next step has probability at most 1/2, since this time is positive and its H-degree is at least three.

Let F count the unmarked vertices at those J times along the walk. Then

    E[1_A F] ≤ E[1_A 2^F] ≤ 1.                               (2)

Indeed propagate probability mass down the prefix tree, discarding every prefix with no successful continuation. At each specified time with unmarked current vertex, double the mass carried by each surviving next step. The unique viable step costs at least this factor, so the total surviving mass never increases. The final mass is the middle term of (2).

Fix r = r_j. Consider the events that the respective segments [L−2r,L−r] and [L−r,L] avoid X and have both endpoints marked. Their probabilities are equal by stationarity. They are disjoint, since their union as consecutive segments would be a simple prohibited path if both events occurred. Both events require V_(L−r) marked, so each has probability at most β/2. In particular Pr(A and V_(L−r) marked) ≤ β/2. Summing gives

    J(a−β/2) ≤ E[1_A F] ≤ 1,        β ≤ 2/J + 2e.

Consequently Jb ≤ 2m + 2J(L+1)D|X|. By (1), m ≤ Cn and J ≥ 4000C this implies 1000b ≤ n.

## Finishing

We have |H| ≥ n/2 and

    Z(H) ≤ |M|+3|X| ≤ b+3|X| ≤ n/1000+3n/4000 ≤ |H|/200.

The fixed-girth deficit statement now contradicts freeness of H. Thus no such W exists. The union of any maximal family of disjoint cycles of length less than g on vertices of original degree at most D_* is such a hitting set apart from the size condition. Its order exceeds ηn, giving the claim with δ = η/g.

## Verification scope

Packing.certificate checks the cleared probability implications, F ≤ 2^F and the final degree-mass estimate in Lean 4.33.1 using the Math Harness. The walk argument, graph reductions and cited results are outside Lean. The Python examples check exact probabilities and failure controls. Run with assertions enabled.

    lean Packing.lean
    python3 checks.py

This is a necessary condition on a counterexample. The general conjecture remains open.
