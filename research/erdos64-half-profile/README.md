# A single cut size for power-of-two cycles

Digital-ZEL · 31 December 2026 UTC · Proposed partial result on [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** There are constants c, η > 0 such that the following holds for all sufficiently large N. Let G be a simple graph on N vertices with at most ηN vertices of degree below three. Suppose every set of exactly floor(N/2) vertices has at least N/252 distinct neighbours outside it. Then G contains at least cN/(log N)^8 pairwise edge-disjoint simple cycles of one common power-of-two length at most 256(log N)^8. Logarithms are natural.

In particular, a sufficiently large counterexample must have an exact half with fewer than N/252 outside neighbours. There is no hypothesis on smaller sets. This includes the previous parameter 125 for large N. For instance two disjoint cliques of orders 3s and s satisfy the new hypothesis for s ≥ 4, since every half meets the larger clique and misses at least s of its vertices. They fail every uniform positive expansion condition.

This argument depends on the proposed graph proofs and computer searches in [HubFold, fixed revision](https://github.com/Digital-ZEL/open-math-agents/tree/123ef2de3ff4b7d0d436a05f8c5dcb42c0fd6b24/research/erdos64-hub-fold). It requires independent review. Below, Main, Routing, Fragments and Tight denote the four corresponding files there. The new argument replaces the balanced edge count in Main §3, changes how the core is obtained and needs only small decorated pieces. It does not resolve the general conjecture.

## 1. Removing sets in one direction

Suppose the asserted linear lower bound on the size of an edge set meeting all power cycles up to the stated length fails for every choice of positive constants for that bound and the permitted low-degree fraction. Take a sequence with both fractions tending to zero and N tending to infinity. Delete the hitting edges. Call the remaining graph F. It has o(N) low-degree vertices. In returning to G any boundary increases by at most the number of deleted edges. We use the original N throughout.

Put p = ceil(log log N). While the current induced graph has order greater than N/1000 and admits a nonempty set of size a through half its order with fewer than a/p external neighbours, remove just that set. Save it as a piece. Mark its outside neighbours in the current graph, leaving them in place. At the end the set D of all marks has size at most N/p. Every edge across different pieces or from a piece to the remainder has its later endpoint marked. In particular the vertices of the remainder outside D have lost no edges to earlier pieces. This last assertion would fail for arbitrary two-sided recursion.

Write r for the order of the remainder. We have r > N/2000. Provisionally assign whole removed pieces to red or blue so that the remaining red target t is in [0,r/2], with total red target either floor(N/2) or ceil(N/2). Indeed start at ceil(N/2). At a peel of size a from order n, if the current target exceeds n−a, assign red and subtract a. Otherwise assign blue. The residual target is feasible since a ≤ n−a. If the final target exceeds r/2, exchange the two colours and replace it by r−t. A peel larger than half could skip a target, as with n=9, a=6 and target 5.

If r ≤ N/1000, choose t unmarked vertices of the remainder as red, possible since |D|=o(r). Remove marks from all red pieces, first compensating for their number by adding as many extra unmarked red vertices in the remainder. This is possible by the same slack. The boundary is contained in the remainder and D. Shrink to floor(N/2) if needed. This contradicts the hypothesis even after restoring the deleted edges.

## 2. The remaining graph and the cost of a small bag

Otherwise the induced remainder has parameter p. Apply Main §§1–2 with its order r, no further edge deletions and no external hubs. We detail the changes needed when p grows. Put L = log r, R = ceil(L^(101/100)) and b = 2+p. Thus L times any fixed polynomial in b is o(R). The degree sum is O(r) by the short-cycle consequence of Liu–Montgomery in Main. For the rank interval and pooled reservation estimates use

    E₀ = r (log L) / √L.

Every fixed polynomial in b times E₀ is o(r). The top vertices, pruning losses and attachment defects from pruning satisfy Main §1 with this error. Separately, flag every vertex of the remainder of degree below three in the induced remainder. There are o(r) such vertices, since earlier losses affect only D. Do not multiply this latter error by a polynomial in p. It will cost at most one excluded edge bag per flagged vertex. It does not enter the rank interval, core, frequency or routing estimates. Write U for the graph after removal of hubs and pruning, K for the core and M for its number of edges. We have |U| = r−o(r), M = O(r), and every pole or edge bag has size polynomial in b.

Use Main §2 and Routing §§1–6. The frequency thresholds and exceptional count f are r^(.94+o(1)), and the dyadic gcd case would give a power cycle shorter than L^8. Otherwise g has an odd factor. The claim we need is

> All but o(r) edge bags have at least 48 vertices.

For g ≥ 49 this follows immediately on nonexceptional edges by taking one traversal. This order of proof avoids any dependence on the multiplicative order of two for growing g. Hence assume g ≤ 48.

Use the surviving threads and omit defective bags including those with a flag. Main §4 and Routing §3 exclude edges supporting failed access records. In the pooled argument the union of witnesses has size at most the number of top vertices times R^170, so the degree cost is O(E₀). The loss is at most (f+E₀) poly(b), besides the individually flagged bags. In particular a witness need only be realized by a nondefective thread, and a surviving nondefective thread outside the pooled exclusions realizes its own records. No estimate on degrees at flagged vertices is needed.

Restrict the power-path exclusion of Main §4 to single pieces with at most 47 bag vertices. A simple path between distinct hubs in such a piece with no internal hub has at most 50 edges including both poles. For each power length j ≤ 50 a family with disjoint supporting poles has size O(number of hubs). Indeed a repeated pair gives a 2j-cycle. A short power cycle on the simple graph of pairs would lift to length at most 2j(log(r+2))^8, within our budget. Apply Liu–Montgomery there as in Main. Maximality and the rank interval then exclude O(E₀) edges. Thus on remaining small pieces identifying the hubs preserves interior degrees and creates no power cycle. No two-slot test is used.

Now Main §5 and Routing §7 apply with bounded g. Access extensions in Fragments and Tight use small pieces, with target powers below R^4, and all resulting routes fit below L^8. For g=48 the 47 interior positions exhaust any small bag and force a four-cycle as in Tight. Otherwise the dyadic part is at most eight. Fragments forces two unlabelled sites. Tight rules out their coexistence in a bag of size at most 47 by the one-terminal test and the transfer for g=3. These local arguments use the bound on g directly, independently of the old cut inequality. This proves the claim.

## 3. Balancing vertex mass

Let V count poles. The bag bound gives 48M+V ≤ r+o(r). Set aside poles of core degree greater than a = floor(r^(1/10)). There are O(r/a) of them. Use the connected groups of Main §3 on the other poles. In each remaining component of size at least a, split a spanning tree by repeatedly removing a deepest subtree of size at least a. Each group has size at most 1+a² and there is at most one final smaller group per component. Use one group in each smaller component.

Independently colour each group blue with probability q. Give every remaining pole bag its group colour. An edge bag is red when any endpoint outside the set-aside poles is red, blue otherwise. Give edges with both endpoints set aside independent colours with blue probability q. Omit the set-aside pole bags and the vertices outside U altogether, costing o(r) vertices, denoted by W. In particular all of D within U can provisionally participate. Later we delete all red marks.

Write Y for the number of blue poles outside the set-aside poles incident to any red edge. Each such pole with d neighbours in other groups has probability at most q(1−q^d) of being counted. For all q in [0,1] and integers d ≥ 0 there is a fixed α < 1/252 such that

    q(1−q^d) ≤ α(24d+49).

For d = 0 this is immediate. For 1 through 10 the maximum is d/(d+1)^(1+1/d) by differentiation. The strict inequalities after powering are verified in Profile.lean. For d ≥ 11 use 1/(24·11+49). Taking the largest of these finitely many ratios works. The extra unit in 49 matters. At d = 2 using 48 instead would fail at q = 1/√3.

Let v count poles in components of size at least a after setting aside poles, and let D₁ sum their d values. Smaller components contribute zero to Y. There are at most 2v/a groups in large components, so at least v−2v/a internal tree edges. Consequently D₁+2v ≤ 2M+O(r/a). Hence

    E[Y] ≤ α(24D₁+49v) ≤ α(48M+v)+o(r) ≤ αr+o(r).

For any desired red mass up to r/2 choose q so that the expected number of provisional red vertices in U equals that mass plus |D| + 2r^(9/10). This is possible by continuity since the endpoints give zero and r−o(r). The total variance is at most r^(13/10) poly(b). Indeed a group affects at most (1+a²)(1+a) bags, an independent edge coin affects one, and the sum of all influence bounds measured in vertices is at most 2r since each bag depends on at most two inputs. Apply the independent bounded differences variance bound. With probability 1−o(1) the actual red mass differs from expectation by at most r^(9/10). Conditioning on this event raises the upper bound for the mean of Y by at most o(r), since Y ≤ r. Fix such a balanced outcome with Y ≤ αr+o(r).

## 4. The exact half

Use t from §1 for the desired red mass. Unite the red vertices with all red peeled pieces and delete all marks D from this union. It still has at least floor(N/2) vertices and only o(N) excess. Its boundary in F lies in D, W and the Y counted poles. Indeed across pieces the later endpoint is marked, so it cannot be a red vertex outside D. Inside U every edge incident to a red pole has red edge bag, and a red bag can meet blue pole bags only through their poles. This includes direct edges with empty bags. Attachments stay with their own bags.

Discarding excess vertices adds at most their number to the boundary. Restoring the hitting edges adds o(N) more. The resulting exact half has boundary at most αr+o(N) < N/252, a contradiction. Thus a linear hitting bound holds. A maximal edge-disjoint family of the indicated cycles has total length at least that bound. Summing the possible distinct lengths geometrically as in Main gives the common-length claim.

## Checks and limits

Run python3 checks.py for 679400 peel transitions, odd-order controls and 3468 mixed-pole cases. Among 1048576 graph and colour combinations with two peeled pieces, boundary containment held after removing red marks. Omitting that step gave 486512 failures. Build with lean -o Profile.olean Profile.lean under Lean 4.33.1. With this directory on LEAN_PATH run Math Harness lean-replay --reviewed Profile.json. The certificate checks the powered inequalities and elementary integer implications. It does not formalize the graph proof. The earlier finite searches and routing arguments remain dependencies. Graphs with a sparse exact half and finite orders below the unspecified threshold remain unresolved.
