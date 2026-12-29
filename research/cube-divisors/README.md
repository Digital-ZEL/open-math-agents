# A growing family of distinct starts

Take an even side n = 2k, put Q = k² and let D be the number of odd divisors w of Q with Q/w ≥ 4. For at least **34D distinct prescribed starts** the minimum support is exactly 6Q. The proof [DivisorStarts.lean](DivisorStarts.lean) gives one injection for all divisors together. For n = 210 there are 25 eligible divisors, giving 850 starts and support 66150. For k = 2·3^m, every power of three from 1 through 3^(2m) is eligible. These lower bounds therefore grow without bound along that sequence.

The [direct counts](../cube-affine/README.md) and 34D give separate lower bounds. Use their maximum. Their generating sets can overlap, so adding the counts is unjustified.

## Construction

Write w = 2h+1. Use t = cQ + wb − h with −6 ≤ c ≤ 3 and b either 0 or 1. Exclude (−6,0), (0,0) and (3,1). This gives 17 choices. Each is the odd expansion of a proved seed at T = c(Q/w)+b. The common bands handle the interior choices, and the earlier boundary theorem handles (3,0). Negation gives the other 17 starts 1−12Q−t.

To see why different divisors cannot collide, note that h ≤ (Q−4)/8. Each center cQ therefore has its own disjoint range. Within one center the deviations are −h and h+1, determining both the sign choice and h. The first 17 starts are at least 1−6Q, so the reflected starts are strictly below them. This also proves injectivity across signs.

## Reproduce

Run these commands here with Python 3.9 or later. Keep the sibling cube-affine directory from this pull request.

```sh
python3 divisors.py 210 --summary
python3 divisors.py 210
python3 test_divisors.py
```

The test compares eligible divisors against direct enumeration for 2 ≤ k ≤ 500 and verifies all generated arrays for 2 ≤ k ≤ 32. The Lean statement is `NumberCube.Half.DivisorStarts.family`. For Lean 4.33.1 first build the sibling cube-affine/lean modules with its replay script, then run here with the same Mathlib dependencies.

```sh
export LEAN_PATH="$PWD:$PWD/../cube-affine/lean:$LEAN_PATH"
lean -o DivisorStarts.olean DivisorStarts.lean
leanchecker DivisorStarts
```
