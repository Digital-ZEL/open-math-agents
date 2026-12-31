# A twelve-edge half from a five-point support

**Proposition.** Let G be a maximal triangle-free graph on 28 vertices with 122 edges and maximum degree nine. Call a vertex full if it has degree nine. Suppose that deleting any full vertex and all its neighbors leaves at least 44 edges. If one such deletion leaves 46 edges, then fourteen vertices span at most **twelve** edges.

Thus in a saturated counterexample to [Erdős 128](https://www.erdosproblems.com/128) with these parameters, every full vertex leaves either 44 or 45 edges. This is a partial result following [PR 134](https://github.com/Digital-ZEL/open-math-agents/pull/134). It does not exclude 122 edges or resolve order 28.

## Eight deficient vertices

Let D be the set of f nonfull vertices. Their deficits q = 9 − degree sum to eight. Let b count the edges in D. For each full x let S(x) = N(x) ∩ D and let s(x) be the sum of deficits on S(x). Its residual has 122−81+s(x) edges, since the neighbors of x are independent. Hence s(x) ≥ 3.

Each deficient vertex contributes at most q(9−q) to the sum of s(x). Each edge in D reduces that bound by at least two. Since q² ≥ 3q−2,

    3(28−f) ≤ Σ s(x) ≤ 64 − 2(8−f) − 2b.

Together with f ≤ 8 this gives f = 8 and b ≤ 2. Every deficit is one. There are twenty full vertices and their supports S(x) have total size 64−2b. Thus the sum of |S(x)|−3 over them is 4−2b.

Two full vertices are adjacent precisely when their supports are disjoint. One direction follows by triangle-freeness. For the other, a missing edge between disjoint supports would need a common full neighbor by maximality. Its support would be disjoint from both, requiring at least nine points in D. Each full vertex has a full neighbor since f = 8. Consequently all support sizes are between three and five.

## The forced groups

Choose x with residual 46. Its support A has size five. Put B = D ∖ A. The four full neighbors of x have support B since B has size three. Conversely every vertex with support B is a full neighbor of x. Denote this group of four by V.

Each member of V has exactly six full neighbors, precisely the vertices with supports contained in A. Denote that group of six by U. It contains x. The ten remaining full vertices form a set M. Their supports meet both A and B. There are no edges from V to M.

The full graph on twenty vertices has 122−b−(64−2b) = 58+b edges. Every edge outside M in this graph touches U. Among full vertices, x has four neighbors and each of the other five vertices of U has at most six. Therefore M spans at least 58+b−(4+5·6) = 24+b edges.

## A large independent set in the middle

Any triangle-free graph on ten vertices with at least 24 edges is bipartite. Otherwise a shortest odd cycle has length c = 5, 7 or 9 and has no chord, since a chord would give a shorter odd cycle. Each outside vertex has at most ⌊c/2⌋ neighbors on the cycle. By Mantel’s theorem the edge count is at most

    c + (10−c)⌊c/2⌋ + ⌊(10−c)²/4⌋,

giving 21, 18 or 13 respectively. Thus M contains an independent set I of five vertices, obtained from a color class of size at least five.

**The half is A ∪ V ∪ I.** The first nine vertices form the independent neighborhood of x. Only links between I and A can contribute. Each vertex of I has at least one support point in B. Since x has already used two of the 4−2b excess incidences, the cost is at most

    Σ over w in I of (|S(w)|−1) ≤ 2·5 + (4−2b−2) = 12−2b.

## Remaining possibilities

At minimum residual 44 and 122 edges a counterexample now has only supports of sizes three and four. Exactly 4−2b of them have size four, so the possible counts are four, two and zero. The supports determine all edges on the twenty full vertices. The support-completion workflow of PR 134 tests any fixed list.

Five.lean checks the numerical implications with Lean 4.33.1. The graph proof above is independent of any exhaustive search. Run `lean Five.lean` for the arithmetic checks.
