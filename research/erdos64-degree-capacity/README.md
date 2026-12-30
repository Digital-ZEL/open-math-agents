# A five-sixteenths degree bound from short path restrictions

Digital-ZEL · 30 December 2026 · Proposed result on [Erdős #64](https://www.erdosproblems.com/64)

**Local claim.** In a finite simple graph on n vertices with minimum degree at least three and no cycles of length 4 or 8, every vertex v whose neighbours all have degree three satisfies

    16 deg(v) ≤ 5(n−1).

**Collective claim.** In a minimum-order, then minimum-size unrestricted counterexample to Erdős–Gyárfás, write d₁ ≥ … ≥ dₘ for all degrees at least four. Then 16Δ ≤ 5(n−1), and for 1 ≤ h ≤ m,

    16 Σ_{i≤h} dᵢ ≤ 5n + 30976 m (h/m)^(1/484).

Thus any o(n) vertices have combined degree at most 5n/16 + o(n). The exponent is small. Neither claim resolves the conjecture or excludes all the degrees allowed by [the expansion note](https://github.com/Digital-ZEL/open-math-agents/pull/100).

This strengthens the coefficient 1/3 of [the preceding note](https://github.com/Digital-ZEL/open-math-agents/blob/d67452a57b758e3685a6a9e2d5ebe6bee02857d6/research/erdos64-collective-degree/README.md), included as Previous.md. We use its common setting, path restrictions and subdivision argument, which builds on [Ducoffe and Dumitru](https://arxiv.org/abs/2609.28594). The new ingredient is to make assignments for **all** isolated marks, including those far from paired marks. At most two of these assignments can use the same vertex.

## 1. Setup

Use Sections 1–2 of Previous.md. In brief, U is independent with cubic neighbours. After deleting X there are no simple paths of length 2, 4 or 8 between distinct vertices of U with interior outside U. We also exclude 4- and 8-cycles. In the local case U = {v} and X is empty. The neighbours of U outside X are marks, inducing matched pairs and isolated vertices. We work in F obtained by removing U, X and the marks. Discard from the count marks adjacent to X and their matched partners.

The p retained matched marks lead to p vertices P in F, with companions corresponding to a matched pair. The s retained isolated marks lead to 2s vertices S in F, two mates per mark. The sets P,S are disjoint. Write Q for the other q vertices. Outside the exceptional set E of e vertices adjacent to X or discarded marks, F-degrees are at least two, and at least three on Q. Write M for the degree sum of U and L for the number of discarded marks plus edges between U and X. Then

    M = p+s+L,      n ≥ |U|+|X|+2p+3s+q.

We use in particular that a simple four-edge path between distinct vertices of P ∪ S is forbidden unless its ends are mates in S. This holds in F and also when using an internal mark distinct from the marks of both ends. A three-edge path in F between P and S is forbidden.

## 2. Reserving vertices for P

Use the grouping of Previous.md, Section 3. The nontrivial components of F[P] are edges or paths on three vertices. Group each such component, each pair of isolated P-vertices with a shared neighbour, and each remaining singleton. Omit groups containing a P-vertex in or adjacent to E. Each F-vertex sees at most two P-vertices, so at most 9e members are omitted. Let k count the surviving members of groups of size two or three and r the surviving singletons. Thus p ≤ k+r+9e.

Select the following vertices outside P, using the choices and notation in the nonsingleton argument of Previous.md.

* For an edge select a,b,h,j, including the two outside neighbours as well as the two Q-vertices.
* For a three-vertex path u₁,t,w select a,b,h as before and a fourth vertex j adjacent to b other than w,t. Such j exists by the same degree argument as for h. By exchanging the ends in that argument j belongs to Q and differs from a. Also j ≠ h since otherwise u₁,a,h,b,w gives a forbidden four-edge path.
* For two isolated companions sharing a neighbour select the shared neighbour as well as a,b.
* For a singleton choose any two neighbours in F.

All these choices are distinct by the disjointness in Previous.md. In detail, nontrivial components of F[P] have radius-two neighbourhoods disjoint from one another and from neighbours of isolated P-vertices, and different groups of isolated vertices cannot share a neighbour. Let b₀ count selected vertices in Q and z count those in S. There are at least four choices per three members of a nonsingleton group and at least one Q choice per such member. Therefore

    4k+6r ≤ 3(b₀+z),         k ≤ b₀.

Every selected S-vertex is adjacent to P. Every selected Q-vertex either is adjacent to P or ends a three-edge path from P whose two internal vertices are in P or adjacent to P.

## 3. One request per isolated mark

For x in S write x' for its mate. Call a neighbour in (P ∪ S) outside its own pair an external contact of x. If both x and x' have external contacts y and w, then y ≠ w by exclusion of the 4-cycle through the mark of x,x'. Moreover y,x,mark,x',w forces y and w to be mates. Thus each of x,x' has exactly one such contact, and by symmetry the same holds for y,w. These four vertices form two mate pairs linked by two disjoint edges. At most one pair has its own mate edge, by exclusion of a 4-cycle.

Choose s distinct requesting vertices in S:

* For each such linked group of two pairs choose both ends of a pair without its own mate edge.
* For every remaining pair choose one end with no external contact.

All requesters have no neighbour in P. In particular if a vertex was selected in S in Section 2, its mate is necessarily a requester, and these z mates are distinct. Drop any requesters in E, at most e of them.

Each remaining requester A will use a neighbour h in Q not adjacent to P. Such h cannot be among the b₀ earlier choices. Indeed if h ends one of the indicated three-edge paths then appending A gives a forbidden four-edge path, since A is neither in P nor adjacent to P.

**Requesters with an S-neighbour.** Each has just one neighbour in P ∪ S by construction. Choose any other neighbour h. It is in Q and cannot touch P since that would give a three-edge path from P through h,A to the S-neighbour. If A is the mate of a Section 2 selection a, this S-neighbour must be a. In that case no other requester B can touch h, since for i in P adjacent to a the path i,a,A,h,B would be forbidden. Here B cannot be a since a touches P.

**Requesters without an S-neighbour.** Take two distinct neighbours h,j, necessarily in Q. Call a neighbour unsuitable if it touches P or at least two S-vertices other than A. The two cannot both be unsuitable. Indeed any additional contact of h in P ∪ S and any such contact of j are distinct by exclusion of a 4-cycle. They must be mates by the length-four path through A. If both sides have contacts, each side therefore has just one, in S. Choose a suitable neighbour. It meets no P and at most two S-vertices including A.

For this second type, if A is one of the z mates, we additionally want its choice to avoid every other one of the z mates. If both h and j have additional contacts these are mates, so at most one of them can belong to the z mates, since the latter have their partners adjacent to P. Choose the other side. If either side has no additional contact choose that side. Thus the retained requests among those z have distinct choices.

**Capacity.** No vertex h receives three requests. If it gets a request of the second type this is immediate. Otherwise suppose it receives three from distinct vertices x,y,w of the first type, each with an S-neighbour. If none of x,y,w are adjacent to each other, their S-neighbours are distinct by exclusion of 4-cycles. They must be pairwise mates by the four-edge paths through h, impossible. If x,y are adjacent, the S-neighbour t of w is neither x nor y, since for example t=x gives w,x,y,h,w. Then y,x,h,w,t and x,y,h,w,t force t to be mate to both y and x, again impossible.

Let c count the distinct chosen Q-vertices for these requests. We now have

    z ≤ c+e,          s ≤ 2c+e,          b₀+c ≤ q.

## 4. Bounds

Combining the estimates yields 3(q−p) ≥ p+2r−39e and 2(q−p) ≥ s−2r−19e. Adding cancels r and gives

    6p+s ≤ 5q+58e,
    5(|U|+|X|) + 16M ≤ 5n + 58e + 16L.

For the local claim e = L = 0. For the collective claim use Section 4 of Previous.md with the first i high-degree vertices as U. Minimality makes high-degree vertices independent, so the local bound applies to maximum degree as well. If D ≥ 4 bounds degrees outside U, the maximal disjoint path families there give |X| ≤ 22i. With V = 22Di, we have e ≤ 5V and L ≤ 2(i+|X|)+2V. Thus

    16M ≤ 5n + 352V = 5n + 7744Di.

For positive excess Hᵢ = 16 Σ_{j≤i} dⱼ − 5n and i < m, take D = dᵢ₊₁. Then Hᵢ₊₁ ≥ Hᵢ(1+1/(484i)) ≥ Hᵢ((i+1)/i)^(1/484) by concavity. At m take D = 4, giving Hₘ ≤ 30976m. Multiplying proves the stated estimate for positive Hₕ, and otherwise it holds immediately. For h = o(n) use m(h/m)^(1/484) ≤ n(h/n)^(1/484) and add any o(n) cubic vertices separately.

## Verification scope

Capacity.certificate checks the count, transfer and scale inequalities in Lean 4.33.1 via the Math Harness. The proof of the graph statements and the concavity step remain outside Lean. The Python tests check finite instances and failure controls. Run with assertions enabled.

    lean Capacity.lean
    python3 checks.py
