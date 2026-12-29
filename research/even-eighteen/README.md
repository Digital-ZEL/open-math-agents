# Eighteen starts on every even side from six

For a signed integer cube of side n, prescribe the 3n² axis-parallel sums to be the consecutive integers beginning at a, each once. Let t = max(a, 1−3n²−a). Negating all entries exchanges the two starts.

**If n is even, n ≥ 6 and 3n²/4−17 ≤ t ≤ 3n²/4, the minimum number of nonzero cells is 3n²/2.** This extends the [previous fifteen starts](https://github.com/Digital-ZEL/open-math-agents/pull/10) by three. This is an independent prescribed-interval problem. The catalog entry MO 162476 specifies a fixed twelve-sum interval.

On side 46 the three new starts are 1570, 1571 and 1572, plus their reflections −7917, −7918 and −7919. Each needs exactly 3174 nonzero cells. The result also applies with odd multipliers. For example, 1570 is the unscaled offset-17 case and 1185 uses 23 groups per seed row at offset 17.

## Proof

At most one line is empty. Each occupied cell can be the only nonzero cell on at most one line, since those sums are distinct. If s cells are occupied, counting incidences gives 3s ≥ 2(3n²−1)−s. Since n is even, s ≥ 3n²/2.

Write n = 2k. Partition each axis into adjacent pairs. In each block indexed by (i,j,i+j modulo k) use its six positions 100, 110, 010, 011, 001, 101 in order. Every line meets exactly one such block. Within a block the twelve sums are the six individual values and the six cyclic adjacent sums.

Take q ≥ 7 and offset r in {15,16,17}. Put T = 3q−r and m = q−7. The function template in half.py specifies seven fixed rows and a base row. Take the fixed rows once and the base row plus i times (1,1,−2,1,1,−2) for 0 ≤ i < m. Add T to every entry. The offsets of the resulting sums from T are exactly 0 through 12q−1. Each Offset module proves this by dividing the range into intervals and testing membership in the progressions. The independent polynomial.py verifies the identity after multiplying the generating polynomial by 1−X², cancelling the endpoints of each progression. The unscaled result follows by taking q = k².

More generally suppose k² = qw with w = 2h+1. Replace each actual entry x by wx−h+i on alternating positions and wx−h+((i+h) modulo w) on the others, for i from 0 through w−1. The two residues each permute the range. Their sum minus h runs through the even residues then the odd residues. Thus each old sum y expands to the full interval wy−h through wy+h. This proves the result at t = wT−h. The three theorems NumberCube.Half.scaled_offset15, scaled_offset16 and scaled_offset17 include reflection and the lower bound.

## Reproduction

Use Python 3.9 or later with the standard library.

```sh
python3 polynomial.py
python3 test.py
python3 half.py 46 1570 --cells > sample.json
python3 half.py 46 1185
```

The test checks each offset for seed counts 7 through 100 and reconstructs 360 signed cubes by direct line summation. Its changed starts and altered cells must fail. The generator covers the stated families. Rejection of an input outside them does not imply impossibility.

For Lean 4.33.1 use the pinned Mathlib environment from the previous release. From lean/ add the current directory to LEAN_PATH. Compile UniformStarts, HalfLabels, HalfCube, HalfScale, HalfThirteen, HalfFifteen in order with lean -o MODULE.olean MODULE.lean. Then compile Offset15, Offset16 and Offset17 the same way and run leanchecker on each. The JSON manifests pin each final source and the printed statement for reviewed replay relative to the imports.
