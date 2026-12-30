# Sparse halves with up to six or exactly twelve heavy six-sets in C13(1,5)

A computer-assisted partial result for [Erdős 128](https://lefttosolve.com/p/Erdos128.erdos_128/agent.txt). This extends the [five-heavy argument](../erdos128-five-20261230/). No claim of priority or of a full solution.

## Result

Label vertices modulo 13. Allow edges only at differences ±1 and ±5. The 13-label graph H has 26 six-element subsets spanning exactly two edges. Call such a subset heavy if the combined size of its six groups exceeds half the total. Equality counts as light. **If the number of heavy sets is at most six or exactly twelve, there is a set of at least floor(N/2) vertices spanning at most N²/50 edges.** Missing edges and empty groups are allowed.

In fact, for nonnegative real masses m of total N we select amounts z between 0 and m coordinatewise with total N/2 and unordered cost at most N²/50, summing z_i z_j over H. For integer sizes assign weight z_i/m_i to each vertex in group i (zero for empty groups). Edge deletions cannot increase cost. Apply SparseHalf.rounding. The case N = 0 is immediate.

## Large independent set

Let I be a maximum-mass independent set of labels, extended to four labels, and write a for its mass. Every independent set extends this way, as checked by color_check in verify.py. Suppose 5a ≥ 2N. If 2a ≥ N, use I alone. Otherwise call an outside label high if its neighbors in I have mass strictly above a/2. The high labels are independent because H is triangle-free, so adjacent labels have disjoint neighborhoods.

For every independent four-set I and every independent subset of its complement, color_check verifies that the complement can be partitioned into three independent sets with the specified subset contained in the first. It enumerates independent sets B containing that subset and C such that the remainder after B and C is independent. Use B, C minus B, and the remainder. Apply this with the high labels. The first class has mass at most a. One of the other two has mass at least (N−2a)/2. Select I and fill the deficit from this class. Cost is at most (N/2−a)a/2 ≤ N²/50, since the difference is (5a−2N)(10a−N)/100.

## Remaining cases

Use the lexicographic orders in verify.py. A lists the 26 six-sets above. D lists the 39 independent four-sets. P lists the 52 relabelings p(i) = ai+b for a in (1,5,8,12) and b from 0 to 12. All preserve H. Enumerate index sets h of up to six heavy members of A, taking the lexicographically least image under P. Disjoint heavy sets are impossible. Two other triples are eliminated by the exact linear sums in regions. Each sum includes a strictly positive heavy form and has all coefficients nonpositive. This leaves 1, 1, 9 and 41 candidate orbits for zero through three heavy sets respectively.

For four heavy sets, eliminating disjoint pairs and reducing by symmetry gives 180 candidates. The file four.json contains either a positive integer mass vector satisfying all strict inequalities (164 cases) or a nonzero vector of nonnegative integers whose combination of the forms below vanishes identically (16 cases). The latter is impossible if all forms are strictly positive. The checker reconstructs the full list of candidates and verifies both kinds of records. Triple exclusions are used only for exactly three heavy sets because a fourth heavy set can reverse a sign.

For exactly five heavy sets, start again from every five-element subset of the 26 indices. Remove disjoint pairs and identify symmetry-equivalent choices. This leaves 499 cases. The same two kinds of integer records in five.json give 430 strict witnesses and 69 exclusions. No triple or quadruple exclusion is reused for this sign pattern. An interior witness confirms feasibility only. The polynomial certificates below cover every mass vector in each feasible region.

For six heavy sets, six.json gives 823 strict witnesses and 169 exclusions from 992 candidates. These are fresh checks of all sign patterns. For seven or more, frontier.py recursively enumerates every pairwise-intersecting family in increasing order. It removes the full orbit of each entry in remaining.json, checks the same witness or exclusion conditions, and requires no families left. The largest family has size twelve. The strict feasible counts for sizes seven through twelve are 1,101, 1,037, 634, 234, 45 and 4. We prove all four at size twelve below. The other 3,051 have individual examples but lack region proofs here.

Fix a remaining h and suppose 5a < 2N. We may assume every coordinate is positive and every light set is strictly below half. To see this, add a common small positive number t to every label, increasing the total by 13t. This preserves the strict heavy and independent-set inequalities and makes light inequalities strict. Use a sequence tending back to the original masses. A single placement among the finitely many choices recurs along a subsequence. Its feasibility and cost bound pass to the limit by continuity.

Define the following list of positive linear forms L, indexed from zero.

* 0 through 25 give N minus twice the mass of the corresponding member of A, with sign reversed for members indexed by h.
* 26 through 38 give the individual masses.
* 39 through 77 give 2N minus five times the mass of the corresponding member of D.

For placement p take all of B = p({2,5,8,9,11,12}) and fill from j = p(6). A placement is allowed only if B and the complement of B ∪ {j} are both light members of A. Hence the deficit is between zero and m_j. Let q be the unordered cost, namely the internal edge products in B plus the deficit times the mass of the neighbors of j in B. Write Q = N² − 50q.

## Integer certificate

Each entry of the gzip-compressed, base64-encoded JSON list in certificates.b64 specifies h, degree d (2 or 3), and terms [w,r,...indices] with positive integer w. For 0 ≤ r < 52, add w times Q of placement P[r] times the product of the listed d−2 forms. For r = −1, subtract w times the product of the listed d forms. Sum this polynomial over all relabelings in P preserving h. The checker expands the coefficients with unbounded integers and verifies each is nonnegative. A coefficient is summed over the images of its monomial, equivalently over inverse images because this is a group. Some certificates give an identically zero polynomial, which suffices.

For h = (0,1,3,7,8,10) we also use eight placements with r ≥ 52. Divide r−52 by 13 to get quotient k and remainder j. Use B = A[k] minus j and fill from j. The full six-set A[k] is heavy. To see that B fits, verify.py checks that the forms with indices listed in dual[r], counting repetitions, sum to N minus twice the mass of B. The Q term and product rule are unchanged. The constructor tries these smaller placements when the original ones fail.

At least one placement term occurs. All its factors except Q are positive on the strict region. If every allowed placement had negative Q, the checked polynomial would be negative. Therefore some Q is nonnegative. This proves the result including boundary cases by the limiting argument above.

## Twelve heavy sets

Here we use smaller placements. Each term of split.json or other.json has a positive integer weight and either a pair of form indices to subtract as a product, or a placement [B,j,[d,dual]]. Take all groups in B and fill from j. The dual lists pairs [k,c] giving a nonnegative sum of forms equal to d times N minus twice d times the mass of B, with d positive. Thus B fits. The union of B and j covers half by construction. Its cost uses the same formula as above.

For the orbit with heavy indices 0 through 11, let T = {0,2,4,6,9}. Split according to whether T fits within half. Append the form N minus twice the mass of T on the fitting side and its negative on the other. On the latter side T itself can serve as the covering union. Use only permutations preserving both h and T. Both checks allow equality on the split. The other three orbits need no split.

In twelve.py sum the weighted Q terms minus weighted products over the indicated group. This homogeneous quadratic has strictly positive coefficients, checked by evaluating at unit vectors and at pairs of unit vectors and subtracting both diagonal values. These evaluations extract every coefficient exactly. Since the subtracted products are nonnegative and the total is positive for nonzero masses, some valid placement has positive Q. This argument covers all five pieces with 455 coefficient checks.

For a regression example, put 11 vertices at label zero and four at each other label. The old placements alone are insufficient. The expanded constructor returns 29 vertices spanning 52 edges in the complete blow-up on 59 vertices.

## Scope and reproduction

Math Harness checked SparseHalf.independentFill in Lean. For a finite simple graph take two disjoint independent classes I and J with 5|I| ≥ 2N and 2(|I|+|J|) ≥ N. If at most half the possible edges between them are present, take all of I and give J a common weight to reach half when needed. The theorem uses the sum of both directed edge counts, so its cross condition is twice the unordered count at most |I||J|. In the coloring argument above use the larger of the two low classes as J. If I already covers half, J can be empty. Classes can be unions of label groups.

The [preceding package](../erdos128-four-20261230/) contains the Lean boundary argument. The polynomial checks, symmetry classification, color enumeration and their connection to the Lean implications are separate from the Lean replay. Numerical optimizers were used for discovery only. All stored certificates use integer arithmetic and require no solver to check.

The 823 new certificates extend the earlier 646 to 1,469 through size six. Four additional orbits at size twelve give 1,473 covered orbits. Cases with seven through eleven heavy sets and independent mass below 2N/5 remain outside this proof.

Use Python 3.10 or newer with assertions enabled. For Lean use Mathlib and Lean 4.33.1, compiling the standalone file separately from earlier copies of the same definitions.

    sha256sum -c sources.sha256
    python3 -B verify.py
    python3 -B twelve.py
    python3 -B frontier.py
    python3 -B test.py
    python3 -B construct.py <example.json
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Fill.olean Fill.lean
    leanchecker -v Fill

The JSON input has labels for zero-based vertices and a simple unordered edge list. The example has six heavy sets and group sizes 4,2,1,1,1,2,1,1,2,1,1,1,1. It returns nine vertices spanning two edges, the minimum for this graph. Rejection outside the proved region is inconclusive.
