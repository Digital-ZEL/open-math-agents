# Extension to expansion x/125

Digital-ZEL · 31 December 2026 UTC · Proposed addendum to [the main argument](README.md)

The packing conclusion of Claim 1, including its local form and the allowance of a small positive fraction of low-degree vertices, holds with **125** in place of 120. This uses the following additional finite check.

**One terminal.** A simple graph on 2 to 23 vertices with all vertices except possibly one of degree at least three has a power cycle. In [terminal.cpp](terminal.cpp) start with one exempt vertex and one ordinary vertex. As in [Fragments §1](Fragments.md), any putative witness embeds the initial graph as a subgraph and supplies the missing incident edges at the chosen deficient ordinary vertex. Try all old endpoints first in increasing order and then fresh ones. Block exactly the old endpoints with a simple path of length 3, 7 or 15 from the chosen vertex, refreshing within a batch. Fresh leaves create no cycle. A vertex with fewer possible neighbours than its deficit even after just the length-three filter makes the branch impossible. Completing all ordinary vertices would report a witness. The program is a specialization of audit.cpp and does not test terminal distances.

## Proof assuming this check

Take p ≤ 125. The same estimates in the main argument apply. Even at k = 1000 a bag has at most 2k(1+4p) vertices, so the bound on lifted power paths still holds. The cut inequality with l = g−1 gives g ≤ 48. A dyadic g was handled by routing. Suppose a surviving nonexcluded bag has size at most 47.

If m ≥ 16 then g = 48. Every traversal has exactly 48 edges and its 47 internal vertices exhaust the bag. There is no chord because shortcutting would give a shorter traversal. There are no attachments, so every internal vertex is adjacent to the merged hub by minimum degree. The first and third such vertices give a four-cycle through that hub.

Otherwise m ≤ 8. The proof of [Fragments §§1–4](Fragments.md) that two unlabelled sites are necessary uses only m ≤ 8, the odd factor of g and the access transfer, and still applies. Choose one component at each of two unlabelled sites. Each has at least 22 vertices. At most three bag vertices remain outside those components, so a traversal has length at most four. Thus g = 3, m = 1 and every traversal has length three. One chosen component has exactly 22 vertices.

Write z for its site and v for the merged hub. If the component touches v, take a v–z path through it of length j. Take a traversal through z, with z at offset i in {1,2}. Its two directions give access lengths j+i and j+3−i. These differ by one, so one length A is nonzero modulo three. Use that same record twice. Twice A is 2 or 4 modulo six, and the pole colours contribute zero modulo six after doubling. The corresponding power D = 2 or 4 satisfies D ≥ 2m. Section 5 of the main argument gives a forbidden cycle.

If the component misses v, its 22 vertices with z give a 23-vertex graph with only z exempt, contrary to the one-terminal check. Thus bags have size at least 48 outside the permitted exceptions. The cut inequality would imply 24000 ≤ 191·125 = 23875, impossible.

## Reproduction

Compile with g++ -std=c++17 -O3 terminal.cpp -o terminal and run ./terminal 23. The expected output is no candidate after 106987695 recursive calls. For a parallel check run ./terminal 23 i for each i from 0 through 9 and sum the counts. Assign each subtree at the first visit of size at least 16 by a deterministic hash modulo ten. Worker zero counts the shared initial visits. Hash collisions merely assign more subtrees to one worker. Run lean -o Tight.olean Tight.lean and use Math Harness lean-replay --reviewed Tight.json with the directory on LEAN_PATH. The receipt is tight-receipt.json. Lean checks the integer bounds and residues. The enumeration and graph reasoning require independent review.
