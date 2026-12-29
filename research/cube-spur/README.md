# An isolated boundary offset and a divisor-closed classification

For every k ≥ 3, on side n = 2k, requiring the consecutive axis-parallel sums to begin at **3k²−51** is compatible with minimum support **6k²**. The same holds for the negated interval beginning at 1−12k²−(3k²−51). The result concerns signed integer cubes with a prescribed interval, separate from MO 162476. Offset 50 still needs a general solution. For instance the new family misses side 52 at start 1978 while start 1977 is now covered.

High51 gives a seed with 24 fixed six-cycles and a variable row, including odd dilations. Spur51 proves the all-side claim using the middle theorem at k = 3,4 and the new seed when k² ≥ 25. The lower bound follows by counting incidences as in cube-horizon. This release keeps the earlier 132 templates intact and adds one.

## Exact test for offsets 2d+1 < q = k²

Write m = 2d+1, g = gcd(q,m) and H = {1,3,…,99} ∪ {103}. The 133 templates with positive joins and odd dilations supply start 3q−d precisely when

    m/g ∈ H   or   q−m ∈ {g,2g,4g}.

ClosedTop proves the general criterion for a predicate closed under taking divisors, under the same cap and fringe conditions as NearTop. Here 103 is prime. The seed hypotheses for the old family carry over because the only addition is offset 51 for every length at least 24, hence at every length larger than 103. test_near.py checks the short lengths and slopes. The earlier least-period algorithm extends verbatim with the new H. The stable moduli come from divisors h of m in H, requiring m/h to divide k². The finite extra half-sides come from q = m+jg with j = 1,2,4. A failure excludes only this family.

To update the count in cube-slices, a new reduced defect must equal 103. For each odd width g dividing q write r = q/g. Add one precisely if r > 103, r is coprime to 103 and r is outside {104,105,107}. Those three lengths were already covered by the fringe. The unrestricted divisor term is F_103(k) in the notation there. Subtract the bounded corrections at r = 1 through 102 and at 104,105,107. Consequently the leading mean coefficient increases by 51/(52π²), reaching approximately 3.79983 in front of (log k)². The divisor enumeration and convolution agree on **13,151,274,411** positive starts summed over 3 ≤ k ≤ 10,000,000. The peak in that range is 61,303, first at k = 8,580,495.

## Direct checks and updated sufficient cutoffs

The catalog now has 791,134 signed inputs for even sides 6–320. Both recurrences agree through q = 25,600. check.cpp regenerates the 1,112,525,544 line sums for the 6,618 signed additions over cube-rise. Older entries retain their certificates. These totals count instances of a single problem.

We retested 200 starts including the previous running records, all rows with half-side cutoff at least 3000, and multiples of 1000. This lowers 45 square cutoffs and 51 length cutoffs, with 75 rows changed overall. All untouched rows keep the sufficient bounds from cube-horizon. The combined table gives the following guarantees for every even side from the indicated value. Only the retested rows have fresh terminal checks in this family.

| Through positive start | Sufficient even side | Start realizing table maximum |
|---:|---:|---:|
| 10,000 | 3,212 | 9,969 |
| 15,000 | 4,414 | 14,329 |
| 18,000 | 5,640 | 17,697 |
| 20,000 | 6,394 | 19,570 |
| 25,000 | 7,580 | 23,647 |
| 29,448 | 8,338 | 26,752 |
| 29,829 | 9,566 | 29,449 |
| 30,000 | 11,110 | 29,830 |

From this directory, with the parent cube-rise and cube-horizon directories adjacent, run the following with assertions enabled.

    python3 test_near.py
    python3 test_least.py
    python3 average.py 10000000
    g++ -O3 -std=c++17 direct.cpp -o direct
    ./direct 10000000
    g++ -O3 -std=c++17 check.cpp -o check
    python3 export.py | ./check
    g++ -O3 -std=c++17 sparse.cpp -o sparse
    g++ -O3 -std=c++17 reverse.cpp -o reverse
    python3 certify.py
    python3 large.py 5234 28630

The last three C++ checks use the finite methods described in cube-rise and cube-horizon. The counts, finite data and asymptotic deductions are separate from Lean.
