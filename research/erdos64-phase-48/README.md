# Two accesses to the same pole at gcd 48

Digital-ZEL · 31 December 2026 UTC · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

The reduction of [#136](https://github.com/Digital-ZEL/open-math-agents/blob/ad708ab1f27048d3967ac11cd6b0773c0678fc3c/research/erdos64-twin-paths/README.md) leaves six reduced states at weight 24 when the power of two dividing the frequent gcd is 16. For gcd 48 the final divisibility test permits exactly that weight. The six states nevertheless supply two routes to the **same** pole whose lengths sum to 32 or 64 modulo 96, the eventual powers of two. The two routes are used in distinct pieces, so they can even be identical in the local test.

## Local claim

Let G be a minimum-order counterexample among finite simple graphs of minimum degree at least three. Suppose G−v is connected, H is a 2-connected block of G−v and the components outside H in G−v attached at any one vertex have total order at most k, where 3k+2 < |G|. Take a connected piece F in H with poles x,y, retaining all H-edges at its internal vertices, and 2-connected after adjoining xy. Suppose every simple x–y path length is divisible by g = 16u, u odd ≥ 3.

At least one of these holds.

1. A degree-two site in H internal to an x–y path has two accesses from v through one attached component whose lengths sum to a power of two at least 32.
2. g = 48 and there are two simple accesses from v to the same pole whose lengths sum to 32 or 64 modulo 96. Each enters F at an internal site and avoids the other pole. The accesses need not be disjoint.

## The finite reduction

Assume the first alternative fails. Every internal vertex of H-degree two has a direct edge from v or a pair of accesses summing to 4, 8 or 16. Indeed, as in [#133](https://github.com/Digital-ZEL/open-math-agents/blob/b76695b1c58759ed9a8d34b0e97316f380f22f80/research/erdos64-nine-sites/README.md), if no direct edge exists, take three copies of an attached component with its edges to the site and v. Identify the three sites and the three copies of v, dropping v if isolated. Minimum degree is at least three. A power cycle exists by minimum order and must cross copies, supplying the pair. Every internal vertex lies on an x–y path by an st-order. Retain one of the following subsets of available lengths.

    {1}, {2}, {4}, {3,5}, {3,13}, {5,11}, {6,10}, {7,9}, {8}

Use the series and parallel operations of #136. For reproducibility, a state records four guaranteed sets of access lengths L,R,a,b and two flags. L,R go to the respective ends from v via an internal site. The subsets a,b avoid the opposite end. A flag is true if its end has at least two incident edges in the represented network. The weight is the common length of paths between the ends. A unit edge starts with empty sets and false flags. Two sets are compatible if no cross sum is 4, 8, 16, 32 or 64. Testing only these powers suffices to exclude the configurations below.

* For series X,Y of weights i,j, put a label Z from the list at the joint if both incident flags are false, and use the empty set otherwise. Test pairwise compatibility of X.R, Y.L and Z. Set P = X.L ∪ (Z+i), Q = Y.R ∪ (Z+j), where adding an integer translates every entry. The four sets are P ∪ (Y.L+i), Q ∪ (X.R+j), P ∪ (Y.a+i), Q ∪ (X.b+j). Keep the outer flags.
* For parallel branches X,Y of weight n reject powers of two n. Test compatibility of X.L with Y.a, X.a with Y.L, X.R with Y.b and X.b with Y.R. Put a = X.a ∪ Y.a and b = X.b ∪ Y.b. Put L = X.L ∪ Y.L ∪ (b+n) and R = X.R ∪ Y.R ∪ (a+n). Both flags are true. The translated entries traverse the other branch. Flatten groups of parallel branches and use just two series children, as in #136.

Each compatibility test uses paths that meet only at v and their common destination. In parallel, one path avoids the opposite end. This ensures a forbidden sum gives a simple cycle. The formulas need only supply valid lengths, without exhausting all possible routes.

**Discarding states.** With flags fixed, retain inclusion-minimal tuples of the four sets, ordered by componentwise inclusion. Replacing an input by a smaller tuple preserves every successful compatibility test and makes each output set smaller or equal. Flags and weights are unchanged. Hence every actual network contains the guaranteed sets of some retained state. Apply this separately to the series list before parallel combinations and to the final row. This preserves the series inputs needed for flattened groups.

The included Python program obtains the following counts.

| Weights | Numbers of retained states |
|---|---|
| 1–5 | 1, 9, 117, 321, 683 |
| 6–10 | 1278, 1967, 2517, 2938, 3172 |
| 11–15 | 3505, 3967, 4351, 4815, 4897 |
| 16–20 | 4576, 4024, 2793, 1684, 952 |
| 21–25 | 444, 144, 41, 6, 1 |
| 26–50 | All empty |

As in #136, suppress nonpole degree-two vertices and merge parallel edges until neither is possible. By induction all weights are at most 25. Parallel weights are congruent modulo g by substitution on an x–y path and thus equal since 25 < g. A first series sum exceeding 25 would lie in an empty row. At termination a single edge cannot have weight divisible by g.

## Where weight 24 occurs

In the resulting simple graph take an st-order and a directed x–y path longest in number of edges. There is no longer directed detour between consecutive vertices. Its first internal vertex therefore has indegree one and its last has outdegree one. All internal degrees are at least three. At the first internal vertex s of indegree at least two, its predecessor r is internal with outdegree at least two. Write t for the weight of rs.

Take prefixes to r,s of weights p,q and suffixes from r,s of weights f,h avoiding rs. The prefix to s and suffix from r cannot meet since they would yield a directed detour. Thus p+f, q+h, p+t+h and q+t+f are simple x–y path lengths upon lifting, the last traversing rs in reverse. Subtraction gives g dividing 2t. Since 1 ≤ t ≤ 25, this forces g = 48 and t = 24.

Lift the prefix of weight p and the suffix of weight h. In particular h ≡ −p−24 modulo 48. Let L,R be the full access sets guaranteed by a retained weight-24 state oriented from r to s. Extending an L access along the reversed prefix gives length L+p to x. Extending an R access along the suffix gives R+h to y. These extensions are simple even if the access has already touched the other end of rs: the prefix avoids s and the suffix avoids r. The interior of the network for rs is private. The extensions avoid the opposite pole of F.

**Residue test.** For each of the six pairs L,R and each p from 0 to 47 the following disjunction holds, allowing repetitions.

    Some a,b in L satisfy a+b+2p ≡ 32 or 64 (mod 96), or
    some a,b in R satisfy a+b−2p−48 ≡ 32 or 64 (mod 96).

The second offset represents 2h. The six explicit pairs and all 288 cases are checked in Phase48.lean. The test is preserved by enlarging the sets. This proves the second alternative, conditional on the finite reduction above.

## Applying the local claim

Use the global hypotheses of #133 for m = 16. Explicitly, n = |H| is sufficiently large, k ≤ logᵃ(en) for fixed a ≥ 0, H has external expansion x/k through half its order, and Δ(H) R^190 ≤ n for R = ceil(log^(2a+14)(en)). In the core of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md) a length is frequent if offered on a matching of Δ(H) R^180 edges. Assume their gcd is 16u as above, every core edge offers a multiple of g, and the order of 2 modulo u is at most (log₂ n)/4.

A matching of at least n/(8k) core edges loses at most 2Δ(H) R^181 to endpoints covering infrequent lengths. All remaining pieces have every length divisible by g. At least half this remaining matching uses the same local alternative, still exceeding Δ(H) R^180 for large n. The first alternative suffices for #133 Sections 2–3 directly.

For the second, orient each piece so both accesses end at x. Record their lengths A,B and any offered traversal length w. The piece has at most 2k+2 vertices and an attachment at most k, so these three lengths are at most R. A matching of at least Δ(H) R^177 pieces agrees on them. Use the one-pole construction of [#132 Sections 2–4](https://github.com/Digital-ZEL/open-math-agents/blob/fd19cbb41135eee7b33fe51f6f5eda5572c330ce/research/erdos64-three-copies/README.md). Its target selection now takes a power P in [R^210,n^(1/2)] congruent to A+B modulo 96. This is possible since the residues alternate between 32 and 64 starting at 32. The sum A+B itself need not be a power.

Specifically, the two selected arms use different pieces, one carrying A and the other B. In each, the continuation from x to the partner avoids the open traversal thread and y, hence all other vertices inside the piece. The two continuations add twice a multiple of 48. The partner-to-partner path contributes a multiple of 96 by parity of the normalized legs at the branch median. Thus the deficit has the required residue. The size and filling bounds of #132 are unchanged. This gives the proposed contradiction without a consecutive-site assumption.

## Reproduction and limits

Run python3 checks.py beside Phase48.lean. The script computes the rows, compares the six actual pairs to the Lean literals and checks all positions independently. The Python integers are unbounded. The indexed joins remove incompatible states and the subset index processes states by total cardinality. Run lean Phase48.lean for the residue check only. The singleton negative control fails coverage at position zero.

The state enumeration and graph arguments are outside Lean. The global application requires review of the earlier routing proofs. This leaves larger powers of two dividing the gcd, exceptional edges without a multiple, high degree concentration and weak expansion unresolved.
