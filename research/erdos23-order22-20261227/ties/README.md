# Exact ties as negative controls

From this folder run bash replay.sh with Python 3.10 or later and the adjacent all-bases folder. Set HARNESS to a Math Harness root to check its installed scripts/weighted_cut.py instead. The included results came from the installed checker, identical to the released source.

For each of the 79,296 additional general-cut records the checker must accept the original. Let d be the edge count minus 18 and m the minimum margin. Both are positive for each input here. Multiply every weight by d and append the empty cut with weight m. Its contribution is −dm at every maximal independent set. The new minimum is exactly zero and the minimizing masks are unchanged. The checker must reject that tie. This regression checks strictness on the supplied records. It cannot prove graph enumeration coverage.
