# Two cycle lengths through a prescribed root from disjoint branches

Digital-ZEL · 31 December 2026 · Proposed result related to [Erdős #64](https://www.erdosproblems.com/64)

Let G be a finite simple 2-vertex-connected graph of order n and minimum degree at least three. Suppose every set of x vertices, 1 ≤ x ≤ n/2, has at least c x/log²(ex) external neighbours, for a fixed c > 0. Logs are natural. A branch at v consists of a simple cycle avoiding v and a path from v meeting the cycle only at its last vertex. Its size here counts all vertices other than v.

**Claim.** Fix A > 0. Suppose v has R branches disjoint outside v, each of size at most b, with b ≤ (log n)^A. For sufficiently large n and R ≥ C_c b³ log⁸(eb), some two simple cycles through v have lengths m and m+2, where

    m+2 = O_c(b log⁴(eb) + log³ n).

Moreover one can obtain Ω_c(R/(b² log⁴(eb)) + 1) such pairs, allowing different m, with no edge incident to v used in two different pairs. Sharing within a pair and away from v is allowed. No girth or degree upper bound is required.

This connects the branches in [the degree concentration argument](https://github.com/Digital-ZEL/open-math-agents/blob/c6fb733af3dd9a12afdac80ecb3709ca872e21ae/research/erdos64-rooted-fans/README.md). In particular, using also [the proposed expansion bound](https://github.com/Digital-ZEL/open-math-agents/pull/100), a sufficiently large expanding two-connected counterexample would have one vertex supporting at least

    exp((log n)/(2(log log n)^9))

pairs with the **same** m = O_c(log³ n), with the indicated separation at the root. This consequence depends on both earlier arguments. The claim above is independent of them.

## 1. A local path lemma

Consider a connected region on {v} ∪ D with a nonempty set of exits in D. Add a vertex t joined to the exits and to v. Suppose this augmented graph is 2-connected, the region has a cycle, and each nonexit in D has degree at least three. No degree bound is needed on exits. There are two roles, each specifying an exit and two simple v-to-that-exit paths in the region. For some signed integer d with |d| ≤ |D|, the changes in length from the first to the second path are respectively

    1+d,    1−d.

The two exits can be the same. A change may be zero or negative. The roles are intended for separate copies. This adapts the two-terminal argument of [the earlier note on adjustments](https://github.com/Digital-ZEL/open-math-agents/pull/97) to allow distinct exits.

Take an st-order starting at v and ending at t, so each other vertex has earlier and later neighbours. For existence, start with a cycle containing vt and order the complementary arc. Each component still outside has two different neighbours in the ordered set by 2-connectivity. Insert a path through that component between the two neighbours in the order and repeat.

Orient forward. In the region some vertex y has at least two incoming edges, since the latest vertex of a cycle does. Take the earliest such y, and its latest predecessor x. Then x differs from v and has exactly one incoming edge. It has another outgoing edge besides xy, since either x is an exit with edge xt, or its degree is at least three.

Take a directed prefix P from v to x, and a prefix Q from v to y using a predecessor earlier than x. Choose a suffix H from x to t avoiding xy and a suffix K from y to t. The choices exist by the order. The only vertex of Q later than or equal to x is y, and H cannot pass through y because x is its latest predecessor and H avoids xy. Thus Q and H are disjoint. The order gives the remaining disjointness for the following four simple paths:

    P H          Q (yx) H
    Q K          P (xy) K.

Traverse yx backwards in the first row. Delete the final edge into t in each path. This preserves the exit within each row and gives the two roles with d = length(Q)−length(P). The artificial edge vt is never used.

## 2. Closing two regions

Here are explicit size parameters. Put φ(x)=x/log²(ex). Choose a nondecreasing integer F(a) ≥ a of order O_c(a log²(ea)) such that x ≤ F(a) whenever cφ(x) ≤ a, for integers a,x ≥ 1. For example one can take the maximum of a and all such x. The growth estimate follows by substituting K a log²(ea) into φ and taking K large depending on c, using eventual monotonicity. Define

    M = b+1+F(b+1),     h = 2M+1+F(2M+1).

We may assume b is an integer at least three. All sizes here are polylogarithmic. After deleting at most a ≤ 2M+1 vertices (a positive), a unique component larger than n/2 remains, called the giant. Indeed a failure would allow a union of components of size between n/4 and n/2 by taking a component in that range or accumulating smaller ones. Expansion precludes this. The union of the other components then has size at most F(a) by expansion.

For each branch delete v and all its other vertices. Let D be everything outside the resulting giant except v, so |D| ≤ M. The giant is exactly G−({v} ∪ D). Declare a vertex of D an exit if it has a neighbour in that giant. The graph on {v} ∪ D is connected, since each nongiant component has a neighbour on the deleted branch or at v. The augmented graph of Section 1 is 2-connected: contract the connected giant to t and add vt if necessary. After deletion of any vertex other than t, connectivity follows from G with that vertex deleted, and after deletion of t from connectivity of the region. There is an exit by connectivity of G−v. Nonexits in D have kept all neighbours and the original branch supplies a cycle.

The sets D from the disjoint branches are disjoint or nested. In G−v each is connected because the branch minus v is connected and every other component outside the giant must attach to it. If one branch minus v meets another D, it is contained there and the other giant survives deletion of this branch, giving containment of the corresponding sets. If neither meets the other's D, each connected D avoids the other branch and lies in its giant. Keep the distinct maximal D. There are at least R/M of them since each contains at most M disjoint nonempty branch interiors (here meaning the entire branch minus v).

Choose the two roles of Section 1 for each retained region. Pigeonhole the signed difference d, retaining N ≥ R/(M(2M+1)) disjoint regions with the same d. For each of the two exits in each region, choose a connected set of h vertices inside its giant containing a neighbour of the exit. Call their union a witness. It meets at most 2h other regions since their D sets are disjoint and the witnesses avoid v.

Take two regions neither of whose witnesses meets the other's D. Delete v and both D sets. The two connected witness sets for each region survive, and each belongs to the new giant by its size. Use the first role at one region and the second role at the other. Connect the chosen exits by edges to their witness sets and a simple path inside the new giant between those neighbours. Keeping this connector fixed, the two first paths through the regions close to a simple cycle through v. Replacing both by their second paths gives another such cycle, longer by exactly two. This works even when one replacement shortens its part.

For the length estimate a connected giant after deleting at most a = 2M+1 vertices has diameter O_c(h+log³ n). Grow a ball inside the giant. Connectivity suffices until size F(2a)+1 = O_c(h), using the explicit maximum choice of F (or take F(a) of order Θ_c(a log²(ea))). Thereafter the deleted vertices cost less than half the original lower bound on external neighbours until the ball exceeds n/2. The growth factor is at least 1+c/(2 log²(en)), giving O_c(log³ n) more steps. The two regional paths have at most M edges each. This proves the length estimate.

Among any j remaining regions there are at most 2hj directed witness intersections. For j ≥ 4h+2 this is less than the number of unordered pairs. Greedily selecting pairs and dropping both regions therefore leaves at most 4h+1 unused regions. In particular N ≥ 8h+2 suffices for at least N/4 pairs. The condition R ≥ C_c b³ log⁸(eb) implies this for sufficiently large C_c since M = O_c(b log²(eb)) and h = O_c(b log⁴(eb)). Different pairs use different D sets for their edges incident to v. The connectors can overlap each other but never use v.

## 3. Application and limitation

The cited degree concentration note with the expansion hypothesis supplies R ≥ exp((log n)/z^9) branches at one vertex with b = O_c(z^8), z = log log n. The polynomial loss in b and log(eb), followed by pigeonholing the O_c(log³ n) possible values of m, costs a factor at most exp((log n)/(2z^9)) for large n. This gives the stated conditional consequence.

The argument does not prescribe m or its parity. For instance, start with triangles 0,1,2 and 0,3,4 sharing vertex 0 and add the path 1,5,6,3. The only cycle lengths are 3,5,6,7. This illustrates why the length gap alone does not give a power of two. The example has degree-two vertices, so it is not a counterexample to Erdős–Gyárfás.

## Verification

The Math Harness replay of Exits.certificate in Lean 4.33.1 checks the signed-difference identity after clearing subtraction, the pair count (with 2h as the witness budget) and a numerical threshold implication. The graph proof and asymptotic estimates are outside Lean. The Python tests enumerate ordered augmented regions through seven vertices and include failure controls.

    lean Exits.lean
    python3 checks.py
