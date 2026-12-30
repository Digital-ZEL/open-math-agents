# A constant degree-deficit allowance at fixed large girth

Digital-ZEL · 30 December 2026 · Proposed answer to the question after Corollary 7.1 of [Fuhong Ma, arXiv:2612.42014v1](https://arxiv.org/abs/2612.42014v1)

**Claim.** There is an absolute g₀ such that a nonempty finite simple graph G on n vertices of girth g ≥ g₀ with

    Z(G) = Σ_v max(0,3−deg(v)) ≤ n/200

has a cycle of every even length in [t^9,t^10] for some t in [3g/10, log n]. Logs are natural. In particular it has a power-of-two cycle.

**Consequence for [Erdős #64](https://www.erdosproblems.com/64).** In any counterexample of order n every edge set meeting all cycles of length less than g₀ has more than n/400 edges. Indeed deleting such a set increases the degree deficit by at most twice its size. A maximal edge-disjoint family of cycles of length less than g₀ therefore has more than n/(400g₀) members. In a cubic graph these cycles are vertex-disjoint. No assertion that the general conjecture is solved is intended.

## How the proof uses Ma's preprint

We retain Ma's expander extraction, marked deletions, buffer construction, and three-chain parity argument. All references below refer to [that version](https://arxiv.org/pdf/2612.42014v1). We use Definition 2.2 and Lemmas 2.3–2.4 as stated with the expansion from Lemma 2.1. We give the changes to Sections 5–6 in detail. The constant in the claim coincides with the deficit in Theorem 1.4(ii) but here the girth threshold is absolute.

The main change is to prune only once per reserved region. Instead of repeatedly deleting all deficient vertices, we select a shortest cycle under a constraint on their number. A square-root allowance makes the number of contacts with this cycle from any ball of radius j at most quadratic in j. This suffices for the two searches in Section 6. In particular we do not require (5.9) for arbitrary sets after removing the cycle.

## 1. Setup and one pruning pass

Write h(x) = 1 + log log(ex) for x ≥ 1 and take

    f(x) = 0.005 + 0.005/h(x).

Choose an induced nonempty H of minimum order N satisfying Z(H) ≤ N f(N), and put t = log N. The graph G qualifies. Since f ≤ 0.01 the average degree of H is at least 2.99. The irregular Moore bound, as in (2.4), gives t ≥ 3g/10 for g large. We may thus assume t arbitrarily large by increasing g₀. On [3N/4,N] we have −f'(x) ≥ 0.005/(x(1+t)^2) since h(N)^2 ≤ 1+t for large N. Consequently Ma's proof of Lemma 2.1 gives external vertex expansion at least 10^(-4)/(1+t)^2 up to half the order. Its proof uses only minimality, monotonicity, the derivative bound and f ≤ 0.01.

Use the parameters

    p = 4 ceil(t^10),   b = ceil(t^16),   M = ceil(t^31),
    A = ceil((log t)^8),    B = ceil(exp((log t)^6)),    R = ceil((log t)^4).

Given any previous union W of regions of size at most exp(1000(log t)^5), perform the marking procedure of Section 5.1 afresh in H. For each pair in W joined by a path of length at most 10002, delete one end edge of that path. Such a path is unique by girth. Outside W mark each vertex retaining a neighbour in W, recording that neighbour as its label. Each has at most one label. In the remaining graph outside W any distinct marks have distance at least 10000, by uniqueness and girth. Write c(v) for the mark indicator. On any connected set X the number of marks satisfies c(X) ≤ 1+0.0002|X| by walking around a spanning tree.

For current graph J outside W write D(J) = Σ_v max(0,3−d_J(v)−c(v)). Initially

    D_start ≤ N f(N) + 2|W|².

Prune as in (5.4). While a nonempty set X of order x ≤ B violates either inequality

    2I_J(X)+c(X) ≥ 2.98x,        |N_J(X)| ≥ x/(10000 log(ex)),

delete it. Here I counts all edges incident with X once and N denotes external neighbours. If the first fails the drop in D is greater than 0.02x by the edge count (5.5). For the rest, record the current external neighbourhood and label set. For any group of these records let u be the sum of orders, w the sum of neighbourhood sizes and l the size of the union of label sets. The total drop on this group is greater than

    u f(u+w+l) − 6w − 3l                                      (1)

if u+w+l < N. Indeed, take in H the union of the deleted sets, their recorded neighbourhoods and the distinct labels. Its size is between u and u+w+l. Restoring all these vertices supplies the counted neighbours and any label at each deletion. The deficit on the union is thus at most the sum of the deficits on the deleted sets at deletion plus 3(w+l). Only recorded neighbours can gain deficit at each deletion, by at most 3 each. Minimality gives (1), as in Lemma 5.1.

**Retaining the constant term in the charge.** Set γ = 0.005 + 0.0005/h(B). Every full group below has drop at least γu.

* For x ≤ A group records of equal x and label set in batches of 10^6 x. Then u = 10^6 x², l ≤ x, w ≤ u/(10000 log(ex)), and u+w+l ≤ 3·10^6 x². As in Lemma 5.2, h(3·10^6 x²) ≤ 4h(x) and h(x) ≤ log(ex) ≤ x. Thus the extra coefficient above 0.005 is at least (0.005/4 − 0.0006 − 0.000003)/h(x) ≥ 0.0005/h(B).
* For x > A accumulate records until u first reaches B. Then B ≤ u ≤ 2B, w ≤ u/(10000 log(eA)), l ≤ |W| = o(B/h(B)), and u+w+l ≤ 3B. Now h(3B) ≤ 2h(B) and h(3B) ≤ log(eA) for large t, since their leading terms in log log t are respectively 6 and 8 for the latter comparison. Equation (1) gives the required drop.

The total order of incomplete groups is at most E = B + 10^6 A³(|W|+1)^A, by counting the possible label sets of size at most A. This is N^o(1), uniformly in W. Their total drop is at least −3E. If the final graph Y has order y, telescoping yields

    D(Y) ≤ N f(N) + 2|W|² + 4E − γ(N−y) < γy.

The strict inequality holds because h(B) = O(log log t), h(N) = 1+log(1+t), and N(γ−f(N)) dominates the errors. Hence y > 0. This argument only needs a surviving graph, without needing y/N close to one.

Every component of Y has order greater than B by expansion. Therefore c(Y) ≤ (0.0002+1/B)y. Call a vertex deficient when its ordinary degree in Y is below three. Their number is at most Z(Y) ≤ D(Y)+c(Y) < 0.01y. Deleting just those vertices leaves a graph of average degree at least 2.9, since the original degree sum is at least 2.99y and deleting them loses at most 4·0.01y from the sum. By the Moore bound this graph has a cycle of length at most t². Use this deletion only as an existence argument. All subsequent degrees and paths are in Y or the indicated subgraphs.

## 2. Selecting a cycle with few nearby contacts

In Y take a shortest cycle C satisfying

    number of deficient vertices on C ≤ s/100 + floor(√s),       (2)

where s is its length. The preceding paragraph ensures g ≤ s ≤ t².

**Shortcut lemma.** A path of length r ≥ 1 with distinct ends on C, interior outside C and no edge of C has shorter cyclic separation a < 64r².

Let the other arc length be b' ≥ a. If r ≥ a the result follows immediately. Otherwise the two cycles formed with the path are shorter and both fail (2). Their total number of deficient vertices is at most the number on C plus 2r, counting duplicated ends and the interior twice. Write u = floor(√a), v = floor(√b'), z = floor(√s). The two failures imply

    u + v − z < 1.98r.

But 2√(a+b') ≤ 2√b' + √a by squaring and using a ≤ b'. Thus 2z < 2v+u+3. If a ≥ 64r² then u ≥ 8r and u+v−z > (u−3)/2 ≥ 1.98r. This proves the lemma.

In particular C is chordless for g₀ > 65. Put K = Y − V(C). For every vertex of K, the external contacts on C of its closed K-ball of radius j number at most

    1 + 128(2j+2)² ≤ 513(j+1)².                               (3)

Any two distinct contacts are joined through the ball by a path of length at most 2j+2, so all are in the stated cyclic radius of the first one. Fix an absolute integer j₀ sufficiently large as specified below, then choose g₀ > 64(2j₀+2)² + 2j₀+2. For j ≤ j₀ there is at most one contact, since otherwise the shortcut and shorter arc would contradict girth.

We require attachment vertices with roots in nontrivial components of K. Each nondeficient position on C has an off-cycle neighbour. A singleton component of K adjacent to C has at most one such contact. By the first pruning inequality at that singleton it must be marked. Positions adjacent to these singletons number at most 1+s/9998, by separation of marks (one singleton cannot touch two positions). Thus by (2) fewer than 0.1s positions fail the requirement for large g₀. For each remaining position choose one root in a nontrivial component. At least 0.8s indices i and their partners i+floor((s−1)/2) both qualify. Among these indices two are consecutive. If for both pairs the roots had distance at most g/8 in K, the two root paths, four attachment edges and the edge between the two partner positions would give a walk of length at most g/4+5 avoiding the edge between the original consecutive positions. This contradicts girth as in Lemma 3.1. Fix a pair with roots x,y' at distance greater than g/8, allowing infinite distance.

## 3. Growing the two buffers without global expansion of K

At each K-vertex allow steps to any fixed min(degree,2M) of its neighbours as in Section 6. A vertex of degree at least 2M is called high. Put ψ(q) = q/(20000 log(eq)). For a reached set X of order 1 ≤ q ≤ M within an ordinary K-ball of radius j, its distinct permitted outgoing neighbours outside X number at least

    2ψ(q) − 513(j+1)².                                         (4)

If X contains a high vertex it has at least M such neighbours. Otherwise use the pruning inequality in Y (M < B) and subtract (3).

For j ≤ j₀ we have the stronger lower bound ψ(q) for connected reached sets in nontrivial K-components. We lose at most one contact, which suffices when ψ(q) ≥ 1. When ψ(q) < 1 we have q < 10^9. Choose g₀ > 10^9+2. If no external K-neighbour exists, then q ≥ 2, and the graph on X plus its at most one contact is a forest. Hence I_Y(X) ≤ q, so

    2I_Y(X)+c(X) ≤ 2q + 1 + 0.0002q < 2.98q,

a contradiction. The nontrivial component condition is important here.

Choose j₀ so large that for all integers j ≥ j₀,

    ψ(j^4) ≥ 513(j+1)² + j + 2,
    ψ(j^4) ≥ (j+1)^4 − j^4,

and (1+1/(20000 log(e j₀^4)))^j₀ ≥ j₀^4. These follow by elementary growth rates. With g₀ also greater than 32j₀, a permitted breadth-first search in a nontrivial component reaches b vertices within R steps, even if a forbidden path removes at most j+2 candidates at step j and none for j < j₀. Indeed, until order b the first j₀ steps give order at least j₀^4 by the early bound. Thereafter if q ≥ j^4, (4) after the additional losses gives at least ψ(q) new vertices, maintaining order at least (j+1)^4. Throughout, the growth factor is at least 1+1/(20000 log(eM)), and O((log t)²) steps suffice. The same argument without the forbidden path reaches M within R steps.

Here are the remaining details to check the exact buffer hypotheses. Take S₀ to consist of all vertices reachable in at most 8R permitted steps from either root. Its size is at most 2(2M+1)^(8R+1). Choose a shortest path Q from the pair to a nearest high vertex if within distance 5R. Otherwise choose a shortest path from the pair to distance exactly 5R. For the second choice, if there is no vertex at distance 5R, each root component lies in their union, has at most 2(2M+1)^(5R+1) < B/2 vertices by the degree bound, and by (3) has at most 1026(5R+1)² neighbours in Y. Each has at least M vertices by the preceding search. This violates the pruning expansion inequality since 2ψ(M) > 1026(5R+1)². The same contradiction applies if the two roots share a component.

Rename the starting root x, the other y', and the endpoint v. The path Q is permitted in the forward direction. Its ith vertex has distance i from the pair and distance greater than g/16 from y', by the triangle inequality. Thus searching from y' while excluding Q loses at most j+2 candidates at step j and none for j < j₀. Keep a connected breadth-first prefix of b vertices as its buffer. If v is high, use Q as the x buffer. Otherwise, v is at distance at least 5R from y'. Take a connected prefix of b vertices from v without exclusions and include Q in this buffer. The buffers are disjoint, lie in S₀, contain their roots, and have order at most 2b.

For either root protect its buffer, remove the opposite buffer and any set of at most t^15 vertices disjoint from the protected buffer. In the high case the x search can follow Q and has at least M remaining permitted neighbours at v. For a search using a prefix, its b vertices are accessible within 6R steps. Grow from these for at most R more steps. They stay in the ordinary radius-2R ball about their prefix origin, so the two prefix balls are disjoint whenever both are used. All candidates lie in S₀. Equation (4) now loses at most

    513(2R+1)² + t^15 + 5R + 1 < ψ(b)

from the initial 2ψ(q) bound, accounting for the cycle, the arbitrary deletion and Q. This leaves at least ψ(q) new neighbours while b ≤ q < M. Hence each protected root reaches M vertices within 7R+1 ≤ t² steps.

## 4. Assembly and scope

The cycle with region V(C) ∪ S₀ satisfies Definition 2.2. Its size is at most t²+2(2M+1)^(8R+1). As at the end of Ma's Section 6, multiplying by p gives at most exp(1000(log t)^5) for large t. We can therefore choose p disjoint regions by repeating the one-pass construction with W their union so far. Lemmas 2.3 and 2.4 now apply unchanged, giving all the stated even lengths. Since t is large, the interval contains a power of two. This proves the claim subject to the cited results.

The Math Harness replay of Slack.certificate in Lean 4.33.1 checks the integer shortcut implication, a scaled pruning budget implication and a coefficient inequality. It does not formalize the graph proof, asymptotic estimates or cited preprint. Run with assertions enabled.

    lean Slack.lean
    python3 checks.py

The checks include an example where a shorter route between two positions can exist under the numerical rule. The proof uses a quadratic separation bound, not an assumption that C is isometric.
