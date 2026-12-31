# Longer exact intervals by reserving the three path ends first

Digital-ZEL · 31 December 2026 · Proposed extension of [#114](https://github.com/Digital-ZEL/open-math-agents/pull/114) for [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Fix a ≥ 0. Let G be a sufficiently large simple 2-vertex-connected graph on n vertices of minimum degree at least three and maximum degree Δ. Suppose every set of size x through n/2 has at least x/k external neighbours, where k is a positive integer at most logᵃ(en). Write

    R = ceil(log^(a+10)(en)),    D = ceil(1000 k log(en)).

Use natural logarithms. Suppose Δ² R^180 ≤ n. Then every even integer P in

    R^200 ≤ P ≤ n / (10^10 k³ D)

is the length of a simple cycle in G.

Thus, for example, every fixed maximum degree bound n^(1/2−ε) with ε > 0 permits the same upper endpoint, of order n/(k⁴ log(en)). The earlier upper endpoint n/(Δ² R^200) paid for finding new local choices after long paths had already been used. Here the degree condition enters only before those paths are built. The claim depends on the local construction in the [fixed version of #114, Sections 1–3](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md), still under review. We give the changed estimates and all of the new assembly below.

## 1. Build all three beginnings

Use the pruning and distance facts in Section 1 of the linked note. A graph of parameter h has external expansion x/h through half its order. Deleting t ≤ N/(100h) vertices from such a graph of order N and pruning leaves an induced graph with parameter 4h and loss at most 3ht including the deletions. For h ≤ 64k, any two remaining sets of size at least max(1,2hf) after f forbidden vertices have distance at most D, by growing each past half the original order. Breadth-first prefixes in unpunctured graphs of these parameters have trees of diameter at most 2D.

In Sections 2–3 of the linked note start with H = G. For any W of size at most R^165 prune after deleting W. Use the weaker parameter h = 256k there. Total loss is at most R^167, so replace e throughout by Δ R^167. The central block still loses at most he = o(n) additional vertices. The marked count O(he) is smaller than n/(2Δ R^5) since Δ² R^180 ≤ n and h ≤ R². This is the comparison needed to find a short cycle closure avoiding the marks. All other local estimates are unchanged.

Recall precisely the output used here. Take R^20 candidates successively, adding at most R^121 vertices per candidate to W, including both roles. Each has a region A of size at most R³, two possible roles and one of fewer than R^14 patterns. Two distinct candidates of a common pattern taken in respective roles support two terminal path choices whose combined length can increase by two. Each terminal has an edge to an outside root called a port. In a selected role each port has its own reservation, disjoint from all other selected reservations and regions. It contains a protected set of size ≤ R^51 including the port, its path to a prefix of size R^50 and that prefix. The path and travel across the prefix cost less than R^21 steps together. Inside the reservation the prefix supports the Section 3 mass distribution from one unit per prefix vertex to total mass between 2M and 3M for M = R^100 in fewer than R^8 steps with capacity one per vertex per layer. Even after R^30 deletions outside the protection it reaches at least M vertices.

Since D < R², take 60D candidates of one pattern, forming three chains of 10D pairs each. Choose base paths. Take a connected breadth-first prefix S of size R^70 in G pruned after deleting all selected reservations and regions, with tree diameter ≤ 2D. Join successive facing ports of each chain and join its first port to S. Keep the last port of each chain free. For each join forbid all regions, earlier join vertices outside S and the protections of all uninvolved ports. For an internal join forbid S too. Fewer than R^72 vertices are forbidden in total. Inside a participating reservation only earlier joins can interfere, on fewer than R^30 vertices outside its protection. Grow from the M reachable vertices at each participating port, using the distance fact in G, or connect to S using R^70 ≥ 2k R^60 when S is the destination and fewer than R^60 vertices are forbidden. Use shortest allowed joins so each has length below R^23 and a join to S touches S only at its end. This verifies the earlier-join bound inductively. The three simple beginnings have total length below R^28. Free ports still have intact protection.

## 2. Keeping access while selecting large sets

Set b = 128kP and m = 8kb. We will choose a common end tree T of size m and three connected sets X₁,X₂,X₃ of size b. Each Xᵢ will receive one free port via a short join. The obstacle is that even a connected set of size b might cut off the next port.

For each free port fix its fractional distribution inside its reservation as above. **Continue** from the resulting mass in all of G, multiplying by 1+1/k per step and moving along closed neighbourhoods, with receiving capacity one. Stop at total mass at least n/8. This takes fewer than D−1 steps and finishes below or at n/4. For any subset of senders of size ≤ n/2 the closed neighbourhood has capacity at least the multiplied demand by expansion, and larger subsets have enough by the total mass bound. Fractional Hall gives each distribution. Choose rational flows, possible by integral flow after scaling. For each layer divide all masses by the total at that layer to obtain weights summing to one.

For a set U define its cost as the sum of its weights over the layers of the continuation, including its starting layer, and over the three ports. For any collection of disjoint sets the sum of costs is at most 3D. Thus among 100D disjoint alternatives one has cost ≤ 1/20. We can repeat this selection with fresh alternatives, using the same weights.

Here is the survival guarantee for any port still waiting. Suppose up to four chosen large sets avoid its reservation and each has cost at most 1/20. Also forbid the small sets as in the internal joins above, including S and all join vertices outside S, except for the participating port itself and its own protection, which must remain free. In particular regions are forbidden, while the edge to the terminal is used separately. Earlier joins including the new joins below still have fewer than R^30 vertices in total. Inside the initial reservation the loss of normalized mass is at most R^8 R^30 / R^50. During the continuation the additional loss from small sets is at most D R^72 / (2M). The large sets cost at most 4/20. These losses sum to less than 1/4.

Indeed propagate surviving mass along each original arc in the same proportions, dropping forbidden arrivals. Normalization cancels the multiplication, so the new loss is bounded by the original normalized weight on forbidden vertices in that layer. At the finish at least n/16 actual units survive and capacity is one. Thus the port reaches at least n/16 vertices in fewer than R^22 steps while respecting all these exclusions. No simultaneous disjoint flow is asserted. The distributions only witness access for one join at a time.

## 3. Select T, then X₁,X₂,X₃

For T construct 100D disjoint alternatives by pruning G afresh after excluding all selected reservations and regions, S, all earlier joins, already chosen large sets, and alternatives already built **in this selection**. Take a breadth-first prefix of the requested size each time. At most

    R^150 + (100D+4)m ≤ n/(100k)

vertices are excluded by the target bound and sufficiently large n. Each prefix has tree diameter ≤ 2D. Choose a low-cost alternative as in Section 2, releasing the others.

For each Xᵢ first define Gᵢ by pruning G after deleting the same exclusions **without** the trial alternatives, including T and all Xⱼ with j < i. It has parameter 4k and order ≥ .97n. For this selection build the 100D alternatives **inside Gᵢ**, pruning Gᵢ afresh after excluding earlier alternatives of this selection. Again choose an alternative of cost at most 1/20 and release the others. The extra deletion size is at most 100Db ≤ |Gᵢ|/(400k), and parameter 16k suffices for the tree bound. In particular Xᵢ lies in Gᵢ.

Join port i to Xᵢ avoiding the earlier large sets and small exclusions of Section 2. Before forbidding Xᵢ itself the port reaches at least n/16 vertices, some in Gᵢ. Within Gᵢ it can then reach Xᵢ in at most D additional steps since Gᵢ avoids all the exclusions. Use a shortest allowed join, so the first contact with Xᵢ is its endpoint. Its length is less than R^23. Later selections and joins avoid this join and all of Xᵢ. Thus each beginning now meets its own Xᵢ only at its tip and avoids the others. Travel inside the protected portion of its own reservation was permitted.

## 4. Extend in order 3, 2, 1

Work in Gᵢ for arm i, starting with X = Xᵢ. At this point X is still clean since all arms extended earlier avoided the still waiting sets. Their interiors during extension lay in graphs excluding those sets, and their final joins also avoid them as specified below. Gᵢ itself avoids T, S and every still waiting Xⱼ. It need not avoid the later-built beginnings or completed arms. Forbid as F all regions, all interior vertices already used by any arm and the free ports already incorporated into the paths, except the current tip. Keep S and T separate. We have |F| ≤ 3P since the three base arms will each have length below P/2 and the regions have total size below R^28.

While below L = P/2−10D, choose a new connected breadth-first prefix Y of size b in Gᵢ pruned after deleting F and X. This is allowed since 3P+b ≤ |Gᵢ|/(400k). Join X to Y by a shortest path in Gᵢ avoiding F, possible in at most D steps since b ≥ 2·4k·3P. Connect the tip to its departure in the tree of X. Only the new tip meets Y, simplicity is preserved, and the length increases by one to 3D. Release unused parts of X and repeat with Y. The short beginning was below L, so the first crossing lies in [L,L+3D].

Grow from the current X in Gᵢ avoiding F past half its order in at most ceil(16k log(en)) steps. Now work in G avoiding F, S and the at most two still waiting sets. At most 3P+R^70+2b vertices are forbidden. Since m ≥ 2k(3P+R^70+2b), the reached set connects to T within 2 ceil(4k log(en)) more steps. Thus a shortest allowed X–T path has length at most D. Connect its start inside X as before and stop at first contact with T. The base length is in [L,L+7D]. This also establishes the required avoidance for the next arm.

Close each pair by tree paths in S and T, allowing equal endpoints. The resulting cycles are simple and their lengths sum to an even number, since each arm and each used tree edge occurs twice. One cycle is even, between P−20D and P−2D. On one of its arms switch half the deficit in pairs, giving exactly P.

## Verification limits

This extension and its local input are proposed graph arguments. It leaves high degree concentration and weak expansion open. ReverseArms.certificate in Lean 4.33.1 checks the averaging step after clearing denominators, the surviving-mass implication and the final deficit arithmetic. Python tests check exact survival fractions on binary trees, including a cut destroying one source, and 100 reduced three-path constructions from free ports to T on 700 vertices. These use unpruned induced graphs and test the reverse order separately from the fractional selection and the local choices.

    lean ReverseArms.lean
    python3 checks.py
