# A congruence obstruction for two moving-row patterns and an exact construction

Use the numbering of the eight patterns in cube-helix. Write q=m+f and T=3q−d. Each six-cycle with vertices v contributes those six labels and the six labels T+vⱼ+vⱼ₊₁. The target is the integer interval [0,12q).

**Theorem.** For either pattern 7 or 8, take fixed integer intercepts, one moving row indexed by 0 ≤ i < m, and fixed nonnegative f. If the unused labels can be partitioned into f more six-cycles for arbitrarily large m, then d ≡ 1 modulo 3. The additional cycles need not depend affinely on m. This rules out both patterns at d=54 in the stated setting.

The congruence occurs in an actual construction. Pattern 8 gives a full cover at d=1 for every q ≥ 1, using just one fixed cycle. This is an alternative construction for a previously covered offset. We do not assert sufficiency for every d ≡ 1.

## Proof of necessity

Normalize the pattern by reversing i or cyclically relabeling or reflecting the six vertices. Write the moving vertices as aⱼm+bⱼ+sⱼi, where

    a = (0,3,6,0,3,6) or (0,3,6,3,0,6)
    s = (3,3,−6,3,3,−6).

Both a and s are coordinatewise multiples of three. Put B = sum bⱼ. Over the interior of the scaled interval (0,3) there are two step-three vertex progressions and the two step-six vertex progressions. The step-three progressions must use two distinct residues modulo three. Both step-six progressions use the third residue. Otherwise two progressions overlap in a common residue for a length growing with m, forcing a repeated label. The same argument applies to (3,6) with the other pair of step-three progressions. Combining the two triples of residues, using one step-six progression in each, gives B ≡ 0 modulo three.

Every residual label is within a bounded distance of a multiple of 3m. Indeed every endpoint of the twelve moving progressions is 3jm+O(1) for some integer j, including the endpoints of the edge progressions. Away from bounded neighborhoods of these endpoints and the target boundaries, each strip between consecutive multiples of 3m has a constant set of active progressions. Their steps have absolute value three or six. If a residue modulo six were absent, the strip would have an unbounded number of missing labels, whereas exactly 12f labels are missing.

Let V be the sum of all vertex labels. Summing the 12q labels gives

    3V + 6qT = 6q(12q−1), so V = 18q² + (2d−2)q.

The moving vertices sum to 18m²+Bm since the six steps sum to zero. Thus the remaining vertices sum to

    (36f+2d−2−B)m + 18f² + (2d−2)f.

This is within O(1) of a multiple of 3m, because there are just 6f remaining vertices. A fixed integer coefficient of m must therefore be divisible by three. As B is divisible by three, this forces d ≡ 1.

## A finite exclusion for the centered examples

For the particular centered patterns of cube-helix with d=54 and f=120, completion is impossible at **every q ≥ 416**, including q=676 (side 52, start 1974). Write each remaining label as 3qj+c. The following counts use −413 ≤ c ≤ 365.

| Pattern | j=0 | j=1 | j=2 | j=3 | j=4 | Sum of j |
|---|---:|---:|---:|---:|---:|---:|
| 7 | 242 | 241 | 427 | 241 | 289 | 2974 |
| 8 | 243 | 239 | 430 | 237 | 291 | 2974 |

The program recovers the list of (j,c) at q=676, then proves the same list works symbolically. For each progression take its multiplicity at x minus its multiplicity at x−6. For a step p dividing six this leaves the first 6/p labels with positive signs and the 6/p labels just past the end with negative signs, allowing cancellation for short progressions. Add the proposed residual list and subtract the target. Every coefficient of every affine form in q vanishes. The original multiplicity difference is finitely supported and six-periodic, hence zero.

An edge e=T+u+v would require 3q(jₑ−1−jᵤ−jᵥ)=cᵤ+cᵥ−54−cₑ. The right side has absolute value at most 1245, strictly below 3q. Therefore jₑ=1+jᵤ+jᵥ. Summing the heights of all vertices and edges gives three times the sum of vertex heights plus 720, a multiple of three. But 2974 has remainder one. At q=415 the strict bound fails, so the check abstains. This is not a feasibility claim there.

## A construction in the allowed residue

For m=q−1 take T=3m+2. Use the single row

    (0, 1, 3m+6, 6m+2, 3m+4, 6m+5)

and for 0 ≤ i < m take

    (3+3i, 3m+7+3i, 6m−4−6i, 3m+9+3i, 4+3i, 6m−1−6i).

Loom.lean proves NumberCube.Half.stripeCover by splitting the target labels into their three residue classes and finding a row for each. It imports HalfFifteen from the parent research series. The two exclusions above are written proofs with finite checks. Only the positive construction is formalized.

Run python3 verify.py with assertions enabled for the symbolic checks, 259 direct covers, the boundary controls and all 46,656 intercept residue assignments per pattern. The 384 assignments passing the vertex requirement for each pattern all have B divisible by three.

Other moving patterns, changing intercepts and general cube constructions remain outside this exclusion. The fixed interval in MO 162476 is a separate question.
