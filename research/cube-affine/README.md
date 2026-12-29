# How many starts attain minimum support on even cubes?

Let an integer cube of side n have the 3n² consecutive line sums beginning at a, each attained once. Lines run parallel to the coordinate axes. Entries can have either sign. How few nonzero cells suffice?

For each side below, at least the stated number of distinct integer starts a have minimum support exactly **3n²/2**. The counts include the reflected starts.

| Side | Guaranteed starts | Example |
| --- | ---: | --- |
| 10 | 382 | 150 nonzero cells |
| 12 | 434 | 216 nonzero cells |
| n ≥ 14 with n ≡ 2 mod 4 | 416 | Side 14 needs 294 cells |
| n ≥ 16 with n ≡ 0 mod 4 | 444 | Side 52 needs 4056 cells |

These are lower bounds on how many starts work. There may be additional starts. The support itself is minimal for every listed start. [SharpCounts.lean](lean/SharpCounts.lean) proves the counts in `NumberCube.Half.Counts.certified`. Its definition `guarantee` gives the four cases. [certified.py](certified.py) lists the starts and checks the cardinalities.

**A consecutive interval.** Write t = max(a, 1−3n²−a). Negation of the cube interchanges the two starts. For every even n ≥ 6 the same minimum holds whenever 3n²/4−21 ≤ t ≤ 3n²/4. This gives 22 consecutive choices of t, extending the [previous 18](https://github.com/Digital-ZEL/open-math-agents/pull/13). [Boundary22.lean](lean/Boundary22.lean) proves this claim. On side 52 the range is 2007 through 2028. Its reflection is −10139 through −10118.

This research concerns a prescribed interval of signed sums. The separate MO 162476 catalog brief fixes the twelve sums from 0 through 11.

## Reproduce the result

Use Python 3.9 or later with the standard library. Run these commands from this directory.

```sh
python3 certified.py 52
python3 formulas.py 52 2009
python3 formulas.py 52 2009 --cells > cells.json
python3 crosscheck.py
python3 polynomial.py
python3 test.py
python3 test.py --full
python3 certified.py 128 --sweep
```

The first command returns 444 distinct starts. The second checks a cube with 4056 nonzero cells. The third emits a JSON list of pairs, each containing a zero-based coordinate triple and a signed integer value. Omitted cells are zero. The dense checker in [verify.py](verify.py) sums along all three axes and checks that sorting the sums gives the exact prescribed interval.

The generator includes the 18 earlier boundary formulas and the new formulas. An unsupported input can still have a solution by another method. The full test checks the 263 new templates, including the applicable odd multipliers and reflections up to side 64, with changed starts and altered cells as rejection tests. It counts separate constructions even when they give the same input. The sweep instead checks distinct signed starts by side. `starts.py` also reproduces the simpler common list of 378 from [Many.lean](lean/Many.lean).

## Proof outline

At most one line can be empty. Each nonzero cell can be the only nonzero cell on at most one line, since the sums are distinct. Counting incidences of the s nonzero cells gives 3s ≥ 2(3n²−1)−s. For even n this implies s ≥ 3n²/2.

Write n = 2k. Partition each axis into pairs. Use the blocks with indices (i,j,i+j modulo k), where 0 ≤ i,j < k. Every line meets exactly one such block. Within each block use positions 100, 110, 010, 011, 001, 101 in this order. The twelve line sums are the six entries and the six cyclic adjacent sums. This gives six cells per block and k² blocks.

### Covering a prescribed interval

For q rows and seed start T, write each six-entry row as T plus six labels. Subtracting T from the twelve sums leaves each label x and each adjacent pair T+x+y. The task is to cover 0 through 12q−1 exactly once. The data in [templates.json](templates.json) describe each formula. A pair [u,v] represents u·m+v. Take f fixed rows once. Use one or two additional rows as initial values for progressions of length m, adding i·(1,1,−2,1,1,−2) for 0 ≤ i < m. With r progressions set q = f+rm.

The field `q` in each record gives the minimum seed size for that theorem. `parity` is either unrestricted (null), 0 or 1. The constant b ranges from `lo` through `hi`. The b-th choice uses index b−lo. For ordinary formulas T = cq+b. For records with `half` true, T = ⌈cq/2⌉+b and c is odd. The two progressions let the proof handle the two parities separately. Each record names its Lean source. The name of the final theorem is `scaled_` followed by that name, except for `scaled_offset18`.

Lean checks coverage by splitting the target range into intervals and supplying possible progression indices. The independent polynomial check multiplies the sum of the monomials for all marks by 1−X². Each progression then telescopes to endpoint terms. Matching the resulting coefficients with (1+X)(1−X^(12q)) proves the identity for every nonnegative m. The script also tries the wrong constant in each identity.

### Odd multiplication and reflection

If k² = qw with w = 2h+1, each original row gives w new rows. For i from 0 to w−1 replace an actual entry x by wx−h+i on one set of alternating positions and by wx−h+j on the other, with j = (i+h) modulo w. Both i and j permute the residues. The adjacent sums use i+j−h, which takes the even residues and then the odd residues. Thus every original sum y gives wy−h through wy+h, and the resulting start is t = wT−h. Use negation if a differs from t.

For the boundary theorem the new offsets 18, 19, 20 and 21 require at least 8, 10, 9 and 10 seed rows respectively. At q = 9 the other formulas give the missing starts directly. The combined theorem holds for every q ≥ 9 with the stated size and start conditions.

### Distinctness

[CommonBands.lean](lean/CommonBands.lean) and [MidBands.lean](lean/MidBands.lean) supply ranges shared by the two parities. [Many.lean](lean/Many.lean) joins 189 ordered choices of t and reflects them. The stronger proof in SharpCounts uses all direct ranges separately for each parity. It removes overlaps for k = 5 and 6, proves the remaining selections are strictly increasing, and checks that reflection doubles their number. Odd expansions can add further starts.

## Lean verification

Use Lean 4.33.1 with the Mathlib dependencies of the preceding research release on LEAN_PATH. Run `bash replay.sh` here to build the sources and run leanchecker in dependency order. This takes substantially longer than the Python examples. The JSON manifests in lean/ pin theorem sources and printed statements for reviewed replay. The Lean distribution and Mathlib imports remain trust inputs.
