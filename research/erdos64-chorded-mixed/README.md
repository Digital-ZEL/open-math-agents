# Seven-cycles and chorded nine-cycles in cubic graphs

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Suppose a nonempty finite simple cubic graph has a spanning partition into cycles of lengths seven and nine. If every nine-cycle has at least one chord, the graph contains a simple cycle of length a power of two at least four. The seven-cycles may have arbitrary chords, and there is no restriction on links between cells.

This removes the last link hypothesis of [#84](https://github.com/Digital-ZEL/open-math-agents/pull/84). The key changes are a new class of paired regions, a test of both ways to enter one terminal heptagon, and a direct check for returns to a doubly chorded nonagon.

Credit to @djinyus for the earlier induced-heptagon case and route method in [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64) note 3319356. The unrestricted mixed case and the general conjecture remain open.

## Regions and prescribed turns

Call the given cycles cells, using T for a singly chorded nine-cycle and N for a doubly chorded nine-cycle. Assume there is no cycle of the required length. The off-rim edges form a perfect matching. On a seven-cycle each chord must join vertices at distance two, since distance three gives a square. For chords (i,i+2) modulo seven, adjacent starts give a square and starts at distance two conflict with the matching. Starts must therefore have pairwise distance three, so there are at most two. Label a singly chorded cell D with chord 0–2, and a doubly chorded cell H with chords 0–2 and 3–5.

Call a seven-cell with no chord bare. First take a maximal collection of disjoint pairs satisfying any of the following criteria.

* A T and a bare seven-cell, D or another T with at least three links between the two cells.
* A T and an N with at least two links.

Each such pair together with all its internal links is a region R. Next, among remaining bare seven-cells, take a maximal collection of disjoint pairs joined by at least two links, again including every internal link in each region J. The remaining cells are individual regions, with P denoting an unpaired bare seven-cell. Unless speaking about the original cells, T, N, D and H now denote individual regions.

Distinct P regions have at most one link. A T has at most one link to any N, and at most two links to any D, T, P or constituent of J, by maximality at the first stage. There is no need for bounds on links to R.

A port is a vertex having a link leaving its region. The cost set of a turn between distinct ports consists of vertex counts of simple internal paths joining them. This counts internal edges plus one outgoing link. Around a circuit of distinct regions, every sum of turn costs gives a simple cycle of that length. Two regions joined by two different links are allowed. In a cost string, each digit gives an alternative, with a through h representing 10 through 17.

Use the following prescriptions, each determined by the entering port and, for P, the phase.

* In each run of P regions, take either exit at successive cyclic distances 1,2,1,1,2,1,…, repeating the block 121. These offer 27 and 36. Distance three gives 45 at an unrestricted closure.
* In D, take either exit whose cost set is 267 or 3467. At entry 1 the exits are 3 and 6. At entry 3 they are 1 and 4. At entry 4 they are 3 and 5. Reflection x ↦ 2−x covers the remaining entries.
* In H, use an exit giving 34567. There is one at every entry, and every unrestricted turn contains 4567.
* In J, follow the rule below, including the alternative exits. Fix its labeling for the proof.

Restart the P period at the beginning after **every** D, H, J, R, T or N, independent of the exit used. This permits a switch in D even when it changes the turn cost set.

Label the rims of J from 0 through 6 and 7 through 13. In the internal links column only, subtract 7 from the second endpoint.

| Index | Internal links | Exits excluded from prescription |
|---|---|---|
|0| (0,0), (1,3) |12|
|1| (0,0), (1,3), (3,1) |none|
|2| (0,0), (2,2) |1, 8|
|3| (0,0), (2,2), (3,6) |none|

Rotate one link to (0,0). Grow every matching avoiding links closing a path of 4 or 8 vertices. Every prefix of a valid matching passes. Up to rim symmetries and interchange this gives the listed cases, with equivalent triples. Every entry has an ordinary allowed exit with cost set in

    S = {678abc, 5678abcd, 6789abc, 45689bce}.

The pairing calculation in regions.py is reproduced from the earlier work. Each growing matching is considered at every size from two onward, so no assumption of maximum size is used.

## Nine-cycle turns

A nonagon chord has distance four since distances two and three give an eight-cycle and a square respectively. The file nonagons.py enumerates disjoint distance-four chord sets, rejecting a chord if a path on four or eight vertices already joins its ends. No valid placement has three or more chords. Up to symmetry the only surviving two-chord placement is 0–4 and 2–6. Its ports are 1,3,5,7,8.

For T normalize the chord to 0–4. Prescribe the two exits offering 259, 269 or 3678. At entry 1 take exits 2 and 8. At 2 take 1 and 3. At 5 take 3 and 6. At 6 take 5 and 7. Reflection x ↦ 4−x modulo nine covers the other entries. The two potentially troublesome closing sets 567 and 568 mean, respectively, simple internal paths on five, six or seven vertices and on five, six or eight vertices.

For N use V = 35678 from every entry except 3. The port pairs 1–8 and 5–7 realize V. At entry 3, exits 1 and 5 both give U = 34678, while exits 7 and 8 give L = 456789. Use the following rule.

* If the immediately preceding region is T, J or a P using distance two, choose U, avoiding any exit that leads straight back to that region without making a power-of-two cycle.
* In all other cases choose L.

At least one U exit remains when needed. For T the link to N is unique by the first pairing step. For J the finite check in extension.py finds at most one bad landing port for each allowed J exit. For P the only bad closing cost is 36. Two bad landings would use the two ports at distance two from its exit. Their mutual distance is three, offering 45. Joining those two return links through N uses the turn 1–5 with costs 456789, giving eight. Hence both cannot be bad. The rule depends only on the route so far and the fixed graph.

## Choosing exits in paired regions

Call ordinary turns 678abc and 6789abc neutral. All other ordinary J turns have positive slack, where slack is maximum minus twice minimum. Only use exits allowed by the table, even when taking an alternative turn.

If the preceding turn was not a neutral J turn, take any ordinary turn. Otherwise apply the following priorities.

1. Take an ordinary positive-slack turn if available.
2. If two ordinary exits lie on the same constituent seven-cycle, look at the T immediately before the trailing run of neutral turns, if there is one. Choose an exit avoiding a return to that T with closing cost set 567 or 568. Both exits cannot be bad. For each fixed T departure port, if there are two such closing ports they are adjacent on T. The two exits in J always admit a path on two or six vertices, possibly using both rims. Combining this with the adjacent T ports gives a square or an eight-cycle. The final loop in joint.py checks the actual cost sets.
3. In the remaining case take an alternative turn from the list below. Choose one for which no continuation with ordinary prescriptions can return to the immediately preceding J without yielding a power of two. Here it suffices to consider ordinary turns outside R, since a prescribed R always forces a power as proved below. The existence proof follows below.

    279c, 589ad, 489ae, 4569be, 36ab, 578abd, 459a

The rule depends only on the prefix and the graph. An alternative also resets the P phase. In particular no circuit returning to T with closing 567 or 568 can have two or more prescribed turns all neutral J, since at its final turn the rule either changes the cost set or avoids that T.

## Choosing exits in R

Use pairs.py and joint.py for the following finite choices. The first rim is the partner and the second is T. Fix the normalized chords described above, using separate rotations and reflections. For a bare partner move a first link to port zero on its rim. Grow all matchings between free ports, discarding an edge only when it closes a simple path on 4, 8 or 16 vertices. These tests are necessary in every prefix of a valid matching. Inspect every size meeting the pairing threshold. The resulting labeled lists have 108 bare triples, 16 D triples, 64 T triples, 8 T quadruples and 26 N doubles. None has zero external ports. The file independent.py cross-checks the list by subsets and bijections, using the C++ cycle detector and an independent iterative search for port costs. Once a size is empty, larger matchings are impossible by deletion. For each entry use the first exit in increasing vertex order satisfying both tests in pick.

* The prescribed set contains [i,2i+2] for some i ≥ 3, or is one of 689abcde, 45789abcdfg, 45789abcdef, 5789abcdef, 5678abcdef, 56789acdefgh.
* Every possible closing set from the exit has nonnegative slack, gaps at most five and passes the ordinary continuation test below.

These choices exist at every entry. There are 175 distinct closing sets from the chosen exits. For the six exceptions, nonnegative slack and successive gaps at most five are checked directly. For an interval choice we may simply discard the other values of that prescription. All closing tests still use the actual closing sets.

## Returns

Take a longest route of distinct regions starting at any entry and respecting the prescriptions. The terminal region has an entry and awaits a turn. Each prescribed exit there links to an earlier region, or the route could be extended. Such a return uses n ≥ 1 prescribed turns from the successor of the landing region through the terminal, plus one unrestricted closing turn in the landing region. Its exit toward the terminal and its landing port are distinct by matching.

We first rule out R anywhere on a return. Call H, J and N special in the arithmetic below. We prove the following bounds on returns in a counterexample.

1. R cannot occur. No prescribed special is possible. H cannot be a landing. A potential N landing after two T turns is treated separately below.
2. There are at most eight prescribed turns.
3. If D occurs anywhere on the circuit, including as the landing region, there are at most four prescribed turns.
4. If T occurs as a prescribed turn, there are at most three prescribed turns.

The bounds apply also to a return after switching an exit.

## Arithmetic proof of the bounds

Write slack for maximum minus twice minimum. Slack adds under sumsets. Prescribed P costs have slacks 3 and 0, D costs have slacks 3 and 1, H gives 1, and the four J options give 0, 3, 0 and 6. The T prescriptions have slacks 5, 5 and 2. The N options U, V and L have slacks 2, 2 and 1. Every closing loses at most three. Successive gaps in the actual cost sets are at most five. Adding such a set to an integer interval of width at least four fills the interval between the new extremes. An interval starting at m ≥ 4 with slack at least −1 contains a power of two.

**Returns involving R.** A strong sumset contains [i,2i+2] for some i ≥ 3. Such an interval has width at least five. Its slack stays at least two after adding any prescriptions, and the closing then leaves slack at least −1. So any return with a prescribed strong R succeeds immediately.

For each of the six other R prescriptions, start with it and add all other prescribed turns in any order. The total count of P turns 36 is at most one more than that of 27, since each P run resets except possibly the initial segment. By commutativity we can add all 27 turns before all 36 turns. In joint.py, certify starts with balance one, increases it on 27, and consumes one on 36, forbidding a negative balance. All other turns, including alternative J and the six listed R costs, are unrestricted. At every non-strong node test all closings, including R, then try every next turn. The depth assertion verifies that every branch reaches a strong set by eight additions.

It remains to handle R as landing. If an alternative J occurs, the neutral J immediately before it must be prescribed since the landing is R. Start certify at the sum of that pair and apply the same argument. Otherwise only ordinary non-R turns remain. Starting from zero with reset P phase, enumerate ordinary continuations, even allowing all N choices, stopping at any interval [i,2i] with i ≥ 4. This weaker witness suffices because every R closing has nonnegative slack. Among the 246 retained states including the initial one, every nonempty continuation gives a power when combined with any of the chosen R closings, by the test ok. This completes the R cases. In particular the alternative-exit rule only needs to prevent returns to the preceding J through continuations without R.

**Returns with an alternative.** The following additional checks are in escape.py. Say a sumset is strong if it contains an interval [i,2i+2] for i ≥ 3. Adding any prescribed turn preserves such a witness, possibly shifting i, since gaps are at most five and slack is nonnegative. Adding the final closing then gives an interval of slack at least −1 and minimum at least four, hence a power of two.

If both an alternative and its preceding neutral J turn are prescribed on the return, surround starts with their sum. Add further prescribed turns in any order, including other alternatives, ignoring phase. At each node either the sum is strong or every actual closing is tested and every possible next turn explored. All branches reach a strong witness within four additions. This covers turns on either side of the pair by commutativity.

Otherwise the alternative is first, its predecessor is the landing J, and there are no further alternatives. For each alternative cost, misses tries every ordinary continuation starting with reset P phase, even allowing all N choices. At every non-strong state it tests every J closing. The depth assertion checks termination before nine further turns are needed.

To verify priority 3, enumerate every current entry requiring this rule and every possible allowed preceding neutral exit. For each candidate exit, keep only misses with a closing actually available from that preceding exit. Of the 276 labeled combinations, 248 have an exit with no misses. In the other 28, every candidate miss either returns directly or traverses just one turn of cost 27 or 267. The latter two are turns on a seven-cycle between adjacent vertices. For 267 the two-vertex path cannot be a chord because both endpoints are ports.

Suppose all candidate exits have realizable misses. In union, choose a miss for each of the at most three candidates and put all the required links into one graph. Keep both original J regions, their internal links and the link between them. For each intermediate seven-cycle try every previously introduced intermediate rim and one fresh rim. Normalize the first use by rotation and reflection. For later uses try all seven positions and both orientations. Omit any D chord, which can only remove cycles. An intermediate region on a return is distinct from the two J regions. Allow coincident links and discard conflicts with the matching. In particular two paths can share their last edge. All 1,128 resulting graphs contain a cycle on 4, 8 or 16 vertices by an explicit path search before each edge insertion. This contradicts the counterexample assumption and proves the required choice. The only remaining returns use ordinary turns throughout.

**Two or more prescribed specials, all ordinary.** Every pair of special prescriptions sums to a full interval of width at least four except two copies of 45689bce or two copies of V. In the first exception retain [8,26], already of slack 10. In the second, V + V gives 6 and [8,16]. If the closing slack is at least −1, retain [8,16] and add everything else. Otherwise add the closing first. Each of 45, 456, 78ab, 567, 568 contains its minimum and the next integer. These two shifts of 6 fill the two positions just below the interval from [8,16] plus the closing. The result is a full interval of slack at least 4−3 = 1.

With a full pair, let m be the final minimum. For a miss the total prescribed slack is at most one. The closing must be 45, 456, 78ab, 567 or 568. Since final slack is at least −3, a miss requires m−1 to be a power of two.

If L occurs, all other prescribed turns must have slack zero, hence are neutral J turns or P turns at distance two. L cannot follow either. Thus it must be first and the closing region cannot be J or T. After L or a J, any nonempty run of P starts at distance one. Every remaining prescribed turn is therefore a neutral J with minimum six. The closing minimum is four, so m−1 is odd and greater than one.

Without L all prescribed minima are multiples of three. A closing minimum of four or seven would make m−1 divisible by three. The remaining possibility is a T closing of minimum five. The reset after T or any non-P region rules out any P segment, since its first turn would contribute slack three. There can be at most one slack-one turn, of minimum three, and all others must be neutral J turns. With one slack-one turn, m−1 is odd and greater than one. Otherwise m−1 = 6k+4 with k ≥ 2 neutral J turns, which would require returning to T through at least two consecutive neutral turns. The paired-region rule prevents this.

**Zero or one prescribed special, all ordinary.** Single.lean gives a finite state calculation. The state stores a bit for each attainable sum, the next P phase, a kind, and a flag recording whether the preceding turn was 36 or a T prescription. Kind 0 has seen only P, kind 1 has seen D but no T or special, kind 2 has seen T but no special, and kind 3 has seen a special. Start from sum zero and allow all three initial phases. Advance the P phase cyclically, or reset on D, T or a special. Allow U only as a first turn or immediately after 36 or a T prescription, since it cannot follow a prescribed J in this part of the argument. Omit a second special by the preceding paragraph. The state overestimates the available choices since it permits all prescribed D and T costs at their respective entries.

For each transition the certificate either supplies an interval witness m ≥ 3 with every bit from m through 2m+2 set, or retains the resulting state in the next list and tests closings. An interval witness is sufficient for every continuation. Its width is at least five, its slack is two, future prescriptions have nonnegative slack, and the mandatory closing raises the minimum above four while losing at most three slack. No states remain after fourteen steps.

The closing tests for retained states are as follows.

* At kind 3, at length at least nine, at kind 2 with length at least four, or at kind 1 with length at least five, test all sixteen minimal closing subsets in the list y. They are obtained by deleting strict supersets from the actual closing sets, respecting the J exit restriction.
* In the remaining cases at length five through eight test 267, 3467, 356 and 45. Every D or H closing contains one of these.
* Otherwise test 4567 for H. In both of these last two rows also test every actual N closing.

The following paragraphs handle every allowance in the finite test. The Python calculation in verify.py recomputes actual closing sets, including the turn identities behind the permitted masks. The retained state counts are 16, 74, 142, 149, 118, 48, 18, 10, 5, 3, 3, 3, 1, 0.

**One turn.** A sole prescribed 36 cannot close at N because the first P after N must use distance one. A sole U can miss only on 36 or 36b, excluded by its immediate return rule. A sole V can miss only on 47 or 467, both T closures. That would require two links from T to the same N.

**Two turns.** The only potential miss closes at N with 2679. The ordered turns are either 36 followed by 259, or two copies of 269. The former is impossible by the P reset at N. The latter has two successive T regions after N. The file ntest.py checks this case directly. The N ports are 7 and 8 in either order. Try all ordered T turns with cost set 269 at each of the two T regions. This gives 72 base graphs. If the last T is terminal, its other exit cannot reach N again by maximality, and going farther would prescribe N. Testing that exit against every port of the preceding T always gives a matching conflict or a power cycle.

If the second T instead makes the return during a switch, its other prescribed exit leads to the original terminal. The original terminal cannot return to N in three turns or go farther. Try each possible terminal P, D or T up to reflection and rotation, with both prescribed exits landing in any order anywhere in the two T regions. A P here has reset phase. Again no graph survives. The same terminal argument applies if the terminal is a replacement.

## Two exits and a switch

The terminal is P, D or T, each with two prescribed exits. Number the preceding regions backwards from 1. In both returns the landing index is at most eight. Neither H nor N can occur and a J can occur only as the farthest landing. Both exits can land on the same region when the graph allows it.

In switches.py a chain of length n consists of the n preceding regions listed oldest first. Initially take n to be the farther of the two return indices. The oldest region can be P with arbitrary following phase, D or T with any exit up to reflection, or J with an allowed exit. Its entry is left unconstrained. Every later region is P, D or T. In P normalize the exit toward the terminal to 0 and the entry to the positive prescribed distance. In D normalize the entry to 1, 3 or 4 and in T to 1, 2, 5 or 6. Try both exits. If n exceeds four, the farther return rules out D throughout this chain.

The function traps tries P, D and T at the terminal with every normalized entry and both orders of landing ports. For each return, returns computes all attainable lengths back to its landing, using the actual exit from the immediately preceding region. Discard forced powers. Also reject matching conflicts, repeated links between P regions, three or more links from T to any one cell present in this search, and any power cycle detected in the resulting graph. Even when there is only one preceding region, both returns are tested.

No pair survives at n = 1. In every surviving pair region 1 is P, D or T. Switch its exit. There is one additional situation to check when the proposed exit is already used by a return.

**Re-entering the same terminal.** In every such case the penultimate region is T with normalized entry 6, and both its exits 5 and 7 lead to the terminal P. The P entry was 0 and the return to the alternative exit came from port j = 1 or 6. Switch the T exit and enter P at j. The P distance is still one. One exit is 0, and the other is 2j modulo seven. The latter must also go back into the chain by maximality. Test every such landing with the original links retained. This includes longer chains if the new landing is farther back. None survives.

For an unused alternative the following checks exhaust its destination.

* **Original terminal.** Test every port of that region, retaining the original links.
* **Earlier region.** Test every available earlier port. If the new landing is farther back than either original landing, include the extra preceding regions in the chain. A return from region 1 to region n uses n−1 prescribed turns, so n ≤ 9. If D occurs in this extended chain then n ≤ 5. Again only the oldest region can be J.
* **Fresh region.** Replacing the terminal gives another longest route. The replacement cannot return to the discarded terminal because that would extend the route. It must be P, D or T and have two returns to the shared chain. The P phase is unchanged, even after a switch in D or T. Try all such pairs with the switched exit and keep both terminals and all their links when testing the union. If a replacement return reaches still farther, extend the chain through its farthest landing, again within the stated bounds.

Thus it suffices to enumerate lengths 1 through 9, allowing D among preceding regions only through length 5. A T strictly inside the chain would be prescribed in the farthest return. It is therefore needed only through chain length 4, allowing one extra position for the switch. An oldest T is allowed at every length. The reset and the N rule are prefix-dependent. A new terminal N following the switched exit would have an available prescription and could not return, contradicting maximality. The program allows all three terminal types even for longer chains. Extra configurations are harmless. Because it considers all chains, it can test each switch in the chain extending to the farthest landing among the original and switched returns.

For each local graph, mixed.cpp puts in the seven- and nine-cycle rims and inserts other edges one at a time. Before inserting an edge it looks for a simple path on 4, 8, 16 or 32 vertices between the endpoints, skipping disconnected pairs. A hit certifies a forbidden cycle. Ignoring larger powers in this rejection test only retains additional candidates. No switch survives, proving the theorem subject to the finite checks.

## Reproduction and scope

Use Linux, Lean 4.33.1, Python 3.10+ and a C++17 compiler. Keep assertions enabled.

    lean Single.lean
    python3 rebuild.py
    python3 verify.py
    g++ -std=c++17 -O3 -shared -fPIC mixed.cpp -o mixed.so
    python3 joint.py
    python3 independent.py
    python3 ntest.py
    python3 crosscheck.py
    python3 switches.py
    python3 example.py

The Math Harness receipt covers the unchanged finite Lean arithmetic certificate from #83. The new R analysis, two-T check and route switches are outside Lean. The script crosscheck.py repeats the union test with Python and C++ cycle detection on the same enumerated inputs. The structural proof, graph enumeration, and connection between graph costs and the finite calculation are outside Lean. The script rebuild.py regenerates the table portion of Single.lean and compares it byte for byte. The switch search visits 258,891 chains with 19,328 surviving pairs before the switch, counting repetitions across chains. The example constructs an 88-vertex cubic graph with all three seven-cycle chord counts and both nine-cycle types and exhibits an eight-cycle.

## Scope example

Take a seven-cycle and a T, with links (0,1), (3,2), (2,8) using local port numbers and chord 0–4. This is the triple that blocks the original two-exit rule when T is entered at 1. It is now a single R. To complete it to a cubic graph take nine copies and assign each copy's eight free ports bijectively to its eight neighbors in the complete graph on the copies. This displayed partition violates the link hypothesis of #84. The proof here does not require finding another partition.
