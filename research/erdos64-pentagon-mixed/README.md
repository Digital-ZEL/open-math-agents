# Allowing doubled edges on pentagons in mixed induced factors

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Let a nonempty finite simple cubic graph have a spanning partition into induced cycles of length seven or nine. Suppose each pair of cells has at most two links. Contract the cells and merge parallel edges to obtain a simple quotient. If no doubled edge belongs to a quotient cycle of length three or four, the original graph contains a simple cycle of power-of-two length at least four.

This removes the pentagon restriction in [#88](https://github.com/Digital-ZEL/open-math-agents/pull/88). To see a partition newly covered, start with a pentagon and double one edge. Raise every degree to seven by adding bridges, each to a fresh copy of the complete graph on nine vertices with a matching of size four deleted. Attach each bridge at the unmatched vertex, giving it degree nine. Replace each vertex of degree seven or nine by a rim of that size, assigning incident edges bijectively to the rim vertices. The doubled edge is on a pentagon but on no triangle or square in the simplified quotient.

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

**Extra exit.** At a phase-four cell A suppose both ordinary exits, one step either side of the entry, link to the same nine-cell B. Suppose their contacts in B have distance three. Label the entry of A by 1 and the exits by 0 and 2. Label the corresponding contacts in B by 0 and 3. At phase five in B consider the additional exit 4. Reversing both labelings by the reflections x ↦ 2−x and y ↦ 3−y gives the other candidate, originally 8. Use only a candidate passing the pentagon test below. At least one always passes under the counterexample assumption. This extra turn must immediately follow the indicated ordinary turn at A. It is optional, and all ordinary choices remain available. These prescriptions depend only on the route so far and the fixed graph.

Both ordinary exits at the terminal must return to earlier cells. A return gives a circuit with one unrestricted turn at its landing and n prescribed turns, starting at the successor of the landing and ending at the returning cell. The same description holds when we truncate the route and change its last exit. At separation d on a rim of size t use either arc, with costs C(t,d) = {d+1,t−d+1} including one link. Any sum of independent costs gives a simple cycle since the cells are distinct and the links use different vertices.

**Return bound.** Ordinary returns have n ≤ 5. No return can contain a prescribed extra turn.

For a prescribed extra turn in B preceded by a prescribed A, the A cost set is identical on both sides. We may therefore use either link and give B the full set {2,5,6,9}, the union of the costs at separations one and four. These paired choices are disjoint along the circuit. If A is the landing, let u be its landing port and a its rim size. Since the links at 0 and 2 both go to B, and a third link between A and B is impossible, u differs from both. The combined costs of the closing A and initial B are

    (C(a,u) + C(9,4)) ∪ (C(a,|u−2|) + C(9,1)).

Here + means sumset. The value u = 1 is included even if the route begins at A. Any return with a prescribed extra turn uses a doubled edge. A circuit of two cells would need a third link at this pair, since B exits at a different port. Circuits of length three or four are excluded by hypothesis. Hence n ≥ 4 in the extra case.

The slack of a finite set is its maximum minus twice its minimum. It adds under sumsets. The extra cost set has slack five. The phase minima in the table sum to three. The last column is three minus the least cumulative slack of any initial segment starting in that phase, including the empty segment. It suffices to check one period. Any closing turn has slack at least −4. Once an attainable interval starts at m ≥ 3, has width at least six and meets the required slack for the next phase, it suffices for every continuation. Indeed, successive costs differ by at most seven, so the two translates overlap or abut. After any further turns and the closing the resulting interval starts at some a ≥ 5 and ends at least at 2a−1. This includes a power of two.

Pent.lean checks three modes of bit masks. Mode zero starts with bit zero in each phase. A transition shifts by each cost and takes the bitwise union, separately for each type of turn. Adding the four-cost phase-five option changes mode zero to mode one. Mode two starts in phase zero with the combined masks displayed above, so it counts turns after B and the closing is already included. These initial masks are generated from the formula by build.py. The third option in phase five is allowed even without checking its predecessor, which only enlarges the search.

Each step supplies either an interval witness meeting the table threshold, or membership in the next list. In the latter case mode zero tests all seven closings after at least six steps. Mode one tests all seven after at least four. Mode two directly tests the mask after at least three further steps, since B was counted initially. At exactly three steps the certificate also accepts mask 2323574034432, handled next. In mode two an interval witness needs no further closing and has final slack at least three, so a power is still guaranteed. The fifteenth list is empty. The retained counts are

    35 64 97 124 172 155 128 99 65 39 11 2 2 1 0

Five turns really can miss in this sum test. Start at phase zero on rims 9,7,9,7,9 and close at distance one on another nine. The sumset ranges from 14 to 48 and misses both 16 and 32.

### Pentagon test

The file joint.py tries all initial sizes and landing ports and all eight choices of the next three rim sizes at phases 0,1,2. The only mode-two miss at this depth has a = 9, u = 4 and sizes 7,9,9 in order. Forbid candidate 4 if following its link through three distinct further cells of these sizes, using the ordinary distances 1,2,1, can return to A at port 4. These cells must be distinct from A and B. In the same coordinates forbid candidate 8 for a corresponding return to port 7 of A.

Both cannot be forbidden. If both paths exist, normalize the first path's three intermediate rims to have entries zero and exits 1,2,1 respectively. For the other path, at each step try any already present intermediate rim of the right size not yet used by this path, or one fresh rim. For an existing rim try all entry ports and both exit signs. Normalize a fresh rim as before. Allow an existing link to be reused. Only one assignment reaches the final link test and closing it fails. Thus the rule always supplies an exit and eliminates the only arithmetic exception.

In particular, a longest route cannot end with the indicated pair A,B, since the extra exit could neither return nor extend. Nor can it end A,B,Z. Truncate after B and take the extra exit. It cannot go back, so it gives another terminal, possibly Z itself. Both ordinary exits there must return and at most one can reach B by the two-link cap. The other return prescribes the extra turn, which is impossible. This observation applies whenever the two ordinary exits of a phase-four cell lead to the next nine-cell at separation three.

## First switch

Write Z for the terminal and B for its predecessor, now using letters for positions regardless of rim size. At least one ordinary exit of Z returns past B by the two-link cap. Thus B's turn was ordinary. Change it to the other ordinary exit.

In 134 tests this exit is already used by a return from Z. In 78 of them Z is a phase-five nine-cell with its two contacts at distance three. The preceding observation applies to B,Z. In the remaining cases re-enter Z at the returning port j instead of zero. One exit is zero. The other is 2j modulo the rim size, and no landing for it survives. Test every earlier port including those of B, extending the chain to the farthest landing. For an unused switched exit, no additional link to Z survives either. Two possibilities remain.

* If it goes to a fresh cell, replacing Z by that cell gives another longest route. Its exits must also return to the shared prefix. Returning to Z would extend the new route. Test the union of both sets of links.
* If it goes back into the prefix, keep this third return along with the two from Z.

The program first.py performs this test. Index the m preceding cells from oldest to newest. We need at most six, since a terminal return reaches at most five cells back and the switch at B can reach one position farther. Take just enough to include the earliest landing of all the returns. Enumerate lengths one through six, both sizes independently at every position and every starting phase. Normalize each departure to vertex zero and each known entry to the positive prescribed distance by rotation and reflection. Leave the oldest entry unconstrained. If an extra turn occurred earlier, no return can go past it. We may start the enumerated suffix at that cell, with its departure normalized and no entry constraint.

For each terminal size normalize its entry to zero. Reflect so the positive exit lands no later than the negative one. Try all ports, allowing equal landing cells and the immediate predecessor. A replacement terminal has the same phase and may be reflected independently. Its index in the code skips a slot for Z. That slot is isolated during its individual test and has the correct original size in the union. The switched exit at B is twice its prescribed distance in these coordinates.

Of 756 preceding chains, the enumeration records 3,690 pairs counting repeated prefixes. No fresh replacement survives. Thus on every longest route the other ordinary exit of the penultimate cell goes back into the prefix. The backward test leaves 640 cases counting repeated prefixes. Keeping just chains with an actual landing on their oldest cell gives 102 patterns, each on at least four cells.

## Second switch

Let A precede B. Its turn is ordinary since the farthest return includes it. Try the other exit from A while retaining all original links. An existing link may be reused.

* A return strictly before A gives 60 cases counting repetitions, classified below.
* Otherwise append the destination X to the prefix ending at A. It may be discarded or new. Both ordinary exits of X cannot return to this prefix, by enumeration.
* Therefore one exit reaches a cell Y outside the prefix, restoring the original maximum length. By the first switch result the other exit of X goes into the prefix through A. Both exits of Y return to that prefix or X. Try both orders at X and all such returns. In all 72 surviving cases the original B is a phase-five nine-cell with contacts 3 and 6 from A at 0 and 2. This is precisely the forbidden ending A,B,Z above.

The program second_switch.py prepends all sequences of sizes up to a total of eight original cells, including shorter routes. This covers every return since five positions back from A suffice. As before the oldest entry is free and we may truncate at the last extra turn. For every new step try all ports of available discarded cells and a fresh rim of either size with normalized entry. There are 2,540 first extensions counting repetitions.

The 60 backward cases reduce to four suffixes. Write D,C,A,B,Z for the last five cells. Their phases are 4,5,0,1,2. The sizes after D are 7,7,9,7. With each nonterminal departure at zero and each known entry positive, the forward links go to entries 2,1,2,0. Additional links are

    Z2 — Dp,  Z5 — B7,  B4 — A6,  A2 — C3.

For D of size seven, p is 2 or 5. For size nine, p is 3 or 6. Thus every longest route must have this ending.

## Third switch

Switch C from port 0 to 4. The file third.py tests every suffix above, prepending as far as nine original cells in total to cover all possible returns from C. No return strictly before C survives. Append the destination X of this switch. Both ordinary exits of X cannot return to the prefix through C. Try any exit reaching a new route cell Y. Both ordinary exits of Y cannot return to the prefix through X either. Here new route cells can be discarded original cells or fresh ones. The tests include 248 choices through X and 992 through Y, counting repetitions.

Thus an exit of Y would restore maximum length. The replacement must have the same classified form, with X of size seven and Y of size nine. Its normalized C is the reflection x ↦ 4−x of the original C since the entry is 2 and the new departure is 4. Consequently the other exit of X must link to original C port 1, the image of normalized port 3. This port was unused in the original suffix. No such additional link survives. This contradicts maximality.

## Verification and scope

In the local graphs a port cannot carry two distinct links. The function allowed rejects a third link, and for each double checks reachability of its other endpoint within three steps after suppressing that adjacency. Every further rejection is accompanied by a cycle witness. The C++ routine inserts links successively and looks for a path on 4, 8, 16 or 32 vertices between the endpoints of the next link. Python verifies distinct vertices, rim bounds, every adjacency including the closing edge, and the length. Missing a longer cycle would only retain additional cases. The first two switches checked 6,368 witnesses of length four, 66,918 of length eight, 269,752 of length sixteen and 401,190 of length thirty-two, including repetitions.

Run with assertions enabled on Linux using Lean 4.33.1, Python 3.10+ and a C++17 compiler.

    lean Pent.lean
    python3 build.py
    g++ -O3 -std=c++17 -shared -fPIC mixed.cpp -o mixed.so
    python3 joint.py
    python3 second_switch.py   # includes first and third
    python3 regression.py

The Math Harness receipt is for Pent.certificate only. It verifies the finite mask transitions in Lean. The interval induction, reduction from graphs, and graph searches are outside Lean. The script build.py checks the generated Lean file byte for byte using explicit Python sets.
