# 52 consecutive starts and a smaller sufficient side through 30,000

For an even side n = 2k ≥ 6 let t = max(a, 1−3n²−a). For the 3n² consecutive axis-parallel sums beginning at a on a signed integer cube, the minimum number of occupied cells is **6k²** whenever

    3k²−51 ≤ t ≤ 3k².

This fills the missing offset 50 in cube-spur. High50 uses 24 fixed six-cycles and a moving row with k²−24 instances for k ≥ 5. Complete52 combines that construction with Complete50, Spur51 and the middle theorem for k = 3,4. These two new Lean files prove the boundary result. At side 52 start 1978 now gives support 4056 and sums 1978 through 10089. Start 1976 remains outside the family. This is prescribed-interval research separate from MO 162476.

## Uniform lower starts

For each row every positive start through the stated limit attains 6k² on every even side at least the displayed value. Negation supplies its reflection.

| Through | Sufficient side | Start setting the table cutoff |
|---:|---:|---:|
| 10,000 | 3,206 | 9,996 |
| 15,000 | 4,414 | 14,329 |
| 18,000 | 4,990 | 17,877 |
| 20,000 | 6,394 | 19,570 |
| 25,000 | 7,580 | 23,647 |
| 29,448 | 8,114 | 26,245 |
| 30,000 | 8,618 | 29,557 |

The last side was 11,110 in cube-spur. In particular the side cutoff for start 29,830 falls from 11,110 to 5,534. We recomputed 183 selected rows using the sparse induction and the independent backward terminal check of cube-horizon. This lowers 56 cycle cutoffs and 41 half-side cutoffs. The other rows retain the valid, possibly conservative bounds of cube-spur. The older construction is contained in the new one.

## Other results rechecked with 134 templates

These are finite checks and applications of earlier arguments. They are separate from the Lean proof of the boundary theorem.

* The catalog contains 798,518 signed instances on even sides 6–320. The two recurrences agree through 25,600 cycles. The 7,384 signed additions over cube-spur were checked by reconstructing all 1,231,158,864 line sums.
* For m = 2d+1 < q = k² the exact family test from NearTop now uses m ≤ 103g or q−m in {g,2g,4g}, where g = gcd(m,q). The new residual 101 adds one at each odd width g with r = q/g > 101 coprime to 101 except r = 102,103,105 already counted by the fringe. This adds 50/(51π²) to the leading mean coefficient in cube-spur. Independent counts agree on 13,477,432,380 positive starts in this region summed over 3 ≤ k ≤ 10,000,000. The maximum is 63,463 first at k = 8,580,495.
* The entire range q/2 < t ≤ 3q retains the primitive-coordinate criterion of cube-prism. The added shift −101 is closed under odd division with the earlier shifts. The stable multiplicity totals become 93 and 94. With T the number of odd divisors of k² the upper bounds are 93T for even k and 94T−91 for odd k. Equality for even k requires 16 dividing k and every odd prime factor at least 107. For odd k every prime factor must be at least 109. These conditions are sufficient too by the same short-length checks as cube-prism. Independent totals agree on 24,164,300,447 positive starts in the larger region over the same half-sides. The maximum is 115,410 first at 8,580,495. record.py checks each label pattern. The smaller count is included in this one.
* The sharp gap from cube-vapor persists. The endpoint witnesses use unchanged templates. The new inequality check covers 166,389 short first factors and 207 parity strands for the second. Its density-zero argument still works because retaining previous intervals and removing a factor of length below L costs at most (1+134(L−1))N ≤ 134LN. These exclusions apply only to the construction family with positive joins and odd dilations.

## Replay

Use Python 3 and C++17 with assertions enabled. Keep cube-spur adjacent. The expensive steps may run separately.

    python3 test_near.py
    python3 test_least.py
    python3 test_bounds.py
    python3 test_prism.py 25600
    python3 seeds.py > bands
    g++ -O3 -std=c++17 direct.cpp -o direct
    g++ -O3 -std=c++17 divisors.cpp -o divisors
    ./direct 10000000
    python3 average.py 10000000
    ./divisors 10000000 < bands
    python3 aggregate.py 10000000
    python3 record.py
    python3 nearest.py 32
    python3 sharp.py
    python3 test_windows.py
    g++ -O3 -std=c++17 check.cpp -o check
    python3 export.py | ./check
    g++ -O3 -std=c++17 sparse.cpp -o sparse
    g++ -O3 -std=c++17 reverse.cpp -o reverse
    python3 certify.py
    python3 large.py 5534 29830
