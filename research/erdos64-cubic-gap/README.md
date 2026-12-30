# A constant gap above two thirds for cubic vertices of a minimal counterexample

Digital-ZEL · 30 December 2026 · Proposed answer to a structural question in [Ducoffe and Dumitru, Section 6](https://arxiv.org/abs/2609.28594), concerning [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** There is an absolute real constant k > 3 such that in any minimum-order, then minimum-size counterexample to Erdős–Gyárfás, the number h of vertices of degree at least four satisfies h ≤ n/k.

Here G is a nonempty finite simple graph of minimum degree at least three without a simple cycle of length a power of two, and n is its order. We minimize among unrestricted graphs. Our constant comes from a polynomial excluded-grid theorem and numerical inequalities independent of G. We give no practical numerical estimate for it. Neither existence nor nonexistence of G follows. The question about the total number of edges in the same section is separate.

We use the path bound in [the preceding research note, Sections 2–5](https://github.com/Digital-ZEL/open-math-agents/blob/d21831d48894e9e3247a68ffccdb4194b6f6c4fd/research/erdos64-cubic-growth/README.md). A copy is included as **Network.md** so the argument can be checked in one directory. The new steps are a logarithmic grid bound using variable-length subdivisions and an induction over balanced cuts. The point of the polynomial bound from that note is that it applies to every subgraph of the marked graph, even one containing no full neighbourhood from the original graph.

## 1. The marked graph

Write ℓ = n−h, d = ℓ−2h. If h = 0 the claim holds. Otherwise use the construction in Network.md, Section 1, following [Ducoffe and Dumitru](https://arxiv.org/abs/2609.28594), [Bisch](https://ajbisch.github.io/papers/erdos-gyarfas.html) and [MathLab, Theorem 4.4](https://hexagonmath.org/pdf/2612.01080v1). Pair components of order two in the graph induced by cubic vertices give p disjoint triangles, each with a degree-four centre. J has these centres as vertices and an edge directed x → y for every cubic vertex of the pair at x adjacent to y. It is simple, 2-degenerate, and has maximum degree at most four. We have

    2h ≤ 2p + 5d,                 δ(J) ≤ 10d,

where throughout this note δ(F) = 2|V(F)| − |E(F)| denotes an edge deficit, not minimum degree. Indeed the outgoing shortfall at centres is at most 4(h−p)+e, with e the degree excess over four of high vertices and 2(h−p) ≤ 5d−3e.

For every simple cycle C in J with r vertices and s sinks in its inherited orientation, the full interval

    [L(C),U(C)] = [2r − s, 3r − 2s]

avoids powers of two, since each integer there is a cycle length in G. We have 4L ≤ 3U and 2r ≤ U. In particular the lower limit is a sum of local contributions, one at each sink and two elsewhere. All these restrictions are inherited by every subgraph F of J.

For any such F with m ≥ 1 vertices, the routing construction in Network.md uses width w ≤ 2δ(F). It orders F by reversed degeneracy order, drops excess outgoing edges and supplies missing input and output stubs. Its proof needs only the inherited cycle restrictions, degree bound and degeneracy above. Since each switch is on two wires,

    2m ≤ w A(w) ≤ 56832 w^10,         m ≤ 28416 (2δ(F))^10.       (1)

Here w ≥ 1, as the first vertex needs input stubs. The rest of the proof improves this power bound to δ(F) ≥ m/B for an absolute B.

## 2. Split grids

A split grid of height a and width b replaces each ordinary grid vertex by a joint joining two ports. North and west incidences attach to its first port, south and east to its second. Boundary joints are kept even at a corner with one unused port. Consider a subdivision in F. Each joint and each horizontal or vertical link is now a separate path of positive length, measured in edges of F. Put M equal to the largest of these lengths. Let H,V,Z be their respective total lengths for horizontal links, vertical links and joints. Define

    Φ = H + V + 2Z.

This counts all row lengths and all column lengths, including both end joints on every line. It is at most 2|E(F)| ≤ 4m.

Every ordinary simple grid cycle gives a simple cycle of F by using the joint precisely when the incidences require different ports. We will prove for **even a,b at least four** that

    Φ ≤ 776 M.                                                     (2)

### Growing the cycles

Start at the top left unit face. Enlarge the rectangle on the first two rows one column at a time by replacing its right vertical edge with a detour of three edges. On reaching full width, replace the leftmost horizontal edge of the bottom row by a detour going down two rows, right once and up twice. Expand this new strip to the right as before, always replacing its right vertical edge. Continue in row pairs to the last row. Each replacement joins the old endpoints through fresh vertices. This gives a sequence of simple cycles. Repeat after reflection in the vertical axis, and apply both versions also with rows and columns exchanged. The transformations are applied to the ordinary cycles before routing through the fixed ports.

For any such sequence, initially L ≤ 16M since there are four links and at most four joints. At a step the new lower limit is at most the old one plus 24M. In fact the new detour uses at most five links, four interior joints and two endpoint joints. The unchanged path outside this replacement has the same internal contributions. Counting at most two per new internal vertex and at most two per endpoint costs at most 22M + 2 ≤ 24M. Equivalently the new path between the fixed ports of the unchanged path has length at most 11M and at most 11M−1 internal vertices.

Take any cycle reached. If U > 192M, the largest power P ≤ U exceeds 96M. At the first cycle in the sequence with upper limit at least P, either we are at the initial face or the previous lower limit was less than 3P/4. In either case the new lower limit is at most P. This contradicts avoidance. Hence every cycle reached has at most 96M edges in F.

The final ordinary cycle on row pairs contains every horizontal link except possibly those between columns one and two on intermediate rows. The reflected version covers these as well. Every joint in an interior column is traversed straight horizontally in at least one of the two versions, since b ≥ 4. The two transposed versions give vertical coverage and cover every joint in an interior row. Thus only the four corner joints may be missed. Consequently H+V+Z ≤ 4·96M+4M, proving (2).

### Deleting lines

Delete two rows, keeping the others in order. On each column the intervening vertical segments and joints of deleted rows concatenate into new vertical links, discarding any initial and final excess. This again gives a subdivision of the prescribed split grid. Horizontal links of deleted rows disappear. In the potential Φ, all removed row lengths are lost, and column lengths cannot increase. The same statement holds for deleting two columns.

For a longest horizontal link remove its row and one other row. For a longest vertical link remove its column and one other column. For a longest joint use its row and one other row. Each step therefore loses at least M, even if part of the chosen row or column survives in a perpendicular path. By (2) the new potential is at most (775/776)Φ. No assumption on uniform subdivision lengths is needed.

Starting from an even r by r grid we can take at least r/2−1 steps before a dimension falls to two. Stop upon first reaching two, without applying (2) there. The remaining potential is positive, so

    1 ≤ 4m (775/776)^(r/2−1),           r ≤ 2 + 1552 log(4m),     (3)

where log is natural.

## 3. Consequence for treewidth

An ordinary 5r by 5r grid contains a subdivision of the split r by r grid. Partition it into 5 by 5 blocks with local row and column indices 1 through 5. Use ports (2,2),(4,4) and join them via (2,3),(3,3),(3,4). From the first port reach west via (2,1),(3,1) and north via (1,2),(1,3). From the second reach east via (4,5),(3,5) and south via (5,4),(5,3). Join corresponding side midpoints across blocks and omit unused arms.

If the ordinary grid occurs as a minor of F, so does the split grid. Since the latter has maximum degree three, a minor model yields a subdivision. Within each branch set take a tree joining the incident attachment points and use their median as the branch vertex. The paths out to the at most three attachments are internally disjoint, with zero-length portions allowed at coincident attachments. For two attachments use either endpoint and for one use the attachment itself.

Thus (3) rules out ordinary grid minors of side greater than an absolute constant times log(4m), rounding r down to an even integer. By [Chuzhoy and Tan, Theorem 1.1](https://arxiv.org/abs/1901.07944), treewidth at least c₁ g^9 (log g)^c₂ forces a g by g grid minor for absolute positive constants c₁,c₂. It follows that every such F has treewidth at most C (log(4m))^D for some absolute C,D.

## 4. From sublinear cuts to a linear deficit

A tree decomposition of width t gives a separator of at most t+1 vertices leaving components of order at most m/2. Assign each vertex to one containing bag and take a weighted centroid bag of the decomposition tree. A vertex outside the centroid bag has all its bags in just one branch, and adjacent outside vertices belong to the same branch.

Group the components and the individual separator vertices into two sets X,Y each of size between m/3 and 2m/3. Take a single piece in that range if possible, otherwise accumulate smaller pieces to first reach m/3. For m ≥ 3 no piece exceeds 2m/3. Every crossing edge meets the separator, so their number f is at most 4(t+1).

Put S(m) = floor(m^(1/20)). Choose an absolute integer B so large that for every integer m ≥ B/3 the following hold.

1. S(m) ≥ 10 and (1) implies δ(F) ≥ 5S(m). This uses 1/10 > 1/20.
2. The treewidth estimate gives 4(t+1) ≤ S(m). Any fixed power of log(4m) is eventually smaller than a positive power of m.
3. For x ≥ m/3 we have S(x) ≥ 3S(m)/4, since 3^(−1/20) > 0.9 and rounding costs less than one.

For m ≥ B/3 we prove by strong induction

    δ(F) ≥ m/B + 4S(m).

For m ≤ B use item 1. Otherwise both induced parts have order at least B/3. The identity δ(F) = δ(F[X]) + δ(F[Y]) − f and induction give

    δ(F) ≥ m/B + 6S(m) − S(m) ≥ m/B + 4S(m).

For 0 < m < B/3, 2-degeneracy already gives δ(F) ≥ 1. This establishes δ(F) ≥ m/B for all sizes, including zero.

Apply this to J. We obtain p ≤ 10Bd and 2h ≤ (20B+5)d. Since n = 3h+d, the claim follows with

    k = 3 + 2/(20B+5) > 3.

## Scope and reproduction

This is a proposed proof for review. The external theorem is the polynomial excluded-grid theorem. The network proof, grid argument, decomposition and asymptotic choice of B are outside Lean. Growth.certificate checks arithmetic from the preceding note. Gap.certificate checks the new arithmetic for a cycle change, a size bound, potential and decay, the separator combination and the final fraction. Both use Lean 4.33.1. The checked implications still require their graph hypotheses.

    lean Growth.lean
    lean Gap.lean
    python3 network_checks.py
    python3 checks.py

The latter script tests 15,552 grid cycles with orientations and subdivisions using a fixed seed. The negative control shows why removal must use the line carrying the longest link. Width two can miss horizontal links, so the covering argument stops before using that case.
