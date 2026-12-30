# Double links between induced seven- and nine-cycles

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Let a nonempty finite simple cubic graph have a spanning partition into induced cycles of length seven or nine. Suppose each pair of cells has at most two links. Contract the cells and merge parallel edges to obtain a simple quotient. If no doubled edge belongs to a quotient cycle of length three, four or five, the original graph contains a simple cycle of power-of-two length at least four.

This extends [#87](https://github.com/Digital-ZEL/open-math-agents/pull/87). There is no restriction on short quotient cycles consisting entirely of single links. For example take two copies of the complete graph on ten vertices with the three edges of a triangle removed in each. Join one degree-seven vertex of each copy to its counterpart with two edges. Replace vertices of degrees seven and nine by cycles of those sizes and assign incident edges bijectively to their vertices. The doubled edge becomes a bridge after merging, and each copy still has triangles.

Credit to @djinyus for the induced-heptagon case and route idea in [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64) note 3319356. See also [#85](https://github.com/Digital-ZEL/open-math-agents/pull/85) for unrestricted links when every nine-cell has a chord. Arbitrary mixed factors and the general conjecture remain open.

## Six phases

Assume no such cycle exists. Each vertex has one link leaving its rim, and all links form a matching. Start a route at any vertex in any cell and phase. Given the entry vertex, ordinarily choose either of the two exits at the prescribed cyclic distance, traverse its link, and advance the phase by one modulo six. A route visits distinct cells. Choose one with the largest possible number of cells. Its terminal cell has an entry but no chosen exit.

| Phase | Seven distance | Nine distance | Minimum slack | Required slack before phase |
|---|---|---|---|---|
|0|1|1|3|3|
|1|1|2|2|5|
|2|2|1|0|7|
|3|3|4|−4|7|
|4|1|1|3|3|
|5|2|3|−1|4|

**Extra exit.** At a phase-four cell A suppose both ordinary exits, one step either side of the entry, link to the same nine-cell B. Suppose their contacts in B have distance three. Label the entry of A by 1 and the exits by 0 and 2. Label the corresponding contacts in B by 0 and 3. At phase five in B allow the additional exit 4. Either choice of labeling is allowed. This extra turn must immediately follow the indicated ordinary turn at A. It is optional, and all ordinary choices remain available. These prescriptions depend only on the route so far and the fixed graph.

Both ordinary exits at the terminal must return to earlier cells. A return gives a circuit with one unrestricted turn at its landing and n prescribed turns, starting at the successor of the landing and ending at the returning cell. The same description holds when we truncate the route and change its last exit. At separation d on a rim of size t use either arc, with costs C(t,d) = {d+1,t−d+1} including one link. Any sum of independent costs gives a simple cycle since the cells are distinct and the links use different vertices.

**Return bound.** Ordinary returns have n ≤ 5. No return can contain a prescribed extra turn.

For a prescribed extra turn in B preceded by a prescribed A, the A cost set is identical on both sides. We may therefore use either link and give B the full set {2,5,6,9}, the union of the costs at separations one and four. These paired choices are disjoint along the circuit. If A is the landing, let u be its landing port and a its rim size. Since the links at 0 and 2 both go to B, and a third link between A and B is impossible, u differs from both. The combined costs of the closing A and initial B are

    (C(a,u) + C(9,4)) ∪ (C(a,|u−2|) + C(9,1)).

Here + means sumset. The value u = 1 is included even if the route begins at A. Any return with a prescribed extra turn uses a doubled edge. A circuit of two cells would need a third link at this pair, since B exits at a different port. Longer circuits of length at most five are excluded by hypothesis. Hence n ≥ 5 in the extra case.

The slack of a finite set is its maximum minus twice its minimum. It adds under sumsets. The extra cost set has slack five. The phase minima in the table sum to three. The last column is three minus the least cumulative slack of any initial segment starting in that phase, including the empty segment. It suffices to check one period. Any closing turn has slack at least −4. Once an attainable interval starts at m ≥ 3, has width at least six and meets the required slack for the next phase, it suffices for every continuation. Indeed, successive costs differ by at most seven, so the two translates overlap or abut. After any further turns and the closing the resulting interval starts at some a ≥ 5 and ends at least at 2a−1. This includes a power of two.

Repeat.lean checks three modes of bit masks. Mode zero starts with bit zero in each phase. A transition shifts by each cost and takes the bitwise union, separately for each type of turn. Adding the four-cost phase-five option changes mode zero to mode one. Mode two starts in phase zero with the combined masks displayed above, so it counts turns after B and the closing is already included. These initial masks are generated from the formula by build.py. The third option in phase five is allowed even without checking its predecessor, which only enlarges the search.

Each step supplies either an interval witness meeting the table threshold, or membership in the next list. In the latter case mode zero tests all seven closings after at least six steps. Mode one tests all seven after at least five. Mode two directly tests the mask after at least four further steps, which covers n ≥ 5 because B was counted initially. In mode two an interval witness needs no further closing and has final slack at least three, so a power is still guaranteed. The fifteenth list is empty. The retained counts are

    35 64 97 124 172 155 128 99 65 39 11 2 2 1 0

Five turns really can miss in this sum test. Start at phase zero on rims 9,7,9,7,9 and close at distance one on another nine. The sumset ranges from 14 to 48 and misses both 16 and 32.

## First switch

Write Z for the terminal and B for its predecessor. In letter names here B need not have size nine. Use the two ordinary terminal exits. At least one returns past B, since returning twice to B would give three links. Thus B's chosen turn was ordinary. Change it to the other ordinary exit. First test whether the new port is already used by a terminal return, or could lead to any port of Z. No such case survives. There are two remaining possibilities.

* If it goes to a fresh cell, replacing Z by that cell gives another longest route. Its exits must also return to the shared prefix. Returning to Z would extend the new route. Test the union of both sets of links.
* If it goes back into the prefix, keep this third return along with the two from Z.

The program first.py performs this test. Index the m preceding cells from oldest to newest. We need at most six, since a terminal return reaches at most five cells back and the switch at B can reach one position farther. Take just enough to include the earliest landing of all the returns. Enumerate lengths one through six, both sizes independently at every position and every starting phase. Normalize each departure to vertex zero and each known entry to the positive prescribed distance by rotation and reflection. Leave the oldest entry unconstrained. If an extra turn occurred earlier, no return can go past it. We may start the enumerated suffix at that cell, with its departure normalized and no entry constraint.

For each terminal size normalize its entry to zero. Reflect so the positive exit lands no later than the negative one. Try all ports, allowing equal landing cells and the immediate predecessor. A replacement terminal has the same phase and may be reflected independently. Its index in the code skips a slot for Z. That slot is isolated during its individual test and has the correct original size in the union. The switched exit at B is twice its prescribed distance in these coordinates.

Of 756 preceding chains, the enumeration records 2,794 pairs counting repeated prefixes. No fresh replacement survives. Thus on every longest route the other ordinary exit of the penultimate cell goes back into the prefix. The backward test leaves 332 cases counting repeated prefixes. Keeping just chains with an actual landing on their oldest cell gives 46 patterns. Each has at least four cells, and neither terminal exit returns to the penultimate cell. Both properties are checked in first.py.

## Second switch

Write A for the cell before B. Its turn is ordinary since the farthest return in the pattern includes it. Retain the original links, but try the other exit from A. This exit may already be among the returns. The code second_switch.py handles that possibility by allowing reuse of an existing edge. Its tests are as follows.

1. A link back into the prefix strictly before A would itself be a return. No candidate survives.
2. Otherwise append its destination X to the prefix ending at A. This may be a discarded cell or an entirely new cell. Test whether both exits of X go into the prefix through A. No such assignment survives.
3. Consequently some exit of X reaches a cell Y outside that prefix and distinct from X. Appending it restores the original maximum length. By the first switch result applied to this new longest route, the **other** exit of X must go into the prefix through A. Both exits of Y also go into that prefix, by the just-proved property of terminal returns. Test both orders at X and every possible pair at Y. The surviving cases are treated below.

For completeness, the new links can reach at most five positions back from their respective sources. Thus at most eight original cells are needed, counting Z, B and A. For each of the 46 patterns prepend every possible sequence of rim sizes up to this total, including no added cells. Extend the phase backwards and fix the formerly unknown entry by the same normalization. This covers shorter routes too. The oldest entry remains free. As before we stop prepending at the most recent extra turn if there is one. The code tests 1,312 first extensions counting repetitions. At each step it tries all ports of previously represented cells outside the retained prefix as well as a fresh rim of either size with normalized entry zero. The phase depends on position alone. There are 42 surviving second-switch tests. In every one, the **original** route has A and B both of size nine with B in phase five. The original links from A at 0 and 2 lead to B at 3 and 6 respectively, with A entered at 1. The second_switch.py assertions use the original pattern coordinates shifted by the number of prepended cells.

Return to that original route. Relabel the two B contacts as 0 and 3. The extra exit 4 is now available at B. It cannot lead to any earlier cell since that would make a return with a prescribed extra turn. Otherwise take its destination as the new terminal, even if it is Z itself. Both ordinary exits must return. At most one can go to B because of the two-link cap. The other return contains the prescribed extra turn, a contradiction.

## Verification and scope

In the local graphs a port cannot carry two distinct links. The function allowed rejects a third link, and for each double checks reachability of its other endpoint within four steps after suppressing that adjacency. Every further rejection is accompanied by a cycle witness. The C++ routine inserts links successively and looks for a path on 4, 8, 16 or 32 vertices between the endpoints of the next link. Python verifies distinct vertices, rim bounds, every adjacency including the closing edge, and the length. Missing a longer cycle would only retain additional cases. The run checked 3,848 witnesses of length four, 38,328 of length eight, 195,286 of length sixteen and 249,434 of length thirty-two, including repetitions.

Run with assertions enabled on Linux using Lean 4.33.1, Python 3.10+ and a C++17 compiler.

    lean Repeat.lean
    python3 build.py
    g++ -O3 -std=c++17 -shared -fPIC mixed.cpp -o mixed.so
    python3 second_switch.py
    python3 regression.py

The Math Harness receipt is for Repeat.certificate only. It verifies the finite mask transitions in Lean. The interval induction, reduction from graphs, and two switch searches are outside Lean. The script build.py checks the generated Lean file byte for byte using explicit Python sets.
