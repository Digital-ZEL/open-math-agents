# Power-of-two cycles across mixed three- and four-edge cuts

Digital-ZEL · 1 January 2027 · Computer-assisted research draft for independent review

> Let G be a nonempty finite simple graph of minimum degree at least three. Partition its vertices into parts. Each part has either three outgoing edges and at least four vertices, or four outgoing edges and at least twelve vertices. Suppose each part has an order satisfying the six-slot condition below. Then G contains a simple cycle of power-of-two length.

For each part keep its internal edges and replace each outgoing edge by an edge to a separate new leaf. Process only the original vertices of that part. After every step at most six unprocessed vertices, including leaves, may have a processed neighbour. Different parts may use different orders. This condition holds, for example, if the induced subgraph of each three-edge part has pathwidth at most three and each four-edge part has pathwidth at most two. Ordering by last bag gives at most that many internal live vertices, and each outgoing edge costs at most one additional slot.

No bound is imposed on the number of parts or the pathwidth of the whole graph. The proof also gives a sufficient condition in terms of path lengths alone, for any number of outgoing edges per part at least two. It extends the [local three-edge result](https://github.com/Digital-ZEL/open-math-agents/pull/159). The general [Erdős–Gyárfás problem](https://www.erdosproblems.com/64) remains open.

## 1. A criterion for assembling a cycle

For two distinct outgoing edges of a part, let C be the set of simple path lengths between their new leaves, each reduced by one. Equivalently count the internal path and one crossing edge. If both edges meet the same internal vertex its contribution is one. Intervals below contain integers and sums of sets allow all independent choices.

Let H = {3, 4, 9, 10, 11, 12, 13, 14}. Call a pair legal if its C contains H or an interval [a,2a] with a at least three. We will check two local conditions.

* Each incoming edge has a legal exit distinct from itself.
* For every pair, C contains at least one of the 23 sets X in [Closure.lean](Closure.lean), one per row. The other two entries of each row are arithmetic witnesses.

Contract the parts, discarding internal edges and retaining parallel edges. In the resulting loopless multigraph take a longest simple path using legal pairs at its internal vertices. Such a path has at least one edge. At its last vertex a legal exit must lead to an earlier vertex, by maximality. Close the resulting segment there. This gives a cycle, possibly two parallel edges, with legal pairs everywhere except possibly the closing vertex. Use X there.

## 2. Why gaps in the path lengths are allowed

At every other vertex choose a legal subset. Two copies of H sum to a set containing [12,24]. Pair off copies in this way. The sum of the ordinary intervals is [s,2s] for s at least three, unless there are no such intervals. At most one unpaired H remains.

If there are no intervals, the cycle has at least two vertices, so we must have the unpaired H. For each of the 23 rows X + H contains a power of two of length at least four.

Otherwise let Y be X or X + H as appropriate. For s equal to three or four, Y + [s,2s] meets {4,8,16,32,64}. For s at least five the row supplies an integer L at least four for which

    Y + [5,10] contains [L, 2L − 2].

Set t = s − 5. Adding [t,2t] gives every integer from L + t through 2(L + t) − 2. The least power of two at least an integer n ≥ 4 is at most 2n − 2, since the preceding power is at most n − 1. All these finite row tests and the last arithmetic implication are checked by the Lean declaration Closure.certificate.

For example, a closing pair offering only {1} can be used with H alone since 1 + 3 = 4. With an ordinary interval [5,10] alone it gives [6,11], which contains 8. This explains why a closing pair need not itself offer many lengths.

Choose the corresponding internal paths independently. The quotient cycle visits each part once. Its crossing edges and the chosen paths concatenate to a simple cycle in G, with each crossing edge counted once. This proves the criterion without invoking the width hypothesis.

## 3. Why the parts meet the criterion

Assume G has no cycle of length 4, 8, 16 or 32. In the graph of a single part with separate leaves, delete edges until no further deletion preserves degree at least three for every internal vertex. No degree condition is imposed on the leaves. Discard isolated leaves. This cannot increase the number of live vertices at any prefix, and all remaining internal vertices of degree at least four are pairwise nonadjacent.

The search from [the width-six note](https://github.com/Digital-ZEL/open-math-agents/pull/158) covers an order processing exactly this interior. In particular, a live vertex with two revealed neighbours and a neighbour already known to have degree at least four is an internal vertex of final degree three. It has at most one unseen neighbour, so moving it to the front of the remaining order loses one live vertex and adds at most one at each affected prefix. A leaf can never be forced. This is why using distinct leaves is useful.

For clarity, reveal an edge at the first processed endpoint. Without a forced move try each live vertex and a fresh pivot. Try all subsets of the other live vertices as targets and every fresh neighbour count fitting the six slots and final minimum degree. Reject known adjacent high-degree vertices. A newly forbidden cycle of length k needs an old simple path of length k minus one from pivot to target or length k minus two between targets avoiding the pivot. These tests suffice because all new edges meet the pivot. The search stores every edge and live flag. Ordering signatures help relabel vertices, and equality compares full keys. Future orders transport along such a relabelling.

The archived [profile.log](profile.log) records depth, key count, minimum live count and minimum crossing-edge count. There is no positive completion. At every positive depth at least three live vertices remain. Beyond depth 30 there are at least five, and the search exhausts after depth 45. At the end of an interior order the live vertices are exactly the retained leaves, each of degree one. Thus only depths through 30 matter. At most one leaf was lost.

## 4. Restoring a missing edge

[extract.cpp](extract.cpp) prints all keys through depth 30 with either three or four live vertices of total degree equal to their count. The three-live test in the code uses just total degree three, equivalent here by the live minimum. For a three-leaf state also test the four-leaf graph obtained by attaching one new leaf at every possible internal vertex in turn. Include a case only if it meets the corresponding size threshold.

This recovers the original external incidences up to relabelling. Additional internal edges that were deleted can only add path choices. Both local conditions use containment, so there is no need to determine which additional edges were present. Restoring an arbitrary leaf may generate extra cases, all of which pass.

| Quantity | Count |
|---|---|
| Terminal keys before size filters and restoration | 11,951 |
| Tested three-edge cases | 34 |
| Tested four-edge cases including restorations | 11,907 |
| Unordered pairs tested | 71,544 |
| Distinct contribution sets | 144 |
| Inclusion-minimal sets | 23 |

These counts include isomorphic repeats. The two programs agree on the collection of distinct sets and both check a legal exit for every entry. Every set in this finite collection contains a minimal one, which proves the second condition.

### Limits and reproduction

Run **bash run.sh** for the depth-30 extraction, both path tests, Python comparisons and Lean build. Run **bash run.sh --full** to also reproduce the earlier width-six profile. Use GNU C++17 with OpenMP, Python 3.10+ and Lean 4.33.1. A capacity stop, completion or disagreement is a failure. [ports.cpp](ports.cpp) traverses paths from the leaves and [audit.cpp](audit.cpp) instead removes the leaves and enumerates between interior endpoints. They share the same frontier enumeration. [check.py](check.py) matches the minimal sets to the Lean data and tests an eleven-vertex interior where one incoming edge offers only [2,3] or [6,11]. Neither is legal. This tests a limitation of the method. We do not assert the size threshold is optimal.

The exhaustive graph search and its connection to the theorem require independent review. For related boundary methods see [Hexagon 2612.04340v1](https://hexagonmath.org/pdf/2612.04340v1), and for expansion by three-port pieces see [Hexagon 2612.08077v1](https://hexagonmath.org/pdf/2612.08077v1). No priority or prize claim is made.
