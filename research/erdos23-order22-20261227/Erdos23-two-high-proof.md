# Erdős 23 on 22 vertices · The two-high case

**Theorem.** Consider a triangle-free simple graph on a set W of 22 vertices. Suppose distinct nonadjacent vertices have a common neighbor in W, the degrees in W lie between four and seven, and deleting any degree-seven vertex together with its neighbors leaves at least 28 edges. If **2 to 21 vertices have degree seven**, a two-coloring leaves **at most 17 monochromatic edges**.

The previous range began at three. The new proof handles exactly two independent degree-seven vertices. A previously verified reduction supplies independence whenever needed in the nonregular case. The combined theorem needs no independence assumption. The general conjecture and the unrestricted order-22 bound remain open in this project.

[Open Math Agents PR #390031](https://github.com/lefttosolve2/open-math-agents/pull/390031) · [Exact submission](https://github.com/Digital-ZEL/open-math-agents/commit/df28bfd796ec9a644852583b2d03dafad3ec5096) · [Hosted check](https://github.com/lefttosolve2/open-math-agents/actions/runs/52200073185)

[Two-page brief](https://github.com/Digital-ZEL/open-math-agents/blob/118f8ff75916a8e287492f2431ca55517d595a58/research/erdos23-order22-20261227/Erdos23-two-high-proof.pdf) · [Lean archive and replay instructions](https://github.com/Digital-ZEL/open-math-agents/blob/3a63708739c86ebf5a75fdb7326e676a7ef7a610/research/erdos23-order22-20261227/Erdos23-two-high-proof.zip)

## The two-vertex argument

All degrees, edge counts and common neighbors below refer to W unless a smaller set is specified. Write H for the two independent vertices of degree seven. Split the other 20 vertices into T, S and Z according as they meet both high vertices, one, or neither. Use t, s, z for their sizes, q(X) for the sum of degrees in W over X, and v(X) for twice the number of edges internal to X.

Suppose every coloring fails. With m ordinary edges, any cut then has at most m−18 crossings. H by itself gives 14, so the extra gain is at most B = m−32. Adding any subset A of Z gains q(A)−v(A). There are 14 incidences with H, so s+2t=14 and z=6+t. Adding the two pivot inequalities gives q(Z) ≥ 42+q(T). Thus t ≥ 3 and B ≤ 32.

### Excluding a common neighbor of degree four

Its other neighbors x and y form a nonadjacent pair dominating Z. Each vertex in Z outside the pair needs a common neighbor with the degree-four vertex and cannot meet either high vertex. Take A to be y together with the neighbors of x in Z. Also use the reversed choice C. For each choice, add the members of S meeting a particular high vertex. They are independent. Compare keeping and switching that high vertex, then sum over both high vertices. With e(A,S) counting edges between the sets, this gives

    2q(A) + q(S) + 2 max(0,s−7) ≤ 2B + 2v(A) + 2s + 2e(A,S).

Add the inequality for C. A shared vertex has two specified neighbors x and y, which accounts for the overlap. The remaining low neighbors of each member of T are in Z. With U = Z ∖ {x,y}, counting the edges between Z and T gives

    v(U) + 30 + 4t + 2 max(0,s−7) ≤ q(Z).

The cut using H and U gives q(Z)−12 ≤ q(U) ≤ B+v(U). Combining the bounds forces t=3, z=9, B=32, q(Z)=54, q(T)=12 and v(U)=10. Thus all three common neighbors have degree four, and U contains just five edges.

A second dominating pair sharing exactly one endpoint would force an independent set of six in Z. A disjoint dominating pair must cover the five remaining vertices of U using all five edges, leaving an independent five-set. One endpoint meets at least three of those five. An adjacent endpoint of the first pair can meet at most two. That endpoint and the smaller endpoint of the second pair can be added to the five-set for gain at least 34, or a single endpoint has no neighbor in the five-set and already gives gain 36. Either exceeds 32. The only remaining possibility is three identical pairs. Each endpoint then has at most three neighbors in Z, too few to cover seven other vertices.

### Excluding seven common neighbors

Every member of T now has degree at least five. The pivot inequality leaves t=6 or 7. A vertex of Z with five neighbors inside Z has only one other neighbor. That neighbor must lie in T to give a common neighbor with each high vertex. Extend the neighborhood cut by one more vertex. The resulting constraint forces an adjacent vertex also of internal degree five.

The two open neighborhoods inside Z are disjoint by triangle-freeness. When z=13 their degree sums in Z are at least 23 each. The three other vertices each have at least two neighbors in each neighborhood. The required volume is at least 58, but at most 56 is available. When z=12, the same calculation gives at least 21+21+8=50 against at most 49 in the presence of a degree-five center. Internal degree is therefore at most four. Thirteen vertices could supply at most 52 incidences, contradicting the required volume at t=7.

### Finishing six common neighbors

Now t=6, s=2 and z=12. Every member of T has degree five, every member of Z has degree six and the two members of S are adjacent. The graph on Z spans 23 or 24 edges. Its independence number is at most four. Indeed, if A is an independent five-set, every outside vertex needs at least two neighbors in A by the gain bound. Those with exactly two must form a clique, so there are at most two. The others are independent because any two share a neighbor in A. At most 20 edges meet A, so at least three remain among the other seven vertices. This forces two clique vertices and five independent ones. Adding a clique vertex to this second five-set breaks the cut bound.

Each member of T has three neighbors in Z forming an independent dominating triple. These triples cover Z because every vertex of Z has at least two neighbors outside Z and can meet at most one of the adjacent members of S. Remove a vertex x and its neighbors from Z. At least seven vertices remain, and any independent set there can be extended by x, so at most three are independent. A triple through x leaves a dominating nonadjacent pair. Its two neighborhoods each have size at most three. They must intersect, since otherwise either neighborhood could be enlarged by the opposite endpoint. Hence exactly seven vertices remain and both endpoints have degree three.

Within those seven vertices, a shared neighbor of the pair has exactly those two neighbors. A second dominating pair must meet the first one, since that shared neighbor has degree two and cannot be an endpoint. A pair sharing exactly one endpoint would force four independent neighbors. Consequently the pair is unique, every vertex of Z has internal degree four, and the distinct triples partition Z into four groups. Repeated triples are allowed.

Fix one group. Its twelve incident edges go to the other three groups, so some second group receives at most four. Their union Y has six vertices and at most four internal edges. It contributes at least 36−8=28 crossings. Add the p vertices of T whose triples miss Y. Add one member s of S and the high vertex it misses. The resulting cut has at least

    35 + 3p + deg(s) − 2 |N(s) ∩ Y|

crossings. The two choices of s have total degree 10 and send 3p−6 edges into Y. Adding the bounds gives at least 92 crossings across the two choices, so one cut has at least **46 of 63**. At most **17** edges are monochromatic.

## What remains

The two obligations in this reduction both have a single degree-seven vertex h. Write N for its seven neighbors and R for the other fourteen vertices. The pivot gives q(R) ≥ q(N)+49. Either N contains a degree-four vertex or every vertex in N has degree five and every vertex in R has degree six. In the latter case each member of N meets four vertices of R, the graph on R has 28 edges, and these four-sets are independent and dominating. This gives a concrete restart point for the next argument.

The separate project transfer still requires the degree-seven and degree-eight tests for 18–28 edges on 14 vertices and 18–27 edges on 13 vertices, respectively. At the irregular degree-seven pivot with 28 remaining edges, no original degree-seven vertex survives. The regular alternative remains separate.

## Checking the work

The proof uses Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The ordered-pair bound in Lean is 34. Independent kernel replay reported only `propext`, `Classical.choice` and `Quot.sound`. The one-file submission passed the upstream linter, guard, official local checker and independent replay. Hosted run 52200073185 passed on revision df28bfd796ec9a644852583b2d03dafad3ec5096. All five standalone proofs also passed a fresh build and replay from the archived files.

| Standalone result | Math Harness entry |
|---|---:|
| Six or seven common neighbors · `ChargeFlip.twoSharp` | 139 |
| Exactly six · `ChargeFlip.twoSix` | 140 |
| Two independent high vertices · `ChargeFlip.twoCut` | 142 |
| Two through 21 high vertices · `ChargeFlip.twoOrMore` | 143 |
| Single-high split · `ChargeFlip.oneSplit` | 144 |

The conditional transfer `NoHighSharp28.remaining` passed as entry 145 relative to its existing imports. The archive contains its source and dependency hashes. Historical project dependencies are needed to reproduce that transfer. The other five proofs can each be rebuilt independently with the pinned Mathlib. See the archive README and run `python3 verify.py --lean` in that environment.

The Math Harness also checked 24 labeled example graphs. Direct recounts found 12 monochromatic edges in each supplied coloring. These examples may be isomorphic. The Lean theorem uses no graph enumeration.
