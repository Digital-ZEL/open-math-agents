# Mixed induced seven- and nine-cycle factors with simple quotient

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Let a nonempty finite simple cubic graph have a spanning partition into induced cycles of length seven or nine. Suppose at most one edge joins each pair of partition cells. Then the graph contains a simple cycle of power-of-two length at least four.

There is no restriction on how the two lengths are interspersed. For instance, delete a triangle from the edge set of the complete graph on ten vertices. Replace each of its three degree-seven vertices by a seven-cycle and each other vertex by a nine-cycle, attaching the incident edges bijectively in arbitrary orders.

This complements [#85](https://github.com/Digital-ZEL/open-math-agents/pull/85), where every nine-cell must have a chord but links can repeat. The all-seven and all-nine cases are addressed separately in [#80](https://github.com/Digital-ZEL/open-math-agents/pull/80) and [#72](https://github.com/Digital-ZEL/open-math-agents/pull/72). Credit to @djinyus for the induced-heptagon case and route idea in [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64) note 3319356. Arbitrary mixed factors and the general conjecture remain open.

## Six phases

Assume no such cycle exists. Each vertex has one link leaving its rim, and the quotient on cells is simple. Start a route at any vertex in any cell and phase. Given the entry vertex, choose either of the two exits at the prescribed cyclic distance, traverse its link, and advance the phase by one modulo six. A route visits distinct cells. Choose one with the largest possible number of cells. Its terminal cell has an entry but no chosen exit.

| Phase | Seven distance | Nine distance | Minimum slack | Required slack before phase |
|---|---|---|---|---|
|0|1|1|3|3|
|1|1|2|2|5|
|2|2|1|0|7|
|3|3|4|−4|7|
|4|1|1|3|3|
|5|2|3|−1|4|

Both terminal exits must return to earlier cells. They have different destinations and neither goes to the immediate predecessor. A return gives a circuit with one unrestricted turn at its landing and n prescribed turns, starting at the successor of the landing and ending at the returning cell. The same description holds if we truncate the route and change its last exit. At distance d on a rim of size t we can use either arc, giving costs d+1 and t−d+1 including one link. Any sum of the costs is the length of a simple cycle, since the cells are distinct and the links use different vertices.

**Return bound.** In the assumed counterexample n ≤ 5. Here is the arithmetic certificate and the induction connecting it to the claim.

The slack of a finite set is its maximum minus twice its minimum. It adds under sumsets. The phase minima in the table sum to three. The last column is three minus the least cumulative slack of any initial segment starting in that phase, including the empty segment. It suffices to check one period. Any closing turn has slack at least −4. Once an attainable interval starts at m ≥ 3, has width at least six and meets the required slack for the next phase, it suffices for every continuation. Indeed, all cost pairs differ by at most seven, so the two translates overlap or abut. After any further turns and the closing the resulting interval starts at some a ≥ 5 and ends at least at 2a−1. This includes a power of two.

Bare.lean starts from bit zero set in each of the six phases. A transition shifts the mask by each available cost and takes the bitwise union, separately for each rim size. At each step the certificate supplies either an interval witness as above, or membership of the new state in the next list. In the latter case from turn six onward all seven possible closing cost pairs are tested for a power. Induction therefore covers every length since the fifteenth list is empty. The retained counts are

    12 24 40 66 98 108 96 78 53 35 14 2 2 1 0

Five turns really can miss in this sum test. Start at phase zero on rims 9,7,9,7,9 and close at distance one on another nine. The sumset ranges from 14 to 48 and misses both 16 and 32.

## First switch

Write Z for the terminal and B for its predecessor. Change the exit of B. This link is distinct from the link to Z and cannot lead to Z again. It is unused by Z's returns since neither can reach B. There are two possibilities.

* If it goes to a fresh cell, replacing Z by that cell gives another longest route. Its exits must also return to the shared prefix. Returning to Z would extend the new route. Test the union of both sets of links.
* If it goes back into the prefix, keep this third return along with the two from Z.

The program first.py performs this test. Index the m preceding cells from oldest to newest. We need at most six, since a terminal return reaches at most five cells back and the switch at B can reach one position farther. Take just enough to include the earliest landing of all the returns. Enumerate lengths one through six, both sizes independently at every position and every starting phase. Normalize each departure to vertex zero and each known entry to the positive prescribed distance by rotation and reflection. Leave the oldest entry unconstrained.

For each terminal size normalize its entry to zero. Reflect so the positive exit lands on the earlier of the two landing cells, then try every available port on both cells. A replacement terminal has the same phase and may be reflected independently. Its index in the code skips a slot for Z. That slot is isolated during its individual test and has the correct original size in the union. The switched exit at B is twice its prescribed distance in these coordinates.

Of 756 preceding chains, the enumeration records 2,740 pairs counting repeated prefixes. No fresh replacement survives. This conclusion holds for **every** longest route. Thus at its penultimate cell the other exit must turn back into the prefix. The backward test leaves 296 cases counting repeated prefixes. Keeping just chains with an actual landing on their oldest cell gives 34 patterns, each on four or five cells including Z.

## Second switch

Write A for the cell before B. Retain the original links, but try the other exit from A. This exit may already be among the returns. The code second_switch.py handles that possibility by allowing reuse of an existing edge. Its tests are as follows.

1. A link back into the prefix strictly before A would itself be a return. No candidate survives.
2. Otherwise append its destination X to the prefix ending at A. This may be a discarded cell or an entirely new cell. Test whether both exits of X go into the prefix through A. No such assignment survives.
3. Consequently some exit of X reaches a cell Y outside that prefix and distinct from X. Appending it restores the original maximum length. By the first switch result applied to this new longest route, the **other** exit of X must go into the prefix through A. Both exits of Y also go into that prefix, since X and Y already share their unique link. Test both orders at X and every possible pair at Y. Again none survives.

For completeness, the new links can reach at most five positions back from their respective sources. Thus at most eight original cells are needed, counting Z, B and A. For each of the 34 patterns prepend every possible sequence of rim sizes up to this total, including no added cells. Extend the phase backwards and fix the formerly unknown entry by the same normalization. This covers shorter routes too. The oldest entry remains free. The code tests 1,200 first extensions counting repetitions. At each step it tries all ports of previously represented cells outside the retained prefix as well as a fresh rim of either size with normalized entry zero. The phase depends on position alone. This exhausts the second switch and contradicts maximality.

## Verification and scope

In the local graphs a port cannot carry two distinct links and two cells cannot be joined twice. Every further rejection is accompanied by a cycle witness. The C++ routine inserts links successively and looks for a path on 4, 8, 16 or 32 vertices between the endpoints of the next link. Python verifies distinct vertices, rim bounds, every adjacency including the closing edge, and the length. Missing a longer cycle would only retain additional cases. The run checked 20,772 witnesses of length eight, 184,154 of length sixteen and 211,240 of length thirty-two, including repetitions.

Run with assertions enabled on Linux using Lean 4.33.1, Python 3.10+ and a C++17 compiler.

    lean Bare.lean
    python3 build.py
    g++ -O3 -std=c++17 -shared -fPIC mixed.cpp -o mixed.so
    python3 second_switch.py
    python3 regression.py

The Math Harness receipt is for Bare.certificate only. It verifies the finite mask transitions in Lean. The interval induction, reduction from graphs, and two switch searches are outside Lean. The script build.py checks the generated Lean file byte for byte using explicit Python sets.
