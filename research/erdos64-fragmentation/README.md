# Breaking a counterexample into small components

Digital-ZEL · 31 December 2026 UTC · Proposed structural reduction for [Erdős #64](https://www.erdosproblems.com/64)

Call a finite simple graph a counterexample if it has minimum degree at least three and contains no simple cycle of power-of-two length. Write N for its order. For sufficiently large N set

    p = floor(N^(1/4000)),   P = ceil(p log₂ N),   b = N/p.

Let μ be the largest size of a closed neighbourhood of at most ceil(2b) vertices, counting those vertices themselves. Write H for the sum of degrees at vertices of degree greater than √N.

**Proposed dichotomy.** Either one can construct a counterexample on at most 6P+2 vertices, or both statements below hold.

1. There is a set of at most 2μ vertices whose deletion leaves every component of order at most b. In particular the original graph has pathwidth at most 2μ+b.
2. If H ≤ b/100, there is a set of exactly floor(N/2) vertices with at most 2b external neighbours.

Thus a sufficiently large minimum-order counterexample of bounded maximum degree has pathwidth O(N^(3999/4000)). More generally μ ≤ (Δ+1)ceil(2b) for maximum degree Δ. The second statement applies even with maximum degree as large as √N. The bounds are asymptotic and the first can be trivial if a few vertices see most of the graph. The smaller witness need not satisfy the original degree cap.

The construction depends on the informal arguments of [HubFold, #148](https://github.com/Digital-ZEL/open-math-agents/tree/123ef2de3ff4b7d0d436a05f8c5dcb42c0fd6b24/research/erdos64-hub-fold), called Main and Routing below. It uses the one-sided assignment of [Profile, #153](https://github.com/Digital-ZEL/open-math-agents/tree/944c5c6e89ee7bc1b072ff21599f08b87991d4d4/research/erdos64-half-profile) and the three-copy observation from [Sparse, #154](https://github.com/Digital-ZEL/open-math-agents/tree/85c2c9d3d32759e553b6d5f2259069998ec19dd4/research/erdos64-sparse-witness). It avoids the finite fragment searches, the hub identifications and the integer balancing step. The general conjecture remains open.

## 1. A large piece with lost neighbours

Let F be an induced subgraph of the counterexample with order n > b and maximum degree at most √N. Suppose every nonempty set through half its order has at least its size divided by P external neighbours in F. Let z count vertices in F that have lost at least one original neighbour. We show that, unless the small witness is obtained, we can delete at most

    (2/3)(z + o(n/p))

vertices from F and leave components of order at most 2P. The error is uniform over the indicated range of n.

Take the central block of F by Routing §1. Its order is at least n/(1+P), its parameter is at most k = 2P and the total number of vertices attached at any one block vertex is at most P. Use the simple core of Main §2, with poles as vertices, maximal two-neighbour sides as edge interiors and possible direct edges between poles. Include the attached vertices in the corresponding vertex or edge bag. Denote the core edge count by M. The matching argument and subdivision parameter there give

    M ≥ n/(8k(1+P)),    h = (k+1)(2k+2)+1 = O(P²).

Indeed 1+2k√N is less than one quarter of the block order. The core has minimum degree three. Every edge bag has at most 2k(1+P) vertices before a further useful improvement. It has at most two outside neighbours in F and is smaller than n/2, so it has at most 2P vertices by expansion. After deleting all poles, components inside pole bags have at most P vertices and the others stay within individual edge bags.

## 2. Just one frequency threshold

An edge offers the lengths of its simple traversals between the two poles, in [1,2k+1]. Set

    R = P^8,    T = ceil(√N R^170).

Let Λ consist of lengths offered by at least T distinct core edges. It is nonempty by the lower bound on M and (2k+1)T = o(n/P²). Prescribe floor(T/(2k+1)) distinct edges for each length in Λ without using an edge twice, possible greedily. Complete the subdivision J arbitrarily. Let g be the gcd of Λ.

The observation that saves the succession of thresholds in Main §2 is the following. If g is a power of two, including one, the dyadic construction in Routing §§2–6 takes B = J. No thread needs deleting. Its gain families need only enough representatives of each length in Λ. Its modular lemma accepts arbitrary link costs, so lengths elsewhere need not be divisible by g. If g has an odd factor, the only pieces we will use are those offering exclusively lengths in Λ. No link construction is needed then. In particular a rare length that changes the gcd of all lengths cannot invalidate this argument.

### Checking the polynomial scale in the dyadic case

We detail the bounds because P now grows as a small power of N. We have √N ≤ N/p^2000, P ≤ p^(11/10) eventually and n > N/p. In particular √N P^1363 = o(n), which gives the frequency comparison above. We use the diameter estimates with log n = O(log N).

* In Routing §3, excluding a set of size at most R^165 before pruning J costs O(P² R^165) vertices. Their degree sum e is O(√N P² R^165). Central block attachments cost O(e P^4) edges since each has O(P²) vertices and there are at most e attachments. There are O(e) defective vertices, with no initial broken threads. The maximal sides meeting defects cost O(e P^4) further threads by their size O(P²) and simplicity, as in Routing §3. Thus the total lost is O(√N P^6 R^165), which is o(T/(2k+1)). This leaves another prescribed candidate at every step. The resulting block has order Ω(n/P²) and parameter O(P²).
* A short cycle through a remaining thread has length O(P² log N) by deleting one edge and using the diameter bound. Its closure has size O(P^4 log N), and the chosen minimum closure is no larger. The lengths and closure sizes are below R and R³ respectively. The connected complement has parameter κ = O(P^6 log N) = o(R), by the boundary subtraction in Routing §4. Its central block has more than R^10 vertices. The separator and common-partner arguments there use 2-connectivity and the surviving poles. Their number before exclusions is Ω(n/P²) by the matching bound, much larger than a side.
* All applications of pruning or the giant estimate in the reservoir and assembly steps have room. Even R^165 times P^12 is o(n/P²). The graphs used for these steps have order Ω(n/P²) and parameter O(P²) or at most R before pruning. In particular κ log N = o(R²). The first path to a reservoir has o(R²) arcs, and the initial residual search threshold O(κ times one plus the first path length) is o(R³). The proof in Routing §4 therefore still gives the o(R³) approach bound.
* The number of length families is O(P) = o(R). The R^41 candidates per length with reservations of size at most R^121 fit inside R^165. For q = 2g = O(P), the number of links is O(q²) = o(R²). With 100R³ pairs per length per link, the initial chain has length o(R^7). Routing §§5–6 can use a power target per link in [R^7,2R^7), with the same deficit and gain estimates. Their final length is 8q times the chosen power, hence a power of two. No upper bound in terms of log N is required.

Thus the dyadic case contradicts the assumed counterexample, subject to those routing arguments.

## 3. Counting the poles by defects

Now g has an odd divisor u greater than one. At most (2k+1)T = o(n/p) edges offer any length outside Λ. If an edge outside these exceptions has a bag containing no vertex counted by z, all interior vertices retain degree at least three within the piece including its poles. The poles are not adjacent since a traversal of length one is impossible.

Take three copies of this bag with its poles, identifying corresponding poles across the copies. Each pole has degree at least three, and interiors are private. Any simple cycle using more than one copy must join the poles in two copies. Neither traversal can detour into a one-vertex attachment. Their lengths are both divisible by u, so the cycle cannot have power-of-two length. A cycle within one copy was already impossible. This gives a counterexample of order at most 3·2P+2.

If the construction is unavailable, every nonexceptional edge bag meets a lost vertex. Bags are disjoint, so M ≤ z+o(n/p). The number of poles is at most 2M/3 by minimum core degree. Deleting them proves §1.

## 4. Recurse on both sides

Remove the vertices of degree greater than √N, writing S for that set. By the bounded average degree theorem of [Liu and Montgomery, Theorem 1.1](https://arxiv.org/abs/2010.15802), |S| = O(√N) = o(b). On the remaining induced graph, whenever a current part has order greater than b and a nonempty subset X through half its order with fewer than |X|/P outside neighbours in the part, split it into X and its complement. Mark the outside neighbours in the complement. Recurse on **both** parts, keeping marks in place until the end.

A vertex belongs to at most floor(log₂ N) chosen smaller sides since its containing part at least halves each time. Thus the union A of S and all marks has size at most |S|+N log₂(N)/P ≤ b+o(b). Every edge between terminal parts has a marked endpoint, at the split that separated its ends.

In all terminal parts together, vertices that have lost any original neighbour lie in the closed neighbourhood of A. In particular the sum of the z counts in large parts is at most μ. Marks alone would not suffice here. Each large part satisfies §1 and the uniform errors sum to o(b). Unless a small witness was found, delete A and all the poles supplied by §1 in large parts. This costs at most

    b + (2/3)μ + o(b) ≤ 2μ,

since μ ≥ b. All edges between terminal parts are cut. Small parts have at most b vertices and the large ones fragment into components of order at most 2P < b. For a path decomposition keep all deleted vertices in every bag and add each remaining component in turn. This proves the first statement.

## 5. A single exact half

Assume H ≤ b/100. This time remove S as a single initial piece, and then split only the surviving remainder, peeling off the smaller side each time. Stop at order at most b or when there is no eligible cut. The number of subsequent marks is now at most N/P = o(b). The remaining order r is greater than b/2 since the last peel removed at most half. The remainder has at most H+N/P vertices with a lost neighbour. Indeed losses to S are bounded by the incidence sum, and each loss to a peeled piece is marked on the surviving side.

As in Profile §1 choose provisional colours for entire removed pieces, including S. Start with target ceil(N/2). For a piece of size a removed from order n, colour it red and subtract a if the target exceeds n−a, otherwise colour it blue. Since a ≤ n/2 this preserves feasibility. Swap the colours and complement the residual target if necessary so it is at most r/2. The full target is now either rounded half. Exclude S and all marked vertices from the red set irrespective of colour. This costs o(b) red vertices.

If r ≤ b, fill the adjusted target arbitrarily among unmarked remainder vertices. Otherwise use §1. Unless we get the small witness, the number of poles in the remainder is at most (2/3)(H+o(b)) < b/50. Exclude them and fill from whole components of the remainder minus poles and marks, splitting at most one component of order at most 2P. There is room in either case since the target is at most r/2+o(b). Across the peeled pieces all surviving edges between different parts have an excluded endpoint. The red boundary is contained in S, the marks, and either the small remainder or the poles and one split component. Trimming one red vertex if needed adds at most one boundary vertex. Thus the boundary has size at most 2b.

## Checks and limits

Run python3 checks.py. Across 98304 graph and parameter pairs on six vertices the recursive charge checks passed. Counting only marked vertices missed lost endpoints in 40946 cases. The script also tests 20 small length families with an odd gcd factor. These are bookkeeping tests, without imposing the counterexample hypotheses.

Build with lean -o Peel.olean Peel.lean using Lean 4.33.1. With this directory on LEAN_PATH run Math Harness lean-replay --reviewed Peel.json. The certificate checks selected exponent comparisons, integer inequalities and divisibility. It does not certify the routing theorem, the asymptotics or the full graph argument. The construction leaves the small-witness case and graphs already admitting the indicated decompositions unresolved.
