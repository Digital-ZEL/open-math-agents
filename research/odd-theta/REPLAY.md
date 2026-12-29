# Replaying the odd-side result

The research note is README.md. The minimum formula and inverse lookup are in odd_minimum.py. The main construction needs Python 3.10 or later and the standard library. The optional second construction uses CPython 3.12 and a C++17 compiler. Run the examples from this directory in a clean copy. All indices are zero-based. A sparse array is a list of pairs consisting of a coordinate triple and a nonzero integer.

## Main checks

```bash
sha256sum -c SHA256SUMS
python3 -B check_lean.py
python3 -B -m unittest discover
python3 -B bench_affine.py
python3 -B audit.py symbolic
python3 -B audit.py plateau --jobs 4
python3 -B audit.py sample --jobs 4
python3 -B audit.py outside --jobs 4
python3 -B test_locate.py
python3 -B test_access.py
```

The symbolic check recovers the graph from the triples, verifies all frames, checks positivity coefficient by coefficient and compares the multisets by two general methods. The finite plateau replay covers both signs of every row on odd sides 5 through 81. A shorter check restricted to all eleven finite certificates uses

```bash
python3 -B audit.py plateau --sides 7 9 11 13 15 19 33 37 39 43 51 --jobs 4
```

Two methods sort complete line totals. One sums by projected index, the other slices a dense cube. NumPy is optional. The dense path falls back to Python integers for very large values. The sample check uses odd sides 83 through 127. The outside check exercises zero intervals, upper steps, their transitions, both unbounded tails and reflections on odd sides 51 through 113. A fixed point of the reflection is visited twice in that check.

## Query the construction

```bash
python3 -B odd_minimum.py 5 --start 53
python3 -B odd_minimum.py 71 --support 7562
python3 -B theta.py 71 3787 --formula
python3 -B locate.py 71 3787 18909
python3 -B access.py 71 3787 --line z 69 69
python3 -B access.py 71 3787 --cell 69 69 68
python3 -B staircase.py 71 3788 --check Cube-71-3788.json
python3 -B staircase.py 99 -30000 --formula
```

The direct line and cell queries describe the particular common support in theta.py. A different solution can place the same sum elsewhere. Locate by testing the bounded core, then solving each of 24 arithmetic progressions for its row index. To recover a box from a projected pair, invert d, p or p−d on the retained differences. Only a bounded number of differences are excluded. The inverse map handles the three residual sets and the six permutations in the two-group construction. Finite table sides use the stored positions.

The full generator in staircase.py handles any signed start on odd sides from 51. Its zero and high ranges use earlier constructions. The generator theta.py handles the common range from side five. These programs validate arrays before emitting them. Output size grows quadratically with the side. For huge inputs use the formula or direct queries. The minima for smaller odd sides outside the common range use previous work in the research fork, including the separate obstruction at (5,53).

## Lean sources and review records

Use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and the built dependencies on LEAN_PATH. Run in Bash from a clean copy of the lean directory. Do not rely on objects with matching module names from another build.

```bash
set -euo pipefail
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor IntervalSamples \
         AffineCover ThetaLabels ThetaCore ThetaPositive ThetaFrames ThetaDifferences \
         Decisive RadixTest ProgressionEnergy
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
for f in Band*At*.lean
do
    m=${f%.lean}
    lean -DautoImplicit=false -o "$m.olean" "$f"
    leanchecker -v "$m"
done
```

The Python script check_lean.py does no Lean execution. It checks six fixed dependency digests, the 21 new source manifests and indexed receipt statements, allowed axioms, reconstructed graph, frame and labeling modules, and the encodings of all twelve concrete minima. The separate leanchecker run replays the compiled declarations. The identifiers in receipts are local to the review library. The nine new general records are 1689–1695, 1697 and 1698. The twelve transition records are 1657–1660, 1667–1673 and 1675.

AffineCover proves the soundness of a chain of half-open blocks. ThetaLabels proves universal coverage, ThetaPositive adds simultaneous positivity, and ThetaCore checks how the graph marks occur on actual five-symbol lines. ThetaFrames verifies the 13 finite arrangements. ThetaDifferences proves the required injection and complement counts for any r ≥ 3. The construction that puts these pieces together is written in the paper. The explicit small-side tables are checked numerically. Decisive, RadixTest and ProgressionEnergy prove a criterion for normalized progression families. Python handles interpolation, normalization, congruence arithmetic and counterexample retrieval.

## Optional long-path certificates

There is a second, independent placement on each odd side from 71 through 81. Each recipe stores the order of the support, one successful trial per start and a digest of the decoded table. They keep the release compact. To regenerate a single example and verify the 24 hidden-weight equalities, run

```bash
g++ -std=c++17 -O3 replay.cpp -o replay
python3 -B rebuild.py --example 71 3787 > path71.json
python3 -B staircase.py 71 3787 --check path71.json
python3 -B path_stats.py
```

For all 26,082 rows, allow several hundred megabytes of disk space and time for the deterministic reconstruction. The input format and random choices assume CPython 3.12. The second command can use NumPy to accelerate dense verification.

```bash
python3 -B rebuild.py --jobs 4
python3 -B audit_paths.py --part path --jobs 4
python3 -B audit_paths.py --part rest --jobs 4
```

The two runs cover 52,164 and 260,288 signed evaluations respectively. The second run includes both sides of the constant cutoff and a 41-digit start. The 24 equality examples attain the bound 9+e(n²−3)/2 for the sum of absolute hidden weights at t = L−e. The proof of the general common support does not depend on this optional search.
