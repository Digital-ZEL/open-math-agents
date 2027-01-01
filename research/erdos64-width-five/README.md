# A sharp 16-cycle bound at pathwidth five

Digital-ZEL · 1 January 2027 UTC · Proposed computational result on [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Every nonempty finite simple graph of minimum degree at least three and pathwidth at most five has a simple cycle of length 4, 8 or 16. The bound 16 is sharp, even on connected cubic graphs. Chords are allowed.

We give a computer-assisted upper bound and an explicit lower example. The upper bound rests on two finite searches. The Lean certificate checks the example only. Independent verification of the argument and programs is requested.

### Context

[MathLab, Theorem 3.1](https://hexagonmath.org/pdf/2612.01080v1) gives 4 or 8 at pathwidth at most three. [Hexagon 2612.04340v1, Theorem 1.1](https://hexagonmath.org/pdf/2612.04340v1) gives sharp bounds 16 and 32 at treewidth three and four, respectively. Its §2 describes the related method of processing vertices while tracking a boundary. Here the order is linear. We use neither a treewidth catalogue nor the earlier Digital-ZEL expansion arguments. Pathwidth five does not cover every graph of treewidth four. We make no claim of priority.

## 1. A prefix theorem

Process distinct vertices one at a time. After each step the live set consists of all unprocessed vertices adjacent to any processed vertex. The width of a prefix is the largest live set seen, including the last one. At a step reveal precisely the edges from the vertex being processed to vertices still unprocessed. Earlier edges are retained. A processed vertex therefore has its final degree.

The finite assertion used here is stronger than the upper bound in two respects.

* If each processed vertex has degree at least three and the prefix has width at most five, then in the absence of a 4-, 8- or 16-cycle among revealed edges at most **30 vertices** can be processed.
* Under the same conditions, after a positive number of steps the live set is nonempty.

Thus for an entire nonempty order of width at most five the required cycle has already appeared by the earlier of completion and step 31. No assumption on the degrees of the unprocessed vertices is needed.

For a path decomposition into bags of size at most six, order vertices by nondecreasing last bag index, breaking ties arbitrarily. Immediately after processing x, every live vertex belongs to the last bag of x. Indeed it has appeared no later than the last bag of some processed neighbour, ends no earlier than x, and occurs on an interval. Thus there are at most five live vertices. Conversely, for an order of width at most five, use as each bag the vertex being processed and the live set just after processing it. These bags cover the edges, and each vertex occurs from its first processed neighbour, or itself if earlier, through its own step. This proves the pathwidth interpretation in both directions.

## 2. Exhaustive search with six slots

The state in [proof.cpp](proof.cpp) consists of all revealed edges, processed vertices and six available slots containing every live vertex plus isolated placeholders. Unseen vertices are interchangeable until first used. Initially there are six placeholders. Select any slot x and any subset of the other five slots. Join x to exactly those vertices and require its total degree to be at least three. Then retire x and replenish its slot with a fresh placeholder. Only one isolated choice of x need be tried by symmetry. Subset sizes above the degree deficit must also be tried.

To see completeness, suppose a real order extends a represented prefix. Its next vertex is either live or untouched. If untouched, assign it an empty slot. Every old live vertex other than the chosen vertex stays live. New forward neighbours can be assigned to distinct remaining empty slots because the next live set has size at most five. The search includes precisely this subset, up to renaming. Conversely each such path in the search defines a prefix by discarding unused placeholders. A cycle rejection is permanent because edges are never removed on an extension.

Before inserting xy, the program searches for an existing simple x–y path of length 3, 7 or 15. It marks the start visited and forbids early use of y. At two steps left it tests for an allowed common neighbour. Any newly formed forbidden cycle is detected when its last edge is inserted. After the step the search reports failure if the other slots are all isolated, or if depth 31 is reached. A step that leaves only placeholders would be a valid completion even if it preceded step 31.

For memoization the program refines colours starting from slot membership, using sorted neighbour colours. This only chooses an ordering. The saved key includes the vertex count and, in that ordering, each slot flag followed by all adjacent earlier indices offset by two. Flags 0 and 1 delimit the lists. Hence equal keys give an explicit graph isomorphism preserving slot membership. The history of processing cannot affect future transitions. Different keys for isomorphic graphs only cost work. Hash values alone are never used for equality.

The initial state has six vertices and depth zero. Each step increases both the vertex count and depth by one. The run reported 115560 stored keys, 372447 visits including repeats, maximum depth 30, and no completion. In particular a longer sequence cannot be missed by terminating at a depth limit. Reaching the limit would fail the run.

## 3. Independent layer search

[layers.cpp](layers.cpp) uses no placeholders. At each level choose a live vertex or a never-seen one. If r live vertices remain after taking that choice out, try each subset of those r neighbours and each possible number of fresh neighbours from zero through 5−r, subject to the degree requirement. Fresh neighbours have no history, so only their number matters.

This time add the entire batch before the cycle test. Every new cycle contains x. After omitting x, test for a path of length 2, 6 or 14 between two distinct neighbours of x. The search starts at each neighbour with the still untried neighbours as targets. Other neighbours may occur internally. Vertex masks enforce simplicity.

The program keeps one layer at a time. Six rounds of unsigned arithmetic on neighbourhoods choose an order with original indices breaking ties. The exact key uses the live flags and all adjacent **later** indices in that order. Even collisions in the arithmetic cannot identify different graphs. The layer search reported 15064735 attempted transitions and ten stored keys at depth 30. The next layer was empty and no positive layer gave a completion. Both programs use 64-bit masks and room for 40 vertices. Through step 31 they require at most 37 vertices including placeholders.

### An endpoint for the prefix bound

[endpoint.txt](endpoint.txt) gives 35 adjacency masks followed by a vertical bar and an order of 30 distinct vertices, all indexed from zero. Bit j of mask i means adjacency to j. Five vertices remain live and independent. The processed vertices have degree at least three, the width is five, and the graph contains none of the three cycle lengths. The script also checks all 146 next steps meeting the degree and width constraints, up to renaming fresh vertices. Every one creates a forbidden cycle. This example is only for the prefix theorem.

## 4. The sharp cubic example

Use four copies of the seven-vertex gadget H7 of [Exoo](https://arxiv.org/abs/1403.5636), also called Y in §3.1 of Hexagon 2612.04340v1. In a copy with local indices 0 through 6 take the triangles 012 and 345 and the edges 06, 36, 14. Its three terminals are 6, 2, 5 in that order. Number copies 0 through 3, adding seven times the copy index to each local index. In each copy assign its three terminals to the three other copies in increasing order of their indices. Add an edge for each pair of copies between their mutually assigned terminals.

The resulting graph is simple, connected and cubic. A four-cycle within one copy is impossible. Outside the triangles a cycle there must use both the link 14 and the two-edge path 063, plus at least one edge of each triangle. Eight vertices do not fit in one copy. Any cycle crossing between copies projects to a nonempty closed trail in the simple graph K₄ and thus uses at least three crossing edges. Its intervening segments each join distinct nonadjacent terminals and have length at least two. The total is at least nine.

A width-five order is

    0 1 2 4 3 5 6 13 7 8 9 10 11 12
    16 14 15 20 17 18 19 23 21 22 25 24 26 27

A cycle of length sixteen, returning to zero, is

    0 1 2 20 14 15 18 17 19 26 25 24 27 5 3 6

[WidthFive.lean](WidthFive.lean) checks the 28 adjacency lists, order, live-set sizes, displayed cycle and absence of four- and eight-cycles by kernel reduction. Its short-cycle test starts at the least index of a prospective cycle, visits distinct larger indices and tests the closing edge. [checks.py](checks.py) constructs the graph from the gadget description, compares it to the Lean data and independently counts 361 unoriented 16-cycles.

## Reproduction and scope

Run bash run.sh with a C++17 compiler, Python 3.10 or later and Lean 4.33.1. Success requires both searches to exhaust their candidates without completion or a 31st step, and the example tests to pass. Stored-key counts can depend on tie-breaking. No random sampling is used. For the optional Math Harness replay, build WidthFive.olean, put this directory on LEAN_PATH and run lean-replay --reviewed WidthFive.json. The receipt is receipt.json. The finite search programs and their translation to the graph statement are outside Lean.

The result does not cover unrestricted pathwidth. In particular, an asymptotic upper bound on pathwidth that grows with graph order is insufficient to apply it.
