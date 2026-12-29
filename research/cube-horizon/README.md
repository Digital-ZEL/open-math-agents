# Prescribed signed cube sums through start 30,000

For every even side n = 2k from **11,110** onward, every positive start through **30,000** gives minimum support 6k². The 3n² consecutive sums are taken on all axis-parallel lines of a signed integer cube. Negation also covers the starts 1−3n²−t for the listed t. These are sufficient cutoffs for one prescribed-interval problem, separate from MO 162476.

| Last positive start | Previous sufficient side in cube-catalog | Sufficient even side here | Critical start |
|---:|---:|---:|---:|
| 1,024 | 566 | 458 | 1,006 |
| 2,048 | 1,380 | 1,266 | 1,836 |
| 4,096 | 2,188 | 2,046 | 4,084 |
| 8,192 | 3,246 | 3,168 | 7,546 |
| 10,000 | 3,922 | 3,404 | 9,702 |
| 12,000 | 5,254 | 3,754 | 10,870 |
| 15,000 | 6,046 | 4,934 | 14,917 |
| 18,000 | 8,862 | 6,448 | 16,966 |
| 20,000 | 9,414 | 6,448 | 16,966 |
| 22,000 | | 7,124 | 21,714 |
| 25,000 | | 7,580 | 23,647 |
| 27,500 | | 8,338 | 26,752 |
| 30,000 | | 11,110 | 29,830 |

The frozen family here has the 132 templates of cube-rise, positive joins and odd dilations. Within this family each displayed critical start fails at the preceding even side. This gives no impossibility conclusion for general cubes. There are 9,019 lower individual square cutoffs in the old range, adding 1,709,219 pairs (k,t) to the direct cutoff guarantee. Other methods can already certify some such inputs.

## Proof and replay

At most one line is empty. A cell cannot be alone on two lines since their sums would agree. Counting incidences for support s gives 3s ≥ 2(3n²−1)−s and hence s ≥ 6k². The parent six-cycle construction attains equality when its q = k² cycle labels cover the interval. SmallStart covers 1–6. For t = 7,…,30000 the two columns in limits.json give A and K. Every length q ≥ A and every square q = k² with k ≥ K has a cover.

Use Growth.sparseSquare from cube-sparse. The finite inputs are checked separately by code. Set m = ceil(t/3). Flag 0 through m−1. For each flag p, inspect the five lengths from 5p+m to 5p+m+4. Append unsuccessful lengths to the flag queue. Lengths below 4 always enter the queue even if usable as prefixes. Every uninspected length follows by the five rule from a shorter covered length at least 4. The increasing order ensures every smaller prefix already has a classification. Only an actual decomposition can justify accepting an inspected length. The code checks that all failures are below A and all failed squares are below K². The replay inspected 50,195,510,255 children. certify.py also checks all template labels symbolically by taking the difference of multiplicities two positions apart and comparing the resulting endpoints as affine forms.

For the terminal test, write the last piece of a flattened positive cover as a length r seed of start b = ceil(cr/2)+j dilated by an odd w. The prefix u may be empty. Then q = u+wr and t+12u = wb−floor(w/2), so z = 24q+2t−1 = w(24r+2b−1). Thus w divides z and

    r = floor((z/w+1−2j)/(24+c)).

The rounding contribution is either zero or one. reverse.cpp independently enumerates the divisors and the seed shifts, checks the equality and recurses on strictly smaller u. No positive prefix can have 3u < t. The flattening theorem ensures that internal joins and dilations add no other cases. This checks success at A and K² and failure at A−1 and (K−1)² whenever above the respective floors A = 4 and K = 3. The replay visited 53,449,965 distinct nontrivial recursion states summed across the starts.

From this directory use Python 3 with assertions and a C++17 compiler.

    g++ -O3 -std=c++17 sparse.cpp -o sparse
    g++ -O3 -std=c++17 reverse.cpp -o reverse
    python3 certify.py 7 150
    python3 test_large.py
    python3 large.py 11110 29830
    python3 certify.py 7 30000

The last command is expensive. Disjoint inclusive ranges can run separately. large.py reconstructs and checks the seed labels at the requested size without allocating a dense cube. Each piece lists length, zero-based band and template indices, and odd width.
