# How many extra cycles can a single moving row save?

Write q=m+f and T=3q−d. A cycle with six vertices v contributes the six integers v_j and the six integers T+v_j+v_{j+1}, cyclically. We require each integer in [0,12q) exactly once. Consider m cycles with vertices a_j m + b_j + s_j i for 0 ≤ i < m, with fixed integer coefficients. Allow f additional cycles chosen arbitrarily for each m. Fix f and d nonnegative integers.

**Theorem.** If such covers exist for unbounded m, then d+1/2 ≤ Kf with K as follows. The numbering and the classification of the moving rows are from [cube-helix](../cube-helix/README.md). The certificates contain the actual (a,s) lists, so the individual bounds can also be used independently of completeness of that classification.

| Pattern | K | Minimum f required by the inequality at d=54 |
|---|---:|---:|
| 1, 2 | 6 | 10 |
| 3 | 4 | 14 |
| 4 | 54/17 | 18 |
| 5 | 21/5 | 13 |
| 6 | 30/7 | 13 |
| 7 | 6 | 10 |
| 8 | 9 | 7 |

The last two patterns are independently excluded at 54 by [the congruence argument](../cube-loom/README.md). In particular no template in this class with nine or fewer extra cycles reaches 54. The 54 earlier templates for d=0 through 53 all use patterns 3 and 4. The result does not settle a single finite length or construct a cover at 54.

## Recovering the missing labels by their limiting heights

Put D=d+1/2 and center the vertex intercepts by c_j=b_j+(1−s_j)/2. Write a progression as (a,s,c) when its terms are am+b+si with c=b+(1−s)/2. Each adjacent pair contributes the progression

    (3+a_j+a_{j+1}, s_j+s_{j+1}, c_j+c_{j+1}+3f−D).

For any fixed polynomial P, the sum of P((label+1/2)/m) over a progression is

    m ∫₀¹ P(a+st) dt + (c/s) [P(a+s)−P(a)] + O(1/m).

Indeed expand about the m midpoints t=(i+1/2)/m. The shifted argument differs by c/m. Apply the midpoint rule to P and its derivative, then integrate the derivative. The bounded second derivative gives total Taylor error O(1/m). The full target sum with that convention is m ∫₀¹² P(t) dt + 12f P(12) + O(1/m).

Take a subsequence of covers on which all 12f remaining scaled labels converge, preserving their positions in the extra cycles. Compactness permits this. The leading integral terms cancel since the remainder is bounded. Therefore the limiting sum of P on the remaining labels is the pairing of P with the following vector H on heights 0 through 12, where e_i denotes a unit vector.

    H = 12f e_12 + Σ_progressions (c/s)(e_a − e_{a+s}).

All endpoints in the table are integers in [0,12] and the steps are nonzero. Take P(x)=∏_{j=0}^{12}(x−j)². Its limiting sum is zero, so every remaining height is an integer. Interpolating at these 13 integers now shows H counts their multiplicities exactly. This argument permits arbitrary dependence of the extra cycles on m.

## Pair counts and the bound

Let t_ij count unordered neighboring vertex heights i,j in the extra cycles, with multiplicity. Both are nonnegative and i+j≤9 since the edge height is i+j+3. Each vertex belongs to two pairs, hence

    H = Σ_{0≤i≤j, i+j≤9} t_ij [(e_i+e_j)/2 + e_{i+j+3}].

For each pattern the rational vector w in certificates.json satisfies

    w_i+w_j+2w_{i+j+3} ≥ 0 for every allowed pair,
    w · H = Kf − D identically in the six c_j, f and D.

The first identity for H thus has nonnegative pairing with w by the second representation. This proves the theorem. For example, for pattern 4 at d=54, f=17 gives Kf=54, strictly below 54.5.

**Scope of sharpness.** Retain the two vector equations for H and allow real centered intercepts and nonnegative real pair counts, dropping all other conditions. Each certificate also supplies a solution with f=1, D=K (field b stores the centered intercepts). Scaling shows the constant is optimal in this relaxation. Actual cycles must obey additional arithmetic, adjacency and distinctness constraints.

## Reproduce

Run Python 3.10 or later with assertions enabled.

    python3 verify.py
    python3 verify.py ../cube-helix/templates.json

The first command checks every inequality, all eight coordinates of each linear identity, and all matching relaxation witnesses using exact fractions. It also tests two damaged certificates. The optional second command checks the actual heights of all 54 prior templates. Floating-point linear programming was used only to discover candidates. This is a written proof with exact computational certificates.
