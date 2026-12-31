# Seven high rows force at least 64 incidences

Continue with the hypotheses and notation of [the ten-list reduction](README.md). If p = 7, then **W ≥ 64** and G has at least 112 edges. This computer-assisted bound applies to all three remaining seven-high-row lists. It leaves their realizability open.

## At least seventeen hits on H

Take the 39 representatives of order seven in the earlier enumeration. On each try all seven weights from 1 through 4 with sum at most 16, checking w(U)+e(U) ≥ 16 for the 21 five-sets. Only the complete bipartite graph with parts of sizes four and three survives (41 weight assignments).

In that graph let U be the independent part of size four. Every degree-four row outside H must meet U by the five-row deletion bound. There are at least nine such rows, whereas U has at most 4·(5−3)+1 = 9 available incidences outside H. Equality requires a six in U. But then each degree-four row must meet U twice by the same deletion bound. Hence q ≥ 17.

## Counting rows of weight five

For reproducibility, here is a finite calculation using only column types. Test W = 62 and 63. For each (s,L) in (0,(3)), (1,(2)), (1,(3,3)), let n = 11−|L|. Call the n degree-four rows ordinary. Choose sorted weights w for the exceptional rows L, each from 1 to 9 minus its degree. Let F be the number of ordinary rows of weight five. The rest have weight at most four. Necessarily

    F ≥ W − q − sum(w) − 4n.

The F rows have exactly 5F incidences altogether. We bound the number of positions that can hold those incidences.

* Try column sizes k from 0 to 8, h high rows from 0 to min(4,k), u sixes from 0 to min(h,s), and each binary vector b selecting exceptional rows. Fill a = k−h−sum(b) remaining places with ordinary rows, requiring 0 ≤ a ≤ n. Apply the original column cap and independent deletion bounds to this degree multiset. No type has h above three.
* Try f from 0 to a for the number of ordinary weight-five rows in the column. For k = 8 form a list of two fours, f copies of five and the selected exceptional weights. Let B be the sum of its two largest entries. Require d(C)+22+B ≤ W. Indeed the top two actual weights are each at least four and dominate these entries in sorted order. The other six sum to at least 22. Smaller columns need no additional test.
* Start with a single state of zero totals and value zero. Append nine types with repetition. Index states by total size, total high count, whether any six has appeared, and the vector of exceptional occurrence counts. For each transition add f to the value and keep the maximum value at each resulting state. Require final size W, high count q ≥ 17, six flag s and occurrence vector w. The value must be at least 5(W−q−sum(w)−4n).

For W = 62 no final state passes. For W = 63 only L = (3,3) with w = (4,4) passes. The pairs (q, maximum value) are (17,13) and (18,7). Thus in the first case F must be two, and in the second it must be one. Repeating the calculation with f ≤ F in each column gives no state of the required high count reaching 5F. This proves the bound.

As a check on the cutoff, for W = 64, L = (3), w = (4) and q = 17 the first calculation gives value 15, exactly its required lower bound. This is a relaxed count only.
