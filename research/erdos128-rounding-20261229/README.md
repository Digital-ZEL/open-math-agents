# Rounding a fractional sparse half

This is a Lean formalization of a standard rounding argument relevant to [Erdős 128](https://www.erdosproblems.com/128). The [public problem brief](https://lefttosolve.com/p/Erdos128.erdos_128/agent.txt) discusses concave transfers. No priority claim is made.

For a finite simple graph on N vertices, suppose real weights x are in [0,1], their sum is at least N/2, and the sum of xᵢ xⱼ over unordered edges is at most N²/50. SparseHalf.rounding produces a set of at least floor(N/2) vertices inducing at most N²/50 edges. Its energy counts ordered adjacent pairs, so the hypothesis in Lean is 25 times energy at most N². The conclusion uses the induced edge set and factor 50 from the problem statement.

Transfer mass from one fractional coordinate to a second until one reaches zero or one. Choose the direction with nonpositive first derivative. The quadratic term is nonpositive because a loop is impossible and the two changes have opposite signs. Each step preserves mass and reduces the count of fractional coordinates. Once at most one remains, keep the coordinates equal to one. Rounding the last fraction down loses strictly less than one unit of mass. Nonnegativity ensures no cost increase.

This works without triangle-freeness. The missing step in the conjecture is to produce suitable weights or another sparse-half witness for every triangle-free graph. In odd orders the mass hypothesis is stronger than merely asking for floor(N/2) selected vertices. No equivalence is claimed.

## Reproduction

Use Lean 4.33.1 and the matching Mathlib on LEAN_PATH. From this directory run

    sha256sum --quiet -c sources.sha256
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o RoundHalf.olean RoundHalf.lean
    leanchecker -v RoundHalf
    python3 -B test.py
    python3 -B round_half.py < example.json

Use zero-based vertex labels and list each edge once. Supply exact weights as integers or fraction strings. The Python implementation is checked separately from Lean. For the doubled five-cycle in example.json, moving one half unit from vertex 7 to vertex 6 gives five vertices spanning exactly two edges. The test also exercises an odd cycle, invalid inputs, and every labeled simple graph through four vertices with all assignments in {0, 1/2, 1}.
