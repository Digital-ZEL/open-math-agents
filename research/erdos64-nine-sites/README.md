# Nine consecutive sites and the length-24 case

Digital-ZEL · 31 December 2026 UTC · Proposed partial reduction for [Erdős #64](https://www.erdosproblems.com/64)

A four-cycle from three copies of a whole piece in [#132](https://github.com/Digital-ZEL/open-math-agents/blob/fd19cbb41135eee7b33fe51f6f5eda5572c330ce/research/erdos64-three-copies/README.md) cannot be lifted to a large power modulo 48. Instead copy one **attachment** at a time. Among nine consecutive degree-two sites, at least one supplies a power of at least 16. Its two access paths can be used in opposite directions in different pieces.

## Claim and scope

Let G be a minimum-order counterexample among finite simple graphs of minimum degree at least three. Suppose G−v is connected and H is a 2-connected block of G−v of sufficiently large order n. As in #132, fix a ≥ 0 and an integer 1 ≤ k ≤ logᵃ(en). Assume external expansion x/k in H through half its order and at most k vertices in total in the components of (G−v)−H attached at each vertex of H. Set R = ceil(log^(2a+14)(en)) and assume the maximum degree Δ in H satisfies Δ R^190 ≤ n.

Use the simple 3-connected core K of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md). Each core edge xy has a piece consisting of its endpoints and the corresponding maximal small side, if any, with boundary x,y. The edge offers each simple x–y path length in its piece. Let L be the lengths offered on a matching of at least Δ R^180 core edges and g their gcd. Suppose

* every edge offers a multiple of g,
* g = m u for m in {4,8,16} and u odd, u ≥ 3,
* the multiplicative order of 2 modulo u is at most (log₂ n)/4.

Call an edge clean if all offered lengths belong to L. **Claim.** There is no matching of at least Δ R^180 clean edges each admitting a path in its piece between its ends with m+1 consecutive internal vertices of degree two in H.

In particular this rules out a uniform 24-edge subdivision of a simple 3-connected graph as H under these hypotheses. It also applies to uniform lengths 12, 40 and 48. For a uniform subdivision the original branch vertices are the core, as in #132. The matching bound n/(8k) of #129 suffices. Section 4 gives a further consequence for nonuniform pieces.

The local argument in Section 1 is independent of the proposed asymptotic routing results. The global claim relies on #129, #132, [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md), [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md) and their proof inputs. These graph arguments require review.

## 1. Access at a single vertex and along a path

At a vertex z of degree two in H use the direct edge to v if present. Otherwise z has a neighbour in an attached component U by minimum degree. The component attaches only at z in G−v. Take U together with z,v and all edges internal to U or between U and those two vertices. Make three copies, identifying all copies of z and all copies of v. Drop v if isolated. This is simple since zv is absent. The shared vertices retained have degree at least three and each internal vertex keeps its full degree. Its order is at most 3k+2, smaller than that of G.

By minimality this graph contains a power-of-two cycle. A cycle inside one copy would occur in G. A crossing simple cycle must visit both common vertices and consist of two paths between them. Hence in the original attachment there are v–z paths of lengths b,b' ≥ 2 with B = b+b' a power of two. The paths in the original attachment may coincide. We do not require disjointness at one site.

Consider m+1 consecutive sites of degree two on a simple path in H. Suppose each is direct or supplies a pair with B ≤ m. At each direct site record {1}. At each other site record {b,b'}, dropping a length if a smaller allowed set is contained in this set. At m = 8 the complete reduced list is

    {1}, {2}, {4}, {3,5}.

Indeed 4 gives 2+2 and 8 gives 2+6, 3+5 or 4+4. At m = 4 use the first two sets. At m = 16 also allow {3,13}, {5,11}, {6,10}, {7,9}, {8}. Every recorded length is available at that site.

Entries x,y at distinct sites distance d apart on the path give a simple cycle of length x+y+d in G. The attachments have disjoint interiors, and the connecting segment is in H. Therefore no such sum can be a power of two. The following exhaustive recursion excludes all the proposed words.

    Begin with the empty word.
    Append each allowed set in turn.
    Reject if any earlier set at distance d supplies y
    and the new set supplies x with x+y+d a power of two.
    Recurse on every surviving extension.

| m | Surviving prefixes including empty | Maximum length |
|---|---:|---:|
| 4 | 7 | 4 |
| 8 | 61 | 8 |
| 16 | 14,082 | 16 |

Thus some nondirect site supplies B ≥ 2m. For m = 8 the two abstract words of length eight are eight copies of {4}, or the same word with positions three and six replaced by {1}. These show the boundary of this finite test only.

## 2. Choosing paths

Suppose the matching in the claim exists. For each edge orient an offered path of length w containing such a run, with endpoints x,y. Choose the site at distance i from x supplied by Section 1. Retain a submatching agreeing on w,i,b,b'. These data each have at most R possible values, leaving at least Δ R^176 edges. Select Δ R^175 of them and the indicated paths. For each w' in L also select Δ R^175 matching edges offering w', avoiding all previously chosen endpoints. Each original matching loses at most 2(R+1)Δ R^175 edges. Finish the subdivision J of K by choosing paths of lengths divisible by g elsewhere. The specified paths have w in L by cleanliness.

As in #129, J has order N ≥ n/(4k) and expansion parameter (k+1)(2k+2)+1. Every path between branch vertices in J has length divisible by g. Apply #132 Sections 2–3 starting at its prescribed matching selection, using the present access matching. The target B is now b+b'. Since B ≥ 2m and is a power of two it is divisible by the 2-part of 2g. Increase its exponent in steps of the order modulo u to obtain a power P congruent to B modulo 2g in [R^210,n^(1/2)], as B ≤ 2(k+1) and the first crossing is at most R^210 n^(1/4).

## 3. Opposite directions cancel the site position

For clarity we specify the change to #132. Use three disjoint starting regions with identical cycle length l and common partner index j, with x at 0, y at w and w < j < l. Both l and j are multiples of g. Use the arms from those partners to the end tree as there, including the spare pair of this pattern on each arm. The median of the three arms in their connecting tree is a branch vertex. Two of the three legs agree in parity after division by g, so their combined length c is divisible by 2g.

In the first starting region go from v to the chosen site in b edges, then i steps to x and l−j steps to the partner. In the second use b' edges to its own site, then w−i steps to y and j−w steps to its partner. Each final arc avoids the open thread. The outside accesses are disjoint except at v, and no other routing enters either reserved region. Using the signed change 2j−l from the spare pair on one selected arm gives the length

    b+i+(l−j) + c + b'+(w−i)+(j−w) + (2j−l)
      = B+c+2j ≡ P (mod 2g).

Both accesses now use different attachments even when the local b,b' were equal. Their added length before the signed change is B+l. Including the tree distance and signed change, the correction to the two arm lengths is between −R⁴ and 8R⁴ as in #132. The arm threshold P/2−20R⁴ therefore leaves a deficit between 18R⁴ and 41R⁴. Its quotient by 2g is between R² and R⁵. The normalized lengths w'/g have gcd one and maximum at most R. Use a shortest residue path modulo their minimum, of weight below R², then copies of that minimum. The R⁵ independent pairs per length on one selected arm suffice to fill the deficit, a contradiction.

For g = 24 the target B is at least 16. All powers from 16 onward alternate between 16 and 32 modulo 48, so the earlier residue-four obstruction disappears.

## 4. Equal parallel paths as the remaining local case

All but fewer than Δ R^180 edges of any matching of clean edges must lack the indicated run. We show that each such edge has **two distinct parallel paths of equal length at most m+1** after suppressing degree-two interiors in its piece. Here suppression keeps x,y and assigns each resulting edge the length of its original path.

The piece with xy added is 2-connected since paths after any single deletion in H can shortcut outside excursions. Thus suppression creates no loop, and adjoining xy still gives 2-connectivity when there are at least three retained vertices. Each suppressed edge belongs to an x–y path: use an st-order with x first and y last and extend the oriented edge in both directions. This also holds with only the two poles. Every weight is therefore ≤ m+1, since a longer edge would give the run. Parallel edges have equal weights since substituting them changes the path length by a multiple of g and g ≥ 3m.

If there are no parallels, a single x–y edge alone is too short. Otherwise take a longest directed x–y path in number of edges. The first internal vertex has indegree one and the last has outdegree one, since a directed detour between consecutive vertices would lengthen the path. All internal degrees are at least three. At the first internal vertex of indegree at least two its predecessor is internal and has outdegree at least two. Call this consecutive pair r,s and its edge weight t.

Take directed prefixes to r,s and suffixes from r,s avoiding rs, of lengths p,q and f,h respectively. The prefix to s cannot meet the suffix from r, as that would give a directed detour. Other disjointness follows from the order. Hence p+f, q+h, p+t+h and q+t+f are x–y path lengths, the last using rs backwards. Subtract the sum of the first two from the sum of the last two to obtain g dividing 2t. But t ≤ m+1 and 2(m+1) < 3m ≤ g, impossible.

In particular for g = 24 the parallel lengths are at most nine. Lengths one, two, four and eight are excluded by simplicity or a power cycle. This leaves 3, 5, 6, 7 and 9. This conclusion is about the original pieces before any repeated deletions.

## Verification and limits

Run lean NineSites.lean and python3 checks.py. Lean checks the five- and nine-site exclusions by kernel reduction, plus existence at eight. The seventeen-site check is Python only. Python independently enumerates all words of lengths eight and nine, checks the prefix table and tests the opposite-direction arithmetic. No graph construction is certified by Lean. The remaining parallel paths, exceptional edges with no multiple of g, larger 2-parts, high degree concentration and weak expansion are unresolved.
