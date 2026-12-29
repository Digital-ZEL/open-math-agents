# Distinct shifts

The input describes a finite matching. Choose k distinct integers at least a, called original labels. For each prescribed signed shift dᵢ choose a different original label uᵢ and form the extra label uᵢ+dᵢ. Every original and extra label must be distinct. Minimize the sum of the originals. An optional upper endpoint is inclusive for both kinds of label.

Use this rule only when no original is shifted twice. Two hidden cells with a common neighbor violate that assumption if all six of their shifts are included together. After shifting one triple, the other cell's untouched neighbors still give a valid matching.

## Worked example

From the packet directory run

```python
from distinct_shifts import distinct_shifts, check_assignment

shifts = [-8, -8, -8, 4, 4, 4]
result = distinct_shifts(36, 25, shifts, upper=99, sum_limit=1554)
assert result["within_limit"] is False
assert result["minimum"] == 1558
assert check_assignment(36, 25, shifts, result["witness"], 99) == 1558
```

The sum of the first 36 labels is 1,530. Orienting each pair from small to large lowers the objective by 24. In the oriented problem the modular bound adds two above 1,530. The sum must therefore be at least 1,556 in the original problem. This already rules out the cube's budget of 1,554. The additional finite search excludes 1,556 and 1,557 and attains 1,558. This last optimum is for the matching problem alone. The matching does not encode every cube line.

## Evidence and limits

- `status` is `exact` when a checked witness meets a lower bound. Infeasibility has its own status and reason. A result of `bounds` retains any proven floor and the best available witness. A missing upper bound means no witness was obtained.
- `sum_limit` asks a separate yes or no question. The result `within_limit` is null if the available bounds straddle the budget. A false answer need not mean that the unconstrained instance is infeasible.
- A witness consists of `pairs` in shift order, each given as [original, extra], and `unpaired` closed intervals of original labels. The checker sorts the intervals and the individual endpoints and sums by arithmetic progressions. Supply `witness` as an optional argument to check an existing construction and use it as an upper bound.
- The Lean theorem `DistinctShifts.modular` is the general inequality. The README proves the equal-magnitude construction. The Python optimizer and finite searches are tested separately. The solver accepts arbitrary integer sizes within Python's runtime limits. Long mixed lists can be expensive.

## How to replay a lower bound

Orient the pairs from low to high. Add back the sum of the absolute values of negative shifts when converting the optimum to its input orientation. In this section P(j) = j(2a+j−1)/2 and D is the oriented objective minus P(k).

For any selected r pairs with positive lengths of total lt and greatest common divisor g, put s = r mod g. Theorem 2 gives

    D ≥ ceil((r²+s(g−s)−lt)/2).

The implementation takes the maximum of zero and the bounds for every prefix of sorted lengths. On inputs up to 32 shifts it also considers prefixes among the multiples of divisors generated from lengths and their gcds. It stops extending this divisor set once it exceeds 256. A missed subset can only reduce the available lower bound.

## Exact search near equality

Use all m pairs. For a candidate D, remove all paired originals to form L and adjoin all extras to the originals to form R. The sets have k−m and k+m members. Then

    (sum(L)−P(k−m)) + (sum(R)−P(k+m)) = 2D + sum(lengths) − m².

Call the right side the slack. To enumerate a set of n distinct integers at least a with excess u, write the sorted entries as a+i+eᵢ, starting at i = 0. The eᵢ are nonnegative, nondecreasing and sum to u. In particular the first n−u entries, when present, are fixed. Strip the common prefix of L and R, enumerate the two partitions of the slack, and retain the nested sets L ⊆ R.

The remaining 2m labels in R outside L must pair up with the prescribed absolute lengths. Their smallest member is the low end of a pair. Recursing through each possible length therefore covers all matchings. Conversely any such matching and L yield a feasible solution. This proves the exclusion of a level only after its entire search finishes.

The implementation handles at most 12 pairs and slack at most 12 in this step. It stops after 60,000 visits to set pairs and uncached matching states. A separate fallback on intervals of at most 20 labels tries every placement of the longest remaining length, memoizing by the free labels. Once all pairs are placed the cheapest remaining labels complete the set. This fallback has its own 60,000-state limit. Neither interrupted search advances a bound based on a partial level.

## Independent checks

`bench_shifts.py` uses direct enumeration of signed original endpoints on intervals of width 1 through 10 with up to four pairs. For each nondecreasing multiset of magnitudes it checks positive shifts and an alternating sign choice. Equal sign choices can recur. The reported 10,405 is the number of test inputs run. No instance in this benchmark returned only bounds. The separate formula sweep covers 64 choices each of shift magnitude and count at three set sizes.
