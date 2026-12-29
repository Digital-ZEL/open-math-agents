# 54 consecutive starts on every even side from six

For a signed integer cube of even side n = 2k with k ≥ 3 require the axis-parallel line sums to be the 3n² consecutive integers starting at a, in any order. Set q = k² and t = max(a,1−12q−a). Then

    3q−53 ≤ t ≤ 3q   implies   minimum support = 6q.

High52 proves the missing case by a seed with 25 fixed six-cycles and r−25 variable cycles at every length r ≥ 25, also under odd dilation. Complete54 combines this with Complete52, Spur53 and the middle theorem for k = 3,4. These are the two new Lean results. At side 52, start 1976 gives 4056 occupied cells and line sums from 1976 through 10087. The updated family misses 1974. The prescription of a is separate from MO 162476.

## Scope of the finite results

The following use separate exact computations and the arguments in cube-span, cube-arc, cube-prism and cube-vapor. The expanded family has 136 templates with positive joins and odd dilations. No exclusion is an impossibility result about arbitrary cubes.

* The catalog contains 807,444 signed inputs on even sides 6–320. Two recurrences agree through 25,600 cycles. Direct reconstruction checks 385,318,344 line sums for 2,176 signed additions over cube-arc. The inherited cutoff table still guarantees starts 1–30,000 for every even side from 8,618.
* In the near-top range m = 2d+1 < q with d = 3q−t ≥ 0, write g = gcd(m,q). Membership is now equivalent to m ≤ 107g or q−m in {g,2g,4g}. The new reduced defect 105 adds one at each odd width g dividing q with r = q/g > 105 coprime to 105 and outside {106,107,109}. Before short corrections this removes the free exponents at 3,5,7, so the increase in the leading mean coefficient is (1/2)(2/3)(3/4)/π². Two independent counts agree on 13,899,441,417 positive starts summed over 3 ≤ k ≤ 10,000,000. The maximum is 65,699 first at 8,580,495.
* The primitive pair criterion for q/2 < t ≤ 3q still applies. The stable counts before coprimality are 95 for even lengths and 96 for odd lengths. The new shift −105 has all its odd quotients in the earlier list. For T the number of odd divisors of q, the even bound 95T is attained exactly when 16 divides k and all odd prime factors are at least 109. The odd bound 96T−93 is attained exactly when all primes dividing k are at least 113. These follow by the same short-length and shift argument as cube-prism. Two calculations agree on 24,593,872,309 starts over the same half-sides. The peak of 117,653 first occurs at k = 8,580,495. All peak label patterns are checked. This larger count includes the near-top range.
* The ratio gap around 1/32 is unchanged. The independent inequality check compares 169,203 first factors with 211 strands, including all short first lengths and the one-factor case. The density-zero proof in cube-vapor works with 136, 220 and 1100 in place of 134, 218 and 1090, since 1+136(L−1) ≤ 136L.

## Reproduction

Use Python 3 and C++17 with assertions enabled and the parent cube-arc directory adjacent.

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
