# Why 38 cells cannot work at order five when the first sum is 26 or larger

Suppose the 75 distinct sums are the integers from *a* through *a*+74, with *a* ≥ 26. Assume there are 38 occupied cells. Their entries may have either sign.

Every line is occupied. If *u* lines contain exactly one occupied cell, then counting incidences gives 114 ≥ *u*+2(75−*u*), so *u* ≥ 36. No two singleton lines can use the same cell, since the two sums would coincide. Choose 36 singleton lines and call their cells visible. Their values are distinct and at least *a*. Call the two other occupied cells hidden.

Discard the 36 selected singleton lines and every line meeting a hidden cell. At least 33 lines remain. Each contains at least two visible cells, since any additional singleton line would either meet a hidden cell or duplicate a selected sum. Choose 33 remaining lines and two entries on each. Every visible value occurs at most twice among the 66 choices, since one of its three lines was discarded. All entries on the chosen lines are positive.

Consequently, the sum of those 33 line sums is bounded below by twice the sum of the smallest 33 target values and above by the sum of the largest 33 targets.

> 66*a* + 1,056 ≤ 33*a* + 1,914.

This gives *a* ≤ 26. At 26, equality forces the smallest 33 visible values to be used exactly twice each. There are no additional entries on these 33 lines. There cannot be a 34th remaining line, since the same argument would give 68*a* + 1,122 ≤ 34*a* + 1,955.

Thus all six lines through hidden cells are distinct. The two hidden cells differ in at least two coordinates. Each of the three unused visible cells has two lines besides its selected singleton. Both must meet hidden cells, necessarily different ones. These three visible cells therefore each differ in just one coordinate from each hidden cell.

Two cells differing in at least two coordinates have at most two such common neighbors. When all three coordinates differ there are none. When exactly two differ, a common neighbor takes one of those coordinates from each cell. There are only two choices. This contradicts the three required common neighbors.

Negating all entries gives the reflected obstruction for *a* ≤ −100. The proof uses the positivity of visible entries only. No sign condition on hidden entries is needed.
