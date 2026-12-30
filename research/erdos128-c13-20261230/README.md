# Sparse halves for every graph mapping to C13(1,5)

**Theorem.** Let G be a finite simple graph on N vertices. Suppose its vertices can be labeled modulo 13 so every edge has difference ±1 or ±5. Labels may repeat and allowed edges may be absent. Then at least floor(N/2) vertices can be selected spanning at most N²/50 edges.

This is a computer-assisted result for a restricted family in [Erdős 128](https://www.erdosproblems.com/128). The general problem remains open in this work. No priority claim. The proof uses the [earlier certificates](../erdos128-six-20261230/) together with the checks here. Lean record 1720 concerns an independent-set implication. The case enumeration, certificates and assembly are separate integer checks and mathematical reasoning.

## Reduction

Let H be the indicated graph on the 13 labels. Write m for the vector of label sizes and N for its sum. It suffices to choose amounts z between zero and m with total N/2 and unordered edge cost at most N²/50 on H. Give every vertex at label i weight z_i/m_i when that label is nonempty. The actual graph cost can only decrease. To round, transfer mass between two fractional vertices from higher weighted neighbor sum to lower until one hits zero or one. The linear change in cost is nonpositive and the quadratic correction is zero or minus the square of the transfer. Discard the last fractional weight. This proves the stated integer bound, including odd N. The empty graph is immediate.

If the heaviest independent set of labels has mass at least 2N/5, use the independent filling argument in the earlier package. The checker repeats the finite coloring check. Otherwise use the 26 six-sets A spanning two edges of H and the 39 independent four-sets D, both lexicographically ordered. A member of A is heavy when its mass exceeds half. Let h list the heavy indices. Heavy sets must intersect pairwise. The 52 permutations P, in order of multiplier 1, 5, 8, 12 and then shift 0 through 12, preserve H.

The earlier package proves the bound for zero through six and twelve heavy sets. Its inventory, independently rechecked here by frontier.py, enumerates every pairwise-intersecting family of size at least seven, with maximum size twelve. Each family is removed exactly once as part of a symmetry orbit. In remaining.json each representative either has a strict witness or a nonnegative, nonzero linear combination of the required positive forms summing identically to zero. The latter is impossible on the strict region.

For size seven through eleven the numbers of strict feasible orbits are 1,101, 1,037, 634, 234 and 45. The checker requires one proof per orbit and rejects missing or duplicate coverage. For boundary points add a common small positive mass to all labels. Each light six-set becomes strictly light, while the strict heavy and independent inequalities persist. Take a sequence tending to the original masses. Compactness and continuity give a valid limiting selection. In particular, this handles empty groups.

## Checking the inequalities

Forms L are indexed from zero. The first 26 are N minus twice the mass of each six-set, negated for heavy sets. Next come the 13 masses, then 2N minus five times each independent four-set mass. All are strictly positive on the region. Some checks append one nonnegative form.

A placement takes all of B and fills from j outside B. Write q for the internal edge products of B plus the deficit N/2 minus the mass of B, multiplied in this last term by the mass of neighbors of j in B. Set Q = N² − 50q. To fit, B has mass at most half and B together with j has mass at least half. A dual [d, pairs] proves the first inequality by expressing d times (N minus twice the mass of B) as a nonnegative sum of forms, with positive d. For the second, the union is heavy, its complement is light, or a split guarantees coverage.

The first list in ledger.json contains quadratic records [h,T,pieces]. Each piece gives a sign and weighted terms. Without a split the sign is zero. For a split append the sign times (N minus twice the mass of T) and check both signs on their respective nonnegative sides. A placement [B,j,dual] contributes Q. A pair of indices contributes minus the product of those forms. Sum with positive integer weights over the permutations preserving h and T. The checker recovers every quadratic coefficient by evaluation on unit vectors and on their pairwise sums, subtracting both diagonal terms.

The second list contains cubic records. Each term [w,r,...] has positive integer weight. For r = −1 subtract the product of three indexed forms. Otherwise multiply Q by one indexed form. For r below 52 use P[r] applied to B = {2,5,8,9,11,12} and j = 6. Both B and the complementary six-set must be light. For larger r divide r−52 by 13 to obtain k and remainder j. Take B = A[k] minus j, with A[k] heavy and a checked dual. The checker expands all coefficients exactly, summing over permutations preserving the region.

**Reflection case.** For h = (0,1,2,5,6,11,15,20), negation modulo 13 preserves h and exchanges 6 and 7. Thus we can assume m₆ ≥ m₇. Append m₆ − m₇ as form 78 and use only symmetries fixing both labels. The checker requires a placement multiplier independent of form 78, so the argument also holds at equality.

In every case the resulting polynomial has nonnegative coefficients. If every available Q were negative, the weighted sum would be strictly negative since at least one placement has a positive multiplier and every subtracted product is nonnegative. Thus some placement meets the bound. The constructor tests the finite placement list directly and uses exact rational rounding.

## Reproduction

Use Python 3.10 or newer with assertions enabled, in this directory. No solver is required.

    sha256sum -c sources.sha256
    python3 -B audit.py
    python3 -B replay.py
    python3 -B test.py
    python3 -B frontier.py
    python3 -B construct.py <example.json

In the sibling erdos128-six-20261230 directory run its manifest check, verify.py, twelve.py and test.py. The two packages together cover 4,524 orbits. This package adds 3,051, comprising 2,965 quadratic proofs (eight split) and 86 cubic proofs. The new checks cover 309,673 coefficients. replay.py independently evaluates every cubic identity on the 455 nonnegative integer inputs of total three. The 21-vertex example has eleven heavy sets. The constructor selects ten vertices with four edges, the minimum confirmed by the Math Harness sparse-half workflow.
