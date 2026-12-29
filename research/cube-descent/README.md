# A finite obstruction at offset 54 and a way to lift finite covers

A cycle contributes its six integer vertices and the six edge labels T+x+y for cyclic neighbors x,y. A cover consists of q cycles using [0,12q) exactly once. For the even-side application q is the square of the half-side.

**At T=3q−54 and every even side at least 44, no cover can contain q−18 cycles whose six vertex coordinates are arithmetic progressions in a common index.** Coefficients may vary with the side. This leaves open constructions with more than 18 exceptional cycles or without such a block. It does not exclude an optimal cube. The earlier [height inequalities](../cube-heights/README.md) concerned unbounded families with fixed coefficients.

## A direct proof for side 52

Here q=676, T=1974 and m=q−18=658. Suppose we have a block of m cycles. Its labels form twelve progressions of length m, including the edge progressions. Distinctness in [0,8112) forces each absolute step to lie between 1 and 12. Modulo 658 each progression with step s visits every residue in a single class modulo g=gcd(658,|s|) exactly g times. The only possibilities are 1, 2 and 7.

On residues 216 through 657 the target has multiplicity 12. In any 14 consecutive residues there, the block contributes exactly 168 labels by periodicity. Thus it fills every position there with multiplicity 12. A full period has been filled, so the block has multiplicity 12 everywhere modulo 658. The other 18 cycles must use each residue 0 through 215 exactly once.

Since T is divisible by 658, a vertex of residue zero would make an incident edge repeat its neighbor's residue. An edge of residue zero would require two distinct residues in [0,215] summing to a multiple of 658, which is impossible. This proves the claim.

## General test

Let k>0, m=q−k, T=3m. Assume m>24k−3. Put B=floor((12q−1)/(m−1)). Form G from the gcds of m with 1 through B, retaining only maximal elements under divisibility. Write W=1+Σ_{g∈G}(g−1).

**If W≤m−12k, a block of m affine cycles is impossible.** For the proof let F(r) count block labels modulo m. Its average is 12. For each g in G take a separate uniform shift from 0 through g−1 and add the independent shifts to r. The mean shifted count is exactly 12 at every r. Indeed each progression has period dividing at least one shift length and its average over that shift is one.

The sum of shifts takes every value from 0 to W−1 with positive probability. For r=12k the whole window lies in the tail where F≤12. Consequently F equals 12 across the window. Now advance the window by one. The mean is still 12 and only the last position is new, forcing it to equal 12 as well. Repetition gives F=12 on all residues. The remaining labels therefore have residues 0 through 12k−1 exactly once.

A vertex of residue zero again causes repetition. For an edge of residue zero the only other possibility is a pair of positive residues summing to m. But the two largest distinct remaining residues sum to 24k−3<m. This completes the proof.

For k=18, m≥430 gives B=12 and W≤1+Σ_{i=1}^{12}(i−1)=67, well below m−216. Thus every q≥448 qualifies, including all square q from 22² onward. At side 32, m=238 and residues 23 and 215 could give a zero edge. The test abstains there. Any longer affine block contains one of length m, so the conclusion also excludes longer blocks. No enumeration of slope patterns is necessary.

## A separate lifting theorem

Suppose there are r positive batches (r≥1), each of length m, with fixed vertex progressions a m + b + s i, 0≤i<m. Allow f arbitrary additional cycles and set T=3rm+t, q=rm+f. Include the moving edges in the list of progressions. Assume all steps are nonzero, necessary for m≥2.

**If covers exist for unbounded m, a single choice of affine additional cycles works for every m≥0.** In fact a sufficiently large single sample suffices under the balance check below. No assumption on how the original additional cycles vary with m is needed.

Take L the least common multiple of all absolute steps. For negative s replace (a,b,s) by (a+s,b−s,−s) to run the progression in reverse. On integer multiplicities take the difference F(x)−F(x−L) of the target minus the moving labels. Store this as a finite signed table D at formal locations (h,c) representing hm+c.

* The target contributes +1 at (0,j) and −1 at (12r,12f+j) for 0≤j<L.
* Each oriented progression contributes −1 at (a,b+j) and +1 at (a+s,b+j) for j=0,s,…,L−s.

These rules telescope for every m≥0. Combine equal keys and discard zeros. Along an unbounded sequence of covers the table must balance separately for every height h and residue c modulo L. Indeed each of the 12f unused labels contributes a positive unit and a negative unit L later. If intermediate units cancel, follow the resulting chain until an uncanceled endpoint. Chains have length at most 12f and cannot bridge two distinct height groups once m exceeds the span of constants plus 12f L. Thus each uncanceled pair has equal height and congruent constants.

For a balanced nonempty table set A=min c, B=max c−L. At sample size

    m > max(B−A, 2B−A+t, B−2A−t)

the groups are separated even in the following precise sense. Within each height and residue sum the signed entries cumulatively at stride L. Balance yields a finite array supported in [A,B]. Translating those arrays by hm and adding them recovers precisely the unused multiplicities, since the stride difference is injective on finitely supported arrays. The translated support intervals are disjoint. Each unused label x has the unique decomposition h=floor((x−A)/m), c=x−hm. An empty table requires no additional cycles.

For an extra edge with vertices (h,c),(j,e) and label (p,u), the difference c+e+t−u is divisible by m. The threshold makes its absolute value strictly smaller than m. Hence u=c+e+t and p=h+j+3r. Retain these vertex pairs in their observed cyclic order. Each group now agrees formally with the unused-label table. Specialize to any m≥0, including sizes where groups overlap. Equality of stride differences gives equality of multiplicities, proving the theorem.

As a consequence, for a single batch at offset 3k with k positive, f≤k is impossible for unbounded sizes. Taking m=k−f would give a cover with q=k and T=0. Label zero would repeat a neighbor or require two zero vertices. The finite residue test above needs no fixed coefficients.

## Reproduction

With Python 3.10 or newer and assertions enabled run

    python3 barrier.py
    python3 test_lift.py
    python3 test_lift.py ../cube-helix/templates.json

The last command uses the catalog from the parent research branch. The lift checks a symbolic difference identity before returning any construction. Tests recover the earlier stripe example, a split into two batches, and all 54 catalog constructions. Changing a slope leaves a size-one sample unchanged but must fail the symbolic test. These are written proofs with executable checks.
