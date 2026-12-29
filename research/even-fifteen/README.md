# Fifteen starts for even integer cubes

**A construction attaining the minimum number of nonzero cells**

29 December 2026

Fill a cube of side n with integers so that the sums on its N = 3n² axis-parallel lines are a, a+1, …, a+N−1 in some order. We prescribe the integer a. The [source question](https://mathoverflow.net/questions/162476/) allows a to vary.

Negating all entries replaces a by 1−N−a while preserving the number of nonzero cells. Write t = max(a, 1−N−a) and call the number of nonzero cells the support.

> **For every even n ≥ 6, the minimum support is N/2 at every reflected start from N/4−14 through N/4.** These fifteen starts include two earlier than the [previous thirteen](https://github.com/Digital-ZEL/open-math-agents/pull/9).

## Consequences

On side 46, the minimum is 3,174 for t = 1,573 through 1,587. The two new starts correspond to first sums 1,573 and 1,574 or their reflections −7,920 and −7,921. Multiplication of the number of cycles gives further starts.

| Side | First sum | Last sum | Nonzero cells |
|---:|---:|---:|---:|
| 46 | 1,573 | 7,920 | 3,174 |
| 46 | 1,574 | 7,921 | 3,174 |
| 46 | 1,254 | 7,601 | 3,174 |

Together with the [upper constructions](https://github.com/Digital-ZEL/open-math-agents/pull/6), the counting bound is now exact for every even n ≥ 18 and t ≥ N/4−14. The minimum at arbitrary side and start remains open.

## Why fewer cells are impossible

Suppose s cells are nonzero. At most one line is empty. A cell can be alone on at most one line because the line sums are distinct. Hence at most s lines have one occupied cell, and all remaining nonempty lines have at least two. Counting incidences gives 3s ≥ 2(N−1)−s. As N is even and s is integral, s ≥ N/2.

<!-- page -->
## Six fixed rows and one progression

Write n = 2k. Partition each axis into pairs. For each 0 ≤ i,j < k take the block of pairs indexed by i, j and (i+j) modulo k. Any two indices determine the third, so every line meets just one selected block. In each block put the six entries of one row, in order, at

    100, 110, 010, 011, 001, 101.

Leave the other cells zero. Six local lines read single entries and six read cyclically adjacent pairs. For q rows and T = 3q−r, write the entries as T+v. Relative to T the offsets are the six labels v and the six numbers T+vᵢ+vᵢ₊₁ with indices modulo six.

### The two new formulas

Use q ≥ 6, m = q−6. Read each code 100u+v as um+v, with 0 ≤ v < 100. In the group for r use the first six rows once. From row P take m rows by adding i(1,1,−2,1,1,−2) for 0 ≤ i < m. When m = 0 omit P.

    r           A    B    C    D    E    F
    13          0  117    2  430    3  853
    13          1  744    5  115    6  746
    13        851    4  431    7  847  111
    13        223  634  116  427    9  742
    13        849  112  218  113   10  114
    13          8  219  745  221  739  220
    13   P     11  534  423  118  432  420

    14          0  120    2  223    3  227
    14          1  544    4  225    6  860
    14        222   10  540    7  850   12
    14         11  543    9  746    5  853
    14          8  116  117  121  114  745
    14        747  113  115  748  119  118
    14   P     13  545  422  122  429  427

For q = k² these rows fill the k² blocks and use at most 6k² cells. The next page proves that they give all 12k² sums. The lower bound then forces exactly 6k² occupied cells. For smaller seed counts the earlier formulas still cover r = 0,…,9 at q = 4 and r = 0,…,12 at q = 5.

<!-- page -->
## Why the formulas cover every offset

Form P(X) by summing X^z for each relative line sum z over the q rows, counting multiplicities. It suffices to prove

    (1−X²)P(X) = (1+X)(1−X^(12q)).

Record an exponent um+v by the pair (u,v). Each of the 72 offsets z from the fixed rows contributes +1 at z and −1 at z+2. The six variable singleton columns have steps 1,1,−2,1,1,−2. The six adjacent pairs have steps 2,−1,−1,2,−1,−1.

Reverse each decreasing progression, replacing its initial exponent z by z+d(m−1) and its negative step d by −d. For increasing initial exponent b the contributions after multiplication by 1−X² are

| Step | Add 1 at | Subtract 1 at |
|---:|---|---|
| 1 | b, b+1 | b+m, b+m+1 |
| 2 | b | b+2m |

The formulas also give zero when m = 0. Summing the pairs for either template leaves +1 at (0,0) and (0,1) and −1 at (12,72) and (12,73). The checker `polynomial.py` performs these additions over 94 different exponent pairs per new template. Since q = m+6, canceling 1−X² gives one copy of every exponent from 0 through 12q−1.

### Odd multipliers of the cycle count

Suppose k² = wq with w = 2h+1 positive. For each seed row take w copies. At copy i, multiply each label by w and add i and j = (i+h) modulo w alternately. The new start is S = wT−h. Each singleton offset z produces wz through wz+w−1. An adjacent pair of old offset z gives wz+i+j−h. The correction is 2i for i ≤ h and 2i−w otherwise. These are all residues from 0 to w−1 once each.

Thus the wq rows cover every required offset. With k = q = w = 23 and r = 14, the seed start is 55 and the expanded start is 23 × 55−11 = 1,254. This gives the third example on the first page.

<!-- page -->
## Reproducing the result

Use Python 3.9 or later with the standard library. Each exported sparse entry has the form `[[x,y,z],value]`, with zero-based coordinates. Unlisted cells are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B half.py 46 1574
python3 -B half.py 46 -7921 --cells > reflected.json
python3 -B half.py 46 1254 --cells > expanded.json
python3 -B polynomial.py
python3 -B check_half.py
python3 -B check_lean.py
```

For a requested reflected start t, the generator tries offsets r from 14 down to zero. It requires 2(3k²−t)+1 = w(2r+1) with w a positive divisor of k² and q = k²/w large enough for the chosen formula. A failed lookup gives no impossibility result.

### Scope of the checks

The symbolic identities apply to all permitted q. The separate finite tests cover 7,523 base spectra, 5,650 odd expansions and 2,364 signed arrays. A dense grid computation and a sparse accumulation each verify 19,910,904 line sums. The final Python command checks source, statement and manifest hashes against the saved replay records. It does not run Lean.

### Replay from source

Use a scratch copy of `lean/`, Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with its dependencies on LEAN_PATH. In Bash run

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts HalfLabels HalfCube HalfScale HalfThirteen HalfFifteen
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```

In the namespace `NumberCube.Half`, the new module proves `labelings15`, `minimum15` and `scaled_minimum15`. The last theorem gives the minimum for all admissible odd multipliers. The proof includes placement, distinctness, reflection and the lower bound against arbitrary signed competitors.
