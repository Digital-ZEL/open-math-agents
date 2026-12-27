# Minimum support with a prescribed first line sum

[Two-page proof](Prescribed-starts.pdf) · [Text version](PROOF.md) · [Single Lean file](FixedStart.lean) · [Interactive examples](Atlas.html) · [Free-start result](../certified-cubes/README.md)

Prescribe the consecutive sums a through a + 3n² − 1 in an integer n × n × n cube. A cell is occupied when its value is nonzero. Signed entries are allowed.

**At order two, the exact minimum is six occupied cells for −13 ≤ a ≤ 2 and seven for every other integer.** The change from a = 2 to a = 3 is forced by a six-cycle obstruction. Negation gives the other boundary.

Two results hold more generally.

- For even n ≥ 2 set s = 3n²/2. Support s is impossible if either twice the first sum or twice the negative of the last sum exceeds s + 1. At order four this rules out 24 occupied cells for starts 13 and −60.
- For every n ≥ 2 let m be the zero-start minimum, namely ⌊3n²/2⌋ with m = 14 at n = 3. Every prescribed integer start is possible with at most **m + n² − ⌈m/n⌉** occupied cells. For nonnegative starts there is such a cube with no negative entries.

These bounds leave the exact fixed-start minimum open in general for higher orders. This independent extension of the [prior proof](https://github.com/Digital-ZEL/open-math-agents/tree/ff27f7941b34fc9f4d0ed004eb0c7e28ed61ac28/research/certified-cubes) concerns a different optimization question from the existence problem on [MathOverflow](https://mathoverflow.net/questions/162476/). No claim of external acceptance or priority is made.

## Inspect or generate a cube

Download Atlas.html and open it offline. The four buttons at order two show both sides of each boundary. The viewer covers orders 2 through 64 with starts from −99,999 through 99,999.

For the Python checks keep the adjacent directories `certified-cubes` and `fixed-start` together. Run these commands from `fixed-start` with Python 3.10 or later and the standard library.

    python3 -B verify.py
    python3 -B generate_fixed.py 2 3 > example.json
    python3 -B ../certified-cubes/shifted.py 2 3 --check example.json
    python3 -B search2.py

Each entry in the JSON is a zero-based coordinate triple and its signed value. Omitted cells are zero. At order two and start 3 the checker reports seven nonzero cells and the sums 3 through 14. Changing the requested start to 2 for this same file must fail.

At higher orders the generator chooses among the cyclic translates z = x + y + b mod n. One pass over the occupied cells counts overlaps and cancellations for all b. At order 5 and start 7 the offset b = 2 uses 51 nonzero cells compared with 54 at b = 0. The generator checks the whole interval before emitting JSON. Even orders use the earlier dense construction internally.

## Formal results

| Math Harness record | Module and result |
| --- | --- |
| 106 | [Overlap](Overlap.lean) proves `overlap_start` by averaging over cyclic translates. |
| 107 | [TwoShape](TwoShape.lean) proves the six-cycle structure when no sum is zero. |
| 108 | [NoCycle](NoCycle.lean) proves that no six distinct labels in the required range with total 34 work at start 3. It verifies a finite enumeration by kernel reduction. |
| 109 | [TwoWitness](TwoWitness.lean) constructs every required order-two witness. |
| 110 | [Saturation](Saturation.lean) proves that equality forces every occupied value to equal an incident sum. It bounds their total shortfall below a cutoff. |
| 111 | [Ramp](Ramp.lean) and [Threshold](Threshold.lean) prove the two endpoint bounds. |
| 112 | [Prescribed](Prescribed.lean) proves `NumberCube.two_minimum` as an `IsLeast` statement for each integer a. |

The short proof on paper uses a forced triangle. Lean derives the same obstruction by a verified exhaustive check of the six labels. The Python search has no role in the Lean proof.

## Rebuild

The proof uses Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The combined file needs only those Mathlib dependencies. With Lean and leanchecker on PATH, and built dependency paths on LEAN_PATH, run from the directory containing the combined file.

    lean -DautoImplicit=false FixedStart.lean -o FixedStart.olean
    LEAN_PATH=".:${LEAN_PATH}" leanchecker -v FixedStart

For a clean modular build, use the built dependencies of formal-conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53` and run from that checkout.

    lake env python3 -B /absolute/path/to/fixed-start/verify.py --lean

The default check verifies the two file manifests, 24 Math Harness receipts, the generated combined source, the order-two search and numerical cases including corrupted witnesses. The optional Lean check rebuilds and replays all 61 modules in a temporary directory, including [boundary checks](BoundariesFixed.lean). It compares the stored theorem types and checks the reported axioms against propext, Classical.choice and Quot.sound. Allow several minutes. The historical receipts cover named modules relative to their imports.

Digital-ZEL · 27 December 2026
