# Power-of-two cycles in cubic graphs with a 9-cycle factor

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Every nonempty finite simple cubic graph whose vertices can be partitioned into 9-cycles contains a simple cycle of length a power of two, at least four.

The given cycles need not be induced. This extends [the earlier result](https://github.com/Digital-ZEL/open-math-agents/pull/71) to internal chords. It uses the route idea of @djinyus on the [Left to Solve board](https://lefttosolve.com/p/Erdos64.erdos_64). The full conjecture allows arbitrary graphs of minimum degree three. For example the Petersen graph has ten vertices and has no such partition.

## Local rule

Call the given cycles cells and their vertices ports. The remaining edges form a perfect matching. Call its edges within a cell chords and the others links. Suppose there is no dyadic cycle. Every chord has cyclic distance four. Distance one violates simplicity, distance two gives an 8-cycle and distance three gives a 4-cycle. Each cell has at least one link by odd order.

Starting at an entry port of a cell, we may make the following turns. Use cyclic coordinates relative to the entry at 0. Only ports with an external link can be exits.

* A tries ±2 and ±3. If any of these four ports is a chord endpoint, also try ±1. If in that case both adjacent ports are chord endpoints, also try ±4.
* B tries ±1. For each sign for which that neighbor is a chord endpoint, also try distance two on the same side.

A cost counts the edges of a simple path within the cell from entry to exit, plus one outgoing link. The two bare arcs at distance d give d+1 and 10−d. Digits in each word below are alternative costs. At least one word in the corresponding row is available.

| Turn | Distance | Guaranteed choices |
|---|---|---|
| A | 2 or 3 | 38 or 47 respectively |
| A | 1 | 259 or 269 |
| A | 4 | 456789 |
| B | 1 | 29 |
| B | 2 | 3678 |

For example, when both neighbors carry chords, the old adjacent-exit rule may stall. The extra turns use paths that include a chord. The script local.py enumerates all 34 disjoint distance-four chord sets avoiding the entry (including the empty set and sets that might already give a forbidden cycle). It enumerates simple internal paths and verifies the table and the normalized witness chords below.

## Return bound

Choose a longest route through distinct cells consisting of complete AB pairs of turns, traversing one link after each turn. Start at any link port without using its link. Zero pairs are allowed. Index the route backwards, from cell 0 at the endpoint. A candidate A exit there either links directly into the route or enters an outside cell. In that outside cell every candidate B exit must link into the original route, otherwise we could extend by a complete pair.

A direct return to cell j uses j prescribed turns before the closing turn in cell j. A return via an outside cell uses j+1 prescribed turns. The prescribed turns alternate, possibly beginning at either phase when read around the circuit. The closing ports are distinct by matching. In particular a return via an outside cell to cell 0 uses two distinct links. Each circuit visits distinct cells so choices of internal paths are independent and concatenate to a simple cycle.

Group the prescribed turns into h pairs, each with one A and one B, plus at most one extra turn. Order is immaterial in adding the costs. For each h from zero through eleven, Chord.lean supplies a list of bit masks s_h. Bit k denotes cost k. Each actual set of sums for h pairs contains an entire listed mask, by induction. The initial mask represents {0}. For every listed mask and every A,B choice, the shifted union contains some mask at the next level. This is the covers check. The closes check proves that at levels 5 through 10, adding an optional extra turn and any bare closing turn permits 16, 32, 64 or 128.

Each of the five masks at level 11 contains an interval [m,2m+5]. Adding any turn to such a wide interval leaves a full interval between the extreme sums because the shifts differ by at most seven. The upper endpoint minus twice the lower changes by max(costs)−2 min(costs). This is at least −1 for A, 2 for B and −4 for a bare closing turn. The extra turn and closing turn can therefore use at most five units of slack. The result contains [a,2a] for some a ≥ 4, hence a power of two. This handles every larger h. Consequently **no return can have j ≥ 10**.

For direct returns with j=9 there is an extra A turn. The remaining case can be checked by adding one A and a bare closing turn to each mask at level 4. The extra assertion is included in the certificate. Thus every target has j ≤ 8.

## Exhaustion of the remaining endings

The solver verify.cpp searches for any way all the required exits could be blocked. Cells 0 through 8 correspond to route indices. Cells 9 through 14 represent distinct outside cells in order of discovery. Six suffice because there are at most six A exits. Rotation fixes each first contact at port 0. Start with either the terminal alone or its entry linked to port 0 of cell 1. The starting port of a zero-pair route may be left free in this relaxation.

Process pending ports as follows.

1. A known partner is reused. At an unmatched port try every legal free partner in the exposed route, an internal chord of distance four, or, for a terminal exit, an existing or new outside cell. Include the older targets described below. When a terminal exit leads outside, add the B tests at that entry, even if that cell has been seen before.
2. For each pending port enumerate simple paths starting there in the exposed graph. Reject any partner reachable at length one less than a dyadic length. The largest represented graph has 135 vertices, so powers through 128 suffice. This also detects cycles visiting a single cell several times at different ports.
3. If a link needs to go beyond the oldest exposed route cell i, reveal its entry and the preceding link to cell i+1. The exit of cell i is already 0. Reflection puts the entry at its positive distance d. The phase is A for i odd and B for i even. Try all rows in first or second. A row starts with d and lists pairs of endpoints of necessary witness chords. Distance one in A requires at least one chord, so all distance-four chords avoiding 0 and 1 are tried individually. For A at distance four, the two neighbors 3 and 5 are chorded, forcing 5–1 and either 3–7 or 3–8. For B at distance two, port 1 is joined to 5 or 6. Other chords can be omitted. No older cell has previously been used as a source of pending tests, so any occupied port there is already externally matched.
4. Try landing at each free nonzero port of the newly exposed cell, or continue farther. For pruning, take the lengths of all currently known simple paths from the pending port to the proposed entry and add one for the new link. The function possible tries closing with both bare arcs at each possible distance or appending each allowed turn word and continuing, up to index eight. If every word forces a power, discard the branch. This is safe because the new cells are distinct from all vertices of those paths. Ignoring paths added by new witness chords can only weaken this test.

Every counterexample would give a branch with an empty pending list. Neither initial state has such a branch. This contradiction proves the theorem subject to the finite checks.

## Reproduction

Use Lean 4.33.1, Python 3 with assertions enabled, and a C++17 compiler.

```sh
lean Chord.lean
python3 local.py
g++ -std=c++17 -O3 -Wall -Wextra -pedantic verify.cpp -o /tmp/chord-check
/tmp/chord-check > /tmp/chord-result
diff -u expected.txt /tmp/chord-result
```

Columns in expected.txt give the starting route index, recursive search calls and admitted backward extensions. The program also checks that a weakened one-exit test admits a survivor. Python checks the costs independently by direct set addition. Chord.json and receipt.json document the Math Harness replay. The Lean certificate covers finite arithmetic. The graph argument, local paths and search are computer-assisted outside Lean.
