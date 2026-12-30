# Sparse halves from a five-cycle labeling

SparseHalf.pentagon proves the [Erdős 128](https://www.erdosproblems.com/128) bound for every finite simple graph admitting a map to the five-cycle that sends edges to edges. Empty groups, unequal groups and edge deletions are allowed. The [Left to Solve brief](https://lefttosolve.com/p/Erdos128.erdos_128/agent.txt) already places this class in the known independent-set regime (declaration 119138). This is an explicit construction and standalone Lean proof, with no claim of novelty or full solution. Pentagon.lean includes the previous SparseHalf.rounding source. Compile it alone.

## Argument

Choose a nonadjacent pair of labels maximizing total size s. Each label occurs twice among the five pairs, so 5s ≥ 2N. Write a ≤ b for the two sizes. Choose the neighbor of the smaller group that avoids the larger. Its size d is at least N − 2s since the other two labels form another nonadjacent pair.

Give the chosen pair unit weight. If s is below N/2, distribute the deficit uniformly on the group of size d. The only contributing edges run from this group to the smaller group. Thus unordered cost is at most a(N/2 − s), which is at most s(N − 2s)/4. The slack from N²/50 in this last bound equals (5s − 2N)(10s − N)/100. If s already reaches half, cost is zero. Apply rounding to get at least floor(N/2) vertices.

## Checks

With Lean and Mathlib 4.33.1 on the search path run

    sha256sum -c sources.sha256
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Pentagon.olean Pentagon.lean
    leanchecker -v Pentagon
    python3 -B test.py
    python3 -B pentagon.py <example.json

The separately tested Python implementation takes a label from 0 through 4 per vertex and a list of unordered edges with zero-based endpoints. A labeling is an input. Rejection of one labeling decides nothing about other labelings. The doubled cycle example returns five vertices with two induced edges.
