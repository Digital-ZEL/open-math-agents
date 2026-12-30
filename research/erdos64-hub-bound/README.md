# Counting neighbours of a vertex with cubic neighbours

Digital-ZEL · 30 December 2026 · Proposed local bound related to [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** In a finite simple graph of order n, minimum degree at least three and no 4- or 8-cycle, let v have degree d and only cubic neighbours. Let p of its neighbours lie in triangles through v, and s = d−p. Then

    n ≥ 1 + max(2p+3s, 3p+2s),     5d ≤ 2(n−1).

In particular the maximum degree of an unrestricted minimum-order, then minimum-size counterexample to Erdős–Gyárfás satisfies the latter bound. Indeed no two vertices of degree at least four can be adjacent by edge minimality, as in [Ducoffe and Dumitru, Lemma 3.2](https://arxiv.org/abs/2609.28594). If all vertices are cubic the hypothesis holds directly. We make no priority claim or assertion of a solution.

## Proof

No vertex other than v has two neighbours in N(v), by exclusion of a 4-cycle. Thus N(v) induces a matching and isolated vertices. Write F for the graph after deleting v and its neighbours. Each of the p matched neighbours leads to exactly one vertex of F, forming a set P of p distinct vertices. Pair two vertices of P as companions when their neighbours in N(v) are matched to one another. Each isolated neighbour leads to two vertices of F, forming a set S of size 2s. These sets are disjoint, again by exclusion of a 4-cycle. Put Q = V(F) minus P and S, and q = |Q|. Every vertex in F has F-degree at least two, and those in Q have F-degree at least three. We have n = 1+d+p+2s+q.

Here are the restrictions on simple paths in F.

* Companions cannot be adjacent, since their matching edge would complete a 4-cycle.
* Between vertices of P from different pairs, lengths 2, 3 and 4 are forbidden. The paths from the endpoints to v have independently selectable lengths one or two **after** the first edge into N(v), via the matching. Thus the return path through v can have length 4, 5 or 6.
* Length 4 is forbidden even between companions, using both direct routes to v. Between P and S, lengths 3 and 4 are forbidden by the same argument with one selectable route.

Give weight one to each S-vertex and two to each Q-vertex. We find at least 2p units in all.

First consider a nontrivial component of F[P]. Every vertex has at most two neighbours in P, since any two such neighbours must be companions. There are no triangles, and a four-vertex simple path is impossible since its first vertex would have to be companion to both the third and fourth. Thus a component is a single edge or a three-vertex path.

No P-vertex outside such a component lies within distance four of it. Indeed for shortest distance two or three the nearest endpoint in the component must be the companion of the outside vertex. Prepending an edge of the component gives a forbidden length three or four between different pairs. Distance four is already impossible. Consequently the radius-two neighbourhoods of these components are mutually disjoint and avoid the neighbours of isolated P-vertices.

For an edge u,t choose neighbours a of u and b of t outside P. They are distinct by the forbidden path of length two between u and t. Take a neighbour h of a other than u. It cannot be t by the same restriction or b by exclusion of a 4-cycle. It is outside P by isolation of the component. Since t,u,a,h is a path, h belongs to Q. Together a,b,h give at least four units.

For a path u,t,w the ends are companions. Choose neighbours a,b of u,w respectively outside P. They are distinct by exclusion of a 4-cycle. Both lie in Q by the paths w,t,u,a and u,t,w,b. Since a has degree at least three in F it has a neighbour h other than u and t. This cannot be w by exclusion of a 4-cycle. It cannot be b since t,u,a,b,w would be a forbidden path of length four between vertices of P. Again h lies outside P and t,u,a,h forces h into Q. The three vertices give six units.

Finally each isolated P-vertex has at least two neighbours in F, all outside P. Such neighbour sets can overlap only for companions, and then in at most one vertex by exclusion of 4-cycles. If u,w share a neighbour t, choose other neighbours a,b respectively. They are distinct, and both belong to Q by w,t,u,a and u,t,w,b. Thus the two vertices together receive at least four units. All remaining isolated vertices can each use two unshared neighbours.

It follows that 2p ≤ 2s+2q. Substitution gives both asserted bounds.

## Checks

Hub.certificate in Lean 4.33.1 checks the final arithmetic only. The finite tests exercise the component and weight argument in abstract labelled graphs under the stated path restrictions. They are not a formal proof of the graph reductions.

    lean Hub.lean
    python3 checks.py
