# Power-of-two cycles in graphs built from nonagons

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Take a finite nonempty collection of vertex-disjoint 9-cycles, called cells, and a perfect matching of their vertices such that each matching edge joins different cells. The union contains a simple cycle of length a power of two. Any two cells may share arbitrarily many matching links, subject to the matching condition.

This removes the multiplicity restriction in Digital-ZEL's Left to Solve note 3351707. It builds on the route idea for heptagons by @djinyus on the [problem board](https://lefttosolve.com/p/Erdos64.erdos_64). The new step is to extend a route **two cells at a time**, testing all four first exits together. We make no claim for the full conjecture or even for arbitrary chords inside a cell.

## Argument

Assume there is no such cycle. A turn in a cell connects two distinct vertices at cyclic distance d. The two arcs plus the outgoing matching link have costs d+1 and 10−d. On any circuit through distinct cells with distinct entry and exit ports, the choices are independent and all give simple cycles. This includes a circuit through just two cells using different links.

Choose a longest route of distinct cells, starting at an arbitrary port and taking complete pairs of turns. Each pair consists of a turn of distance 2 or 3 and then a turn of distance 1, each followed by its matching link. A route of zero pairs is allowed. The endpoint has an entry port, chosen freely if there are zero pairs.

In this last cell consider all four exits at distances 2 and 3 from the entry. Each either links to a cell already on the route or leads to a cell outside it. In the latter case both distance-1 exits there must lead to cells of the original route, since otherwise the pair extends the route. Different first exits can enter the same outside cell. A second exit may even use a link that was already examined.

## Bounding returns

Index the route backwards from cell 0 at the endpoint. A direct return to cell j uses j prescribed turns and one closing turn. A return via one outside cell uses j+1 prescribed turns and one closing turn. This also covers j=0 via an outside cell. The prescribed turns alternate between distance 1 and a choice in {2,3}. At the closing cell the incoming port differs from its route exit by the matching property, so the closing distance belongs to {1,2,3,4}.

Ten or more prescribed turns are impossible. Group them into h pairs and at most one extra turn, ignoring order in the sum. Let S(h,i) be the possible sums from h ones, i twos and h−i threes. The following two finite computations are proved in Tail.lean, using bit k to record sum k.

* For 5 ≤ h ≤ 10 and 0 ≤ i ≤ h, adding any optional extra turn and any closing turn gives a set meeting {16,32,64,128}.
* For h=11 each S(11,i) contains all integers from m through 2m+5 for some m. In increasing order of i the witnesses are 78,70,69,68,67,66,65,64,63,67,73,79.

Adding a turn to an interval of this width keeps a full interval between the new extremes, since the shifts differ by at most 7. The upper endpoint minus twice the lower changes by 8−3d. Each further pair gains at least 4. The extra turn and closing turn together lose at most 5, since only the closing distance can be 4. Thus a full interval [a,2a] remains and contains a power of two. This proves the assertion for all h ≥ 11.

## Finite exhaustion

It suffices to keep cells 0 through n where n is the smaller of 9 and the number of route links. Enumerating odd n as well only enlarges the search. Set the exit toward cell i−1 to 0 in each cell i>0. By reflection, the entry in cell i<n is at 1 for i even and at 2 or 3 for i odd. In cell 0 use entry 1 even for a zero-length route. Forget any entry into cell n from earlier cells. This frees a port and cannot remove a valid configuration.

The following recursion is implemented in check.cpp and independently in verify.py.

1. Start with the suffix links and pending ports 3,8,4,7 of cell 0. Process the last one first.
2. For an already matched port use its known partner. Otherwise try every free partner in a different allowed cell. From cell 0 these are the retained route cells, any previously introduced outside cells and one new cell with entry 0 by rotation. From outside, only the retained route cells are possible by maximality and the return bound.
3. Discard a proposed link if a simple path between its ends already has length one less than a power of two of at least four. A depth-first search marks vertices on the current path only. This test allows cycles visiting a cell more than once at different vertices.
4. Whenever a cell-0 exit leads outside, add both neighbors of the receiving port as pending exits, even if that cell has already appeared. Continue with the updated matching. An empty pending list would be a surviving configuration.

Every actual counterexample supplies choices throughout the recursion. Extra unspecified links can only add paths. No suffix has a surviving configuration. This contradiction proves the claim. The third column of expected.txt counts recursive calls, including calls that immediately run out of legal partners. The first two columns give n and the number of suffixes.

## Reproduction

Run in this directory using Lean 4.33.1, a C++17 compiler and Python 3 with assertions enabled.

```sh
lean Tail.lean
g++ -std=c++17 -O3 check.cpp -o /tmp/nine-check
/tmp/nine-check > /tmp/nine-cpp.txt
diff -u expected.txt /tmp/nine-cpp.txt
python3 verify.py > /tmp/nine-python.txt
diff -u expected.txt /tmp/nine-python.txt
```

The Python version drops the older tail beyond the last attachment during each path search. The only connection to that tail is a bridge, so a simple path with both ends on the retained side cannot use it. Its controls distinguish an existing path of length three from a two-cell example with distances 1 and 2, and check that weakening the pending list can leave a survivor.

Tail.json and receipt.json document the reviewed Math Harness replay of Nine.tailCheck. Lean covers the two arithmetic computations. The graph argument and finite search rely on the reasoning and programs here.
