# Power-of-two cycles in cubic graphs with a seven-cycle factor

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Every nonempty finite simple cubic graph with a spanning partition into seven-cycles contains a simple cycle of length a power of two at least four.

There are no additional restrictions on chords, links between cycles or their arrangement. The theorem also applies to a graph containing such a cubic subgraph. For example, a seven-cycle factor together with a perfect matching disjoint from its rim edges suffices. A seven-cycle factor alone in a graph of higher degree does not supply that matching by definition.

This extends [#78](https://github.com/Digital-ZEL/open-math-agents/pull/78) by including singly chorded cells. Credit to @djinyus for the all-chordless case and the route method in [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64) note 3319356. The general minimum-degree-three conjecture remains outside this result.

## Regions and prescribed turns

Call the given cycles cells. Assume there is no cycle of the required length. The off-rim edges form a perfect matching. Each chord must join vertices at distance two, since distance three gives a square. For chords (i,i+2) modulo seven, adjacent starts give a square and starts at distance two conflict with the matching. Starts must therefore have pairwise distance three, so there are at most two. Label a singly chorded cell D with chord 0–2, and a doubly chorded cell H with chords 0–2 and 3–5.

Take a maximal collection of disjoint pairs of chordless cells joined by at least two edges. A pair together with all its internal links forms a region J. Remaining chordless cells are regions P. Each D and H is its own region. Distinct P regions have at most one link by maximality.

A port is a vertex having a link leaving its region. The cost set of a turn between distinct ports consists of vertex counts of simple internal paths joining them. This counts internal edges plus one outgoing link. Around a circuit of distinct regions, every sum of turn costs gives a simple cycle of that length. Two regions joined by two different links are allowed. In a cost string, each digit gives an alternative, with a through e representing 10 through 14.

Use the following prescriptions, each determined by the entering port and, for P, the phase.

* In each run of P regions, take either exit at successive cyclic distances 1,2,1,1,2,1,…, repeating the block 121. These offer 27 and 36. Distance three gives 45 at an unrestricted closure.
* In D, take either exit whose cost set is 267 or 3467. At entry 1 the exits are 3 and 6. At entry 3 they are 1 and 4. At entry 4 they are 3 and 5. Reflection x ↦ 2−x covers the remaining entries.
* In H, use an exit giving 34567. There is one at every entry, and every unrestricted turn contains 4567.
* In J, use one of the allowed exits below. Fix its labeling for the proof.

Restart the P period at the beginning after **every** D, H or J, independent of the exit used. This permits a switch in D even when it changes the turn cost set.

Label the rims of J from 0 through 6 and 7 through 13. In the internal links column only, subtract 7 from the second endpoint.

| Index | Internal links | Exits excluded from prescription |
|---|---|---|
|0| (0,0), (1,3) |12|
|1| (0,0), (1,3), (3,1) |none|
|2| (0,0), (2,2) |1, 8|
|3| (0,0), (2,2), (3,6) |none|

Rotate one link to (0,0). Grow every matching avoiding links closing a path of 4 or 8 vertices. Every prefix of a valid matching passes. Up to rim symmetries and interchange this gives the listed cases, with equivalent triples. Every entry has an allowed exit with cost set in

    S = {678abc, 5678abcd, 6789abc, 45689bce}.

The pairing calculation in regions.py is reproduced from the earlier work. Each growing matching is considered at every size from two onward, so no assumption of maximum size is used.

## Returns

Take a longest route of distinct regions starting at any entry and respecting the prescriptions. The terminal region has an entry and awaits a turn. Each prescribed exit there links to an earlier region, or the route could be extended. Such a return uses n ≥ 1 prescribed turns from the successor of the landing region through the terminal, plus one unrestricted closing turn in the landing region. Its exit toward the terminal and its landing port are distinct by matching.

Call H and J special in the arithmetic below. We prove the following bounds on returns in a counterexample.

1. No prescribed special is possible, and H cannot be the landing region.
2. There are at most eight prescribed turns.
3. If D occurs anywhere on the circuit, including as the landing region, there are at most four prescribed turns.

The bounds apply also to a return after switching an exit.

## Arithmetic proof of the bounds

Write slack for maximum minus twice minimum. Slack adds under sumsets. Prescribed P costs have slacks 3 and 0, D costs have slacks 3 and 1, H gives 1, and the four J options give 0, 3, 0 and 6. Every closing loses at most three. Successive cost gaps are at most five, so adding any cost set to an integer interval of width at least four fills the interval between the new extremes. An interval starting at m ≥ 4 with slack at least −1 contains a power of two.

**Two or more prescribed specials.** Any two prescribed special sets sum to a full interval of width at least four, except that 45689bce added to itself misses 27. In this exception retain [8,26], already of slack 10. Otherwise add the remaining turns to the full interval. If the final slack is below −1, the prescribed turns have total slack at most one, so all their minima are divisible by three. The closing has slack below −1 and minimum congruent to one modulo three, as verified on all closing sets in audit.py. Thus the final minimum m is one modulo three. A miss with upper end at least 2m−3 requires the preceding power to be m−1, impossible.

**Zero or one prescribed special.** Seven.lean gives a finite state calculation. The state stores a bit for each attainable sum, the next P phase and a kind. Kind 0 has seen only P, kind 1 has seen D but no special, and kind 2 has seen a special. Start from sum zero and allow all three initial phases. Advance the P phase cyclically, or reset on D or a special. Omit a second special by the preceding paragraph. The state overestimates the available choices since it permits both D cost sets at every entry.

For each transition the certificate either supplies an interval witness m ≥ 3 with every bit from m through 2m+2 set, or retains the resulting state in the next list and tests closings. An interval witness is sufficient for every continuation. Its width is at least five, its slack is two, future prescriptions have nonnegative slack, and the mandatory closing raises the minimum above four while losing at most three slack. No states remain after fourteen steps.

The closing tests for retained states are as follows.

* At kind 2, at length at least nine, or at kind 1 with length at least five, test the eight sets 27, 36, 45, 49e, 58ad, 67bc, 689ac, 78ab. Every closing contains one of them.
* In the remaining cases at length five through eight test 267, 3467, 356 and 45. Every D or H closing contains one of these.
* Otherwise test 4567 for H.

These are precisely the exclusions needed for the three bounds. The Python audit checks the containment assertions and recomputes the search with actual cost sets. The numbers of retained states after successive steps are 10, 23, 29, 28, 24, 16, 9, 6, 3, 3, 3, 3, 1, 0.

## Two exits and a switch

The terminal is P or D, each with two prescribed exits. Number the preceding regions backwards from 1. In both returns the landing index is at most eight. An H cannot occur and a J can occur only as the farthest landing. Both exits can land on the same region when the graph allows it.

In switches.py a chain of length n consists of the n preceding regions listed oldest first. Initially take n to be the farther of the two return indices. The oldest region can be P with arbitrary following phase, D with any exit up to reflection, or J with an allowed exit. Its entry is left unconstrained. Every later region is P or D. In P normalize the exit toward the terminal to 0 and the entry to the positive prescribed distance. In D normalize the entry to 1, 3 or 4 and try both exits. If n exceeds four, the farther return rules out D throughout this chain.

The function traps tries P and D at the terminal with every normalized entry and both orders of landing ports. For each return, returns computes all attainable lengths back to its landing, using the actual exit from the immediately preceding region. Discard forced powers. Also reject matching conflicts, repeated links between P regions and any power cycle detected in the resulting graph. Even when there is only one preceding region, both returns are tested.

No pair survives at n = 1. In every surviving pair, region 1 is P or D and its alternative prescribed exit is unused by the returns. Switch to this exit. The following checks exhaust its destination.

* **Original terminal.** Test every port of that region, retaining the original links.
* **Earlier region.** Test every available earlier port. If the new landing is farther back than either original landing, include the extra preceding regions in the chain. A return from region 1 to region n uses n−1 prescribed turns, so n ≤ 9. If D occurs in this extended chain then n ≤ 5. Again only the oldest region can be J.
* **Fresh region.** Replacing the terminal gives another longest route. The replacement cannot return to the discarded terminal because that would extend the route. It must be P or D and have two returns to the shared chain. The P phase is unchanged, even after a switch in D. Try all such pairs with the switched exit and keep both terminals and all their links when testing the union. If a replacement return reaches still farther, extend the chain through its farthest landing, again within the stated bounds.

Thus it suffices to enumerate lengths 1 through 9, allowing D among preceding regions only through length 5. The program allows both terminal types even for longer chains. Extra configurations are harmless. Because it considers all chains, it can test each switch in the chain extending to the farthest landing among the original and switched returns.

For each local graph, cycles.cpp puts in the seven-cycle rims and inserts other edges one at a time. Before inserting an edge it looks for a simple path on 4, 8, 16 or 32 vertices between the endpoints, skipping disconnected pairs. A hit certifies a forbidden cycle. Ignoring larger powers in this rejection test only retains additional candidates. No switch survives, proving the theorem subject to the finite checks.

## Reproduction and scope

Use Linux, Lean 4.33.1, Python 3.10+ and a C++17 compiler. Keep assertions enabled.

    lean Seven.lean
    python3 rebuild.py
    python3 audit.py
    g++ -std=c++17 -O3 -shared -fPIC cycles.cpp -o cycles.so
    python3 switches.py
    python3 example.py

The Math Harness receipt covers the finite Lean arithmetic certificate. The structural proof, graph enumeration, and connection between graph costs and the finite calculation are outside Lean. The script rebuild.py regenerates the table portion of Seven.lean and compares it byte for byte. The switch search visits 109,383 chains with 3,621 surviving pairs before the switch, counting repetitions across chains. The example constructs an 84-vertex cubic graph with all three chord counts and exhibits an eight-cycle.
