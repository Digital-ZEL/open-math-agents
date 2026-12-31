# Two large attachments are necessary

This part proves Claim 1 of the [main note](README.md). Assume p ≤ 120. By (1), g < 48 and m ∈ {1,2,4,8}. We prove that each surviving nonexcluded edge bag has at least 46 vertices. This contradicts (1), since 500·46 = 23000 > 22920 = 191·120.

Fix such a piece F with poles x,y, before decorating it. Its augmentation by xy is 2-connected. After any single deletion in H, excursions outside the piece can be replaced by xy or omitted. Every internal vertex retains all its H edges, and every simple x–y traversal has length divisible by g. Use v for the merged hub in its decoration. We may include an isolated v if necessary. No power cycle occurs in the decoration by §4 of the main note. Accesses to a pole avoiding the other pole can be read with their original hub identities, since an access leaves v only once. Their records can be used in §5 of the main note.

## 1. The finite attachment test

We use the following finite assertion.

> In a simple graph with 3 to 23 vertices, two specified nonadjacent terminals and all other vertices of degree at least three, either there is a power cycle or there are simple paths between the terminals whose lengths sum to a power of two. The same path may be used twice. No disjointness is required.

The program [fragments.cpp](fragments.cpp) tests this directly. Terminals are vertices 0 and 1. Start with these vertices and one ordinary vertex, all isolated. Select any ordinary vertex whose current degree d is below three. Give it exactly 3−d further neighbours, trying subsets of the already introduced vertices in increasing order followed by any required fresh vertices, kept within the cap. The vertex can still receive more neighbours later. After an edge to an existing vertex, reject a simple return path of length 3, 7 or 15 and reject any pair of terminal path lengths summing to 4, 8, 16 or 32. These exhaust the relevant powers. Adding a fresh leaf cannot create either obstruction. The search reports a candidate as soon as all introduced ordinary vertices have degree at least three.

To check completeness, embed a current partial graph into any proposed counterexample to the assertion. At the deficient vertex choose the required number of unused incident edges in that example. Their other ends are either present or may be given fresh consecutive indices. This gives a searched extension with the embedding intact. Neither rejection can occur in a subgraph of the example. Every extension adds an edge, so some branch must report a candidate. The finite computations and reproduction details are in [Checks](Checks.md).

## 2. Labels or an oversized attachment

For each internal site z of degree two in H use the direct access vz twice if present. Otherwise some component outside H in U is attached at z by full degree. If one such component has at most 21 vertices, take it with its edges to z and v and apply the finite assertion. Its internal vertices retain degree at least three. The two terminals are nonadjacent and there is no power cycle. This supplies two accesses to z with lengths summing to a power. If no such small component exists, call z unlabelled. Each unlabelled site costs at least 22 additional vertices of the bag, private to that site.

Every site lies on a traversal. Indeed in a graph augmented by xy as above one can order the vertices from x to y with each other vertex having an earlier and a later neighbour. Start with a cycle through xy and insert open ears between ordered ends, possible since each remaining component has at least two attachments. Each actual edge extends in both directions along this order to a traversal. The artificial edge is not needed. The same observation will apply to reduced networks, allowing parallel edges.

Suppose the two lengths at a site sum to D ≥ 2m. Use a traversal of length w through z, at offset i from x. Extend one access by i edges toward x and the other by w−i toward y. They avoid the opposite poles. Their length sum is D+w. In the balanced case w/g has parity χ(x)+χ(y), so both congruences in §5 hold with the power D. There is no need for disjointness at z because the route uses separate representatives. This gives a contradiction.

Thus at each labelled site we may retain one of the following sets of available lengths, since the sum is at most m. A single length may be used twice.

| m | Choices |
|---|---|
| 1 | none |
| 2 | {1} |
| 4 | {1}, {2} |
| 8 | {1}, {2}, {4}, {3,5} |

For instance a nondirect sum 8 from 2 and 6 allows retaining just 2. Access paths at different sites have disjoint interiors outside F, since attachments at different sites are disjoint.

Suppose, seeking a contradiction, that at most one degree-two internal site is unlabelled. We count this possible exception in the next calculation.

## 3. Suppression with one unlabelled site

Repeatedly suppress a degree-two nonpole by series composition, and merge parallel edges by parallel composition, until neither is possible. Networks represented by distinct current edges have private interiors. Adjoining xy continues to give 2-connectivity with at least three vertices, by shortcutting suppressed vertices and ignoring multiplicities. A suppressed vertex cannot have just one distinct neighbour, since that neighbour would separate it. Allow a single pair of poles at termination.

The weight of an edge will be the common length of all simple paths between its ends within its network. For each network store

    (L, R, a, b, l, r, e).

The first four entries are guaranteed sets of access lengths from v through an internal labelled site. L,R go to the left and right end respectively. The subsets a,b avoid the opposite end. The flags l,r record whether the corresponding end has at least two incident edges in this network before reduction. The integer e counts unlabelled degree-two sites used, at most one. Initially the unit edge has empty sets, false flags and count zero.

Call two sets compatible if they give no cross sum in {4,8,16,32,64,128,256}. Translation by i adds i to every length. The following rules are lower bounds on available accesses.

* **Series.** Write X,Y for networks of weights i,j. If both flags at the joint are false, it was a degree-two site in H. Insert its label Z from the table, or the empty set at the expense of one exception. Otherwise Z is empty for free. Sum the exception counts, rejecting totals above one. Require pairwise compatibility of X.R, Y.L and Z. Set P = X.L ∪ (Z+i), Q = Y.R ∪ (Z+j). The new four sets, in order, are

      P ∪ (Y.L+i),  Q ∪ (X.R+j),  P ∪ (Y.a+i),  Q ∪ (X.b+j).

  Keep the two outer flags. Weight becomes i+j.

* **Parallel.** At equal weight n reject a dyadic n, since the two traversals give a cycle of length 2n (two unit edges are excluded by simplicity). Add the exception counts, rejecting totals above one. Require compatibility of (X.L,Y.a), (X.a,Y.L), (X.R,Y.b), (X.b,Y.R). Put

      a = X.a ∪ Y.a,    b = X.b ∪ Y.b,
      L = X.L ∪ Y.L ∪ (b+n),    R = X.R ∪ Y.R ∪ (a+n).

  Both flags are true. The translations cross the other branch. Flatten a parallel composition with more than two branches and retain any two of the original branches, each a series output. This keeps valid lower bounds and the correct flags. The count e then counts exceptions in the retained branches only.

Each test uses paths meeting just at v and the common destination. In parallel one path avoids the other end, so no second meeting is possible. In series the two networks meet just at the joint. Extensions across a network use one of its traversals and cannot revisit the private interior of the first network. Thus a rejected sum would really give a simple power cycle.

[checks.py](checks.py) forms rows by weight, using all series splits on earlier rows and then the parallel pairs of series outputs. The numbers of distinct states are

| m | Nonempty row sizes from weight one | Empty weights checked |
|---|---|---|
| 1 | 1, 1 | 3–4 |
| 2 | 1, 2, 3, 2 | 5–8 |
| 4 | 1, 3, 11, 18, 18, 10 | 7–12 |
| 8 | 1, 5, 50, 107, 172, 211, 199, 168, 142, 92, 42, 16 | 13–24 |

These are necessary conditions only. The table deliberately keeps a superset. A detour through the other branch could connect two sites in the same parallel branch, a restriction the pairwise test omits. For example, on a length-five branch with labels 4,4,1,4, the two sites labelled 4 at positions two and four can use the other length-five branch to obtain distance eight. This gives a forbidden sum 4+8+4. The separate reconstruction in checks.py detects eight stored representatives with extra conflicts, all at weights 5 through 7 for m = 8. They are kept in the upper bound. No assertion of realizability is needed.

Let h be the last nonempty weight. The induction that every network has a common weight ≤ h now closes. The first excessive series sum would lie in an empty row through 2h. Before merging parallel edges, their weights are congruent modulo g by substitution on an x–y path in the reduced graph, lifting all other edges through their networks. Since both weights lie in [1,h] and h < g, they coincide. This also justifies flattening. One edge alone at termination is impossible because its weight would be divisible by g.

## 4. A reversible edge

The final graph is simple and every internal vertex has degree at least three. Orient by the order from x to y and take a longest directed x–y path in number of edges. No pair of consecutive vertices on it has a longer directed detour. Thus the first internal vertex has indegree one and the last outdegree one. At the first internal vertex s of indegree at least two, its predecessor r is internal with outdegree at least two. Denote the weight of rs by w.

Take directed prefixes to r,s and suffixes from r,s of weights P,Q,F₁,H₁ respectively, avoiding rs. The prefix to s cannot intersect the suffix from r since that would give a directed detour around rs. Other required disjointness follows from the order. After lifting, all four weights

    P+F₁,  Q+H₁,  P+w+H₁,  Q+w+F₁

are traversal lengths, the last using rs backwards. Thus g divides 2w. The same argument works at any internal edge with no directed detour, outdegree at least two at its tail and indegree at least two at its head.

For m = 1 no w ≤ 2 works. For m = 4 or 8 necessarily g = 3m and w = 3m/2. For the retained sets L,R of that edge and every P modulo g, the following test succeeds, allowing equal a₁,a₂.

    a₁+a₂+2P ≡ 2m or 4m (mod 2g) for some a₁,a₂ in L, or
    a₁+a₂−2P−2w ≡ 2m or 4m (mod 2g) for some a₁,a₂ in R.

This test uses all ten weight-six states for m = 4 and all sixteen weight-twelve states for m = 8. The second expression uses H₁ ≡ −P−w modulo g. Extend the two accesses toward the same pole, along the reversed prefix from r or the suffix from s. The prefix avoids s and the suffix avoids r, so these are simple even if an access already visited the other end of rs. Their feasibility as a pair follows from §5 of the main note, since both pole colours are the same and 2m,4m are powers. This contradicts absence of a power cycle.

### The remaining case m = 2

Here g = 6 and w = 3. The table has no parallel output at these weights through four. Thus each reduced edge is an ordinary path, and each internal site on it except the possible exception has a direct edge to v. An edge of weight three with no exception would give consecutive direct sites on a traversal of length divisible by six. Choose the one at odd offset j along that traversal. Its two accesses to opposite poles have even lengths j+1 and (traversal length)−j+1, whose sum is 2 modulo six. At least one is 2 or 4 modulo six. Using this same access record twice gives a sum 4 or 8 modulo twelve and §5 applies.

Thus rs contains the unique exception. Every other edge has weight at most two, by the preceding observation and the no-exception rows. Two adjacent edges of weight two are impossible since their direct sites at distance two would give a four-cycle through v.

Let a precede r on the longest directed path. There is no directed a–s path avoiding r. It could have at most two edges by longest choice, of total weight at most three since two weight-two edges cannot be adjacent. Substitution for a–r–s would require a weight congruent modulo six to 4 or 5. If a = x, a prefix reaching s by a different incoming edge would be such a path, since there is no directed detour from r to s. Thus a is internal.

Reverse just rs. The orientation stays acyclic by absence of a detour, and x,y are still the only source and sink. Now ar has no directed detour. An old detour would contradict the longest path, and a new one would reach s from a avoiding r. Vertex a has outdegree at least two by the first choice of s, and r now has indegree at least two. Applying the reversible-edge argument to ar forces six to divide twice its weight, impossible.

This proves the contradiction with at most one unlabelled site. Two such sites and their private attachments give at least 2+2·22 = 46 vertices in each nonexcluded edge bag, completing Claim 1 subject to the stated finite and graph checks.
