# Minimum support of number cubes · a complete Lean proof

[Proof](PROOF.md) · [PDF](Certified-number-cubes.pdf) · [Single Lean file](MinimalNumberCubes.lean) · [Interactive atlas](Atlas.html) · [Certificates](tables.json)

For every integer **n ≥ 2**, the minimum number of nonzero cells in an n × n × n cube with line sums 0 through 3n² − 1 is **⌊3n²/2⌋, except for 14 at order 3**. The construction uses only nonnegative integers. The lower bound holds even for signed entries whose line sums are merely distinct.

Lean 4.33.1 verifies the construction for **all orders**, including the placement of the cycles for arbitrarily large odd orders. [AllOrders.lean](AllOrders.lean) combines the constructions. [IntegerMinimum.lean](IntegerMinimum.lean) gives the following statements in the namespace `NumberCube`.

- `integer_optimum` produces a nonnegative integer cube with the exact image of the line sums, injectivity and minimum support. Its lower bound allows signed entries, gaps and cancellation.
- `minimum` proves the same minimum when the first integer in the interval can be chosen freely.
- `admissible` establishes that among positive orders, exactly those at least two work. At order one the three directions all read the same entry.

[Shifts.lean](Shifts.lean) proves `any_start` for an arbitrary prescribed integer **a**. Add a at each position with z = (x + y) mod n. Every line gains exactly a. The new support is at most the minimum above plus n². Nonnegative starts preserve nonnegativity. For odd n, `odd_avoids_zero` improves the general lower bound to ⌊3n²/2⌋ + 1 whenever zero is absent. These bounds leave the exact optimum for individual prescribed starts open in general.

## Try the construction

Download and open **Atlas.html** in a browser. It runs offline and covers every order from 2 to 64. At order 47 there are 3,313 occupied cells. The line parallel to z at x = 37 and y = 36 has entries 2,761 and 3,865 at z = 37 and 40. Their sum is 6,626, the largest required sum. All coordinates start at zero. Set **Start at** to −5 and press **Apply**. The same line now has a third contribution of −5 at z = 26. The atlas checks all 6,627 sums and reports 5,358 occupied cells. The viewer accepts starts from −99,999 to 99,999.

With Python 3.10 or later, standard library only, run from this directory

    python3 -B shifted.py 47 0 > example.json
    python3 -B shifted.py 47 -5 > signed.json
    python3 -B shifted.py 47 -5 --check signed.json
    python3 -B replay.py

Each item in the JSON is a pair consisting of three coordinates and a nonzero integer. The checker evaluates all line sums from the supplied data independently of the construction. Omitted cells contain zero. For odd orders at least 47 the generator computes the layout directly, with no solver. The smaller odd orders use stored tables. Even orders use `all_even.build(n)` internally, which requires space for a dense cube. `Note.html` is the print version of the proof, formatted for US Letter paper.

## How to verify the result

1. `validate.py` enumerates lines by their fixed coordinate pairs. It checks the full multiset of sums, support, total weight and deliberately corrupted examples. It covers all orders 2 through 64 and additional even orders through 82.
2. `audit.py` reconstructs each finite piece’s incidence graph, checks every symbolic interval endpoint for arbitrary Q and tests assembled odd orders 47 through 123 and 151, 201, 253 and 301. It rejects an altered constant in each family. The proof uses a finite identity of integer coefficients, independent of those test orders.
3. `replay.py` also verifies the manifest of file digests, matches the 17 saved Math Harness receipts, regenerates the 22 odd-order tables, the geometry tables, the combined Lean source and the affine families, and compares all stored atlas examples with their generators. The receipts record earlier checks on the named sources relative to their imports. The fresh kernel replay below also checks the imports.
4. `shifted.py --test` checks 66 signed or zero-start witnesses, corrupts each one, and checks cancellation and malformed inputs.

| Math Harness records | Formal result |
| --- | --- |
| 75 | [All even orders](SharpEven.lean), including the lower bound against signed cubes from [Distinct.lean](Distinct.lean) |
| 84 | [Sparse certificate checker](Packed.lean) and its [counting proof](Sparse.lean) |
| 89, 87, 88 | Kernel replays of the odd cases 3–27, 29–37 and 39–45 respectively |
| 92 | [Combined finite and even-order theorem](FiniteRange.lean) |
| 90, 91 | [Interval argument](Interval.lean) and [ten label families](Families.lean) valid for every Q ≥ 0 |
| 93 | [Choice of differences](Joining.lean) and [large odd-order parameters](Recipe.lean) |
| 95, 96 | [Mixed coordinate pairs](Crossing.lean), [geometry checker](TilesFiniteCheck.lean) and [finite layouts](TilesFinite.lean) |
| 97, 98 | [From a ring to a cube](Lift.lean) and [assembly of the pieces](Assembly.lean) |
| 99, 100 | [Cyclic indexing](Weights.lean), [weight assignment](Numbering.lean) and [the all-orders theorem](AllOrders.lean) |
| 101, 102 | [Integer formulation](IntegerMinimum.lean) and [prescribed starting sums](Shifts.lean) |

## Rebuild the proof

For a fresh replay use Lean 4.33.1 and the built dependencies of formal-conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, including Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. From a trusted dependency checkout with an absolute path to this directory, run

    lake env python3 -B /absolute/path/to/Certified-number-cubes/replay.py --lean

This rebuilds and replays the 52 local modules in a fresh directory, with up to three concurrent checks. It compares the saved theorem types and checks the axiom lists against propext, Classical.choice and Quot.sound. Allow several minutes and several gigabytes of memory. Review the sources before execution.

For a single-file check, copy `MinimalNumberCubes.lean` into a clean directory with that Mathlib environment. Run the following commands from the directory with Lean and leanchecker on PATH and the dependency paths already on LEAN_PATH.

    lean -DautoImplicit=false MinimalNumberCubes.lean -o MinimalNumberCubes.olean
    LEAN_PATH=".:${LEAN_PATH}" leanchecker -v MinimalNumberCubes

The combined source imports only Mathlib modules. It contains the proofs from 50 modules. Run `python3 -B bundle.py` to regenerate it on standard output. The modular build also runs the two regression files. [Regression.lean](Regression.lean) exercises boundary orders, negative shifts, cyclic wraparound, invalid projections, a changed coordinate, erased pointers and too little scan coverage.

The sparse checker represents a cube as a sum of point masses. For each target k a table names a line and up to two contributing marks. An inverse table proves the chosen lines are distinct. The sum of the two contributions, counting a repeated pointer once, is at least k. Three times the total mass equals the sum of all targets. Hence all inequalities are equalities. The universal lower bound forces support to equal the number of supplied marks. [Neg.lean](Neg.lean) tests a changed weight, repeated pointers, and an insufficient scan depth.

## Further constructions and optional searches

The main proof uses center parameter b from 3 to 9. For b from 6 to 9, `odd.build(n, alternate=True)` uses a second layout in `tables.json` with 18 fewer four-cycles and 12 more six-cycles. It uses label family b − 6. Each alternative center retains the same 37-cell core. On a plane at the shared symbol use four disjoint 3 × 3 arrays with their diagonals removed, followed by b − 6 full 2 × 2 squares. Expand the listed box seeds by cyclic rotation and simultaneous application of the supplied permutation, retaining each distinct box once. The finite checks in `audit.py` verify the complete line graph of each center. A separate, directly searched order-49 example is in `odd49.json`.

To experiment with discovery, use a GNU C++17 compiler with its standard library. These commands write new candidate data to standard output. They are optional.

    g++ -O3 -std=c++17 discover.cpp -o discover
    python3 -B search_labels.py 1
    g++ -O3 -std=c++17 cycles.cpp -o cycles
    python3 -B search_example.py 13

The first search receives only the five parameters and the required cycle sizes. For each proposed edge i + j = k it spends one incidence each at i and j and two at k. A complete assignment spends two at every label. The second search fixes alternate vertices and covers the remaining numbers by triples. Each wrapper verifies the output independently. Searches are bounded and can exhaust their budgets. Failure to find a solution gives no impossibility conclusion.

## Scope and sources

This is independent research related to [MathOverflow 162476](https://mathoverflow.net/questions/162476/). [Dukes and Niezen](https://arxiv.org/abs/2106.12306) proved existence without this support requirement. At publication the [Open Math Agents entry](https://lefttosolve.com/p/mo-162476) was held for statement review and specified the order-two example. No catalog acceptance or priority claim is made.

Digital-ZEL · 27 December 2026
