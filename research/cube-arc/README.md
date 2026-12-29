# Offset 53 for every even side from six

For n = 2k ≥ 6 prescribe all 3n² consecutive axis-parallel sums beginning at a on a signed integer cube. Write q = k² and t = max(a,1−3n²−a). The minimum support is 6q if

    3q−51 ≤ t ≤ 3q    or    t = 3q−53.

The second case is new. High53 gives a seed of length r ≥ 25 with start 3r−53 and all its odd dilations. Spur53 applies it at k ≥ 5 and uses the middle theorem for the two smaller half-sides. Together with Complete52 this covers 52 consecutive offsets and one isolated offset. The two new Lean results concern the prescribed interval, separate from MO 162476. Offset 52 is still open in general. At side 52 start 1975 gives 4056 nonzero cells and sums through 10086. The family misses 1976.

## Checks with 135 templates

These data and written deductions are separate from Lean. The catalog now contains 805,268 signed inputs through even side 320. The forward and flattened recurrences agree for every length from 1 to 25,600. The direct checker regenerated 1,167,622,968 line sums across the 6,750 signed additions over cube-span. limits.json is unchanged from cube-span. In particular every start 1–30,000 is covered for every even side from 8,618.

For d = 3q−t with 0 ≤ d and m = 2d+1 < q, put g = gcd(m,q). The criterion in ClosedTop uses m/g in the odd numbers through 103 together with 107, or q−m in {g,2g,4g}. The extra integer 107 is prime, so odd divisor closure persists. Each odd divisor g of q adds one case when r = q/g exceeds 107, is coprime to 107 and is outside {108,109,111}. As in cube-slices this raises the leading mean coefficient by 53/(54π²). The enumeration and convolution agree on 13,803,426,101 positive starts summed over 3 ≤ k ≤ 10,000,000. The largest count is 65,623, first at k = 8,580,495.

For q/2 < t ≤ 3q the proof of cube-prism still applies with length threshold 25 and absolute shift at most 107. The two parity totals for large reduced lengths are now 94 and 95. With T the number of odd divisors of q, even k have upper bound 94T with equality exactly for k divisible by 16 with all odd prime factors at least 109. Odd k have upper bound 95T−92 with equality exactly when all prime factors are at least 113. The same short-length checks and coprimality proof apply. The two calculations agree on 24,495,522,763 positive starts in this range over the same half-sides. The peak of 117,577 is first at k = 8,580,495 and record.py checks each corresponding seed. This includes the previous narrower count.

The sharp gap around 1/32 from cube-vapor is unchanged. The second check compares 168,312 first factors and 209 second-factor strands using exact inequalities. The density-zero argument works with 135 instead of 134 in the recurrence, 219 instead of 218 and 1095 instead of 1090. For a length cutoff L ≥ 1, retaining previous intervals and removing a short factor costs at most 1+135(L−1) ≤ 135L copies. All exclusions concern this family only.

## Replay

Use Python 3 and C++17 with assertions enabled and the parent cube-span directory adjacent.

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
    python3 large.py 8618 29557
