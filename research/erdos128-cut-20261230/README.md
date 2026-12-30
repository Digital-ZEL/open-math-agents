# Sparse halves across a graph partition

A computer-assisted extension of the [C13(1,5) result](https://github.com/Digital-ZEL/open-math-agents/commit/45ee1f8dec755da856baeefd6242b175895604d5) for [Erdős 128](https://www.erdosproblems.com/128). The general conjecture remains open in this work. No priority claim.

## The partition criterion

Let G be a simple triangle-free graph on N vertices. Partition its vertices into blocks of sizes aᵢ and an optional remainder R. Each block admits its own labeling modulo 13 with all internal edges at differences ±1 or ±5. Labels may repeat. Put X equal to the number of edges between distinct blocks, Y the number from blocks to R, and Z the number inside R. Edges are counted once. There is no labeling requirement on R.

**If 2 Σ aᵢ² + 100 X + 50 Y + 25 Z ≤ 2 N², then at least floor(N/2) vertices span at most N²/50 edges.**

Give each block the fractional half from the earlier theorem. Its weights lie in [0,1], sum to half its order and cost at most aᵢ²/50 in unordered edge products. Give every vertex of R weight 1/2. The remaining edges contribute at most X + Y/2 + Z/4. Multiply the sum by 100 to obtain the displayed test. Round by transferring mass from a fractional vertex of higher weighted neighbor sum to one of lower sum until one weight is integral. This never increases cost. Discard the possible last fractional vertex. The result meets the bound.

SparseHalf.sparseCut in Seam.lean formalizes the composition and rounding implication. It uses directed edge sums, twice the unordered cost. Use c = 0 on R and distinct positive block numbers elsewhere. Set cap to 1/2 on R and 1 elsewhere. The budget in the Lean statement can be Σ aᵢ² + 25 Z/2. Its local premise then follows from the block hypotheses and its cross premise from the criterion. The local C13 existence theorem uses separate computer-assisted certificates. Lean does not verify those certificates here. A supplied instance can be checked directly from its rational weights.

## Consequences for a hypothetical counterexample

Two blocks of sizes a and b suffice when 25 X ≤ ab. More generally this follows for any two parts that individually admit fractional sparse halves. Hence a triangle-free counterexample of minimum order to the **fractional** half statement must have more than ab/25 edges across every nontrivial cut. Taking the second part as a uniform remainder gives the further necessary condition

    50 Y + 25 Z > 4ab + 2b²

for every nonempty proper remainder of size b, where a = N − b. In particular every degree must exceed (2N − 1)/25. These deductions use minimality for the fractional statement. Rounding alone gives no converse from an odd-order integer half to the required fractional mass.

## Why this covers additional graphs

Write H = C13(1,5). The checker enumerates every endomorphism by assigning images of consecutive vertices and checking every earlier neighbor. The 52 possible maps are exactly the affine automorphisms with multiplier 1, 5, 8 or 12.

* Join two copies of H by the matching (0,0), (1,2), (2,4) in local coordinates. The graph is connected and triangle-free. None of the 2,704 possible pairs of maps respects all three links. Each two-link submatching does allow a map. The criterion accepts up to six matching edges on these copies.
* Join one vertex of a disjoint five-cycle to labels 0, 2 and 4 of H. These three labels are independent and have no common neighbor, even after an automorphism. So the new graph cannot map to H. Its charge is 613 against a limit of 648. Equal independent blow-ups by any positive integer factor preserve the obstruction by taking one representative per group. Both sides of the test scale quadratically.
* For each a ≥ 46, take a full blow-up of H on a vertices with each label present. Pick one representative per label. Add 13 independent shadow vertices, each adjacent to the representatives of its label's four neighbors, and one apex adjacent to all shadows. This is connected and triangle-free. Here Y = 52, Z = 13 and X = 0. The test reduces to 2,925 ≤ 56a + 392, first true at a = 46.

The last family has chromatic number five. H has no independent five-set and the checker exhibits a proper four-coloring. In any hypothetical four-coloring of the extension, recolor every representative having the apex color with its own shadow's color. They are independent and each shadow sees all neighboring representatives. This gives a three-coloring of H, impossible. Conversely copy a four-coloring of H onto the shadows and use color five for the apex. Thus the extension cannot map to H.

## Reproduce

Use Python 3.10 or newer with assertions enabled. The scripts require only the standard library. In the JSON input, block and labels are parallel vertex arrays. Use null labels for block zero. Edges are unordered pairs of zero-based indices.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B cut.py <example.json

The constructor checks the partition, computes exact weights, checks the actual cost, rounds, then takes strictly improving single swaps. It does not search for a partition. Failure of the budget test is inconclusive. The 18-vertex example rounds to four edges, then reaches three on nine vertices. A separate Math Harness sparse-half search confirms three is optimal for that input. The swaps have no general optimality guarantee.

For the standalone Lean implication use Lean 4.33.1 with Mathlib in a clean directory.

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Seam.olean Seam.lean
    leanchecker -v Seam
