# Seven candidate weight lists at 112 edges

Suppose G is maximal triangle-free on 28 vertices with maximum degree nine, 112 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x such that the eighteen rows T outside its closed neighborhood span 40 edges. Use the [owner and column notation](endpoint40.md). The nine owners are the neighbors of x. Each row's weight counts its neighbors among them.

**The weights below four must be one of 12233, 22223, 123333, 222333, 1333333, 2223333 or 13333333.** For the last two lists add one five. Fill all remaining positions with fours. This is a computer-assisted necessary condition. Existence remains open.

## Triple costs

Write f(S) = w(S)+e(S) for weight plus induced edges and d(S) for degree sum in T. Now W = 112−9−40 = 63. As [before](endpoint40.md), f ≥ 16 on five rows, and d−e is bounded above by 8,12,18,21,24 at sizes one through five. Summing over extensions of four rows gives 224 ≤ 13f+63+21, so f ≥ 11 there.

For a triple J put p = f(J). On the other fifteen rows set c(i) = w(i)+deg_J(i). Their sum is at most 81−p by the deletion bound. Each c is at least 11−p, so 15(11−p) ≤ 81−p and p ≥ 6.

* At p = 6 every cost is five and deletion removes eighteen edges. The remaining graph has 22 edges. Each pair has degree sum at most six plus its adjacency indicator since thirteen rows span at least sixteen edges. If the maximum degree is t ≥ 4, then t ≤ 7 and the degree sum is at most t+t(7−t)+(14−t)(6−t) ≤ 36, impossible. Thus fourteen degrees are three and one is two.
* At p = 7 each cost is at least four. Any two fours must be adjacent by the five-row inequality, hence there are at most two. Since the sum is at most 74, the sum of positive excesses above five is at most one.

## Finite reduction

Enumerate sorted positive lists of length eighteen and sum 63 with deficit Σ max(4−w,0) ≤ 12 by the [deficit bound](https://github.com/Digital-ZEL/open-math-agents/pull/105). Thus excess above four is at most three. The cheapest five sum to at least ten by Mantel. This gives 89 lists.

Use column types given by weight submultisets of size zero through eight. Require the cheapest three, four, five and six entries when present to sum to at least 6,11,16,22 respectively. For six, adjoin the eight other owners. For a whole column of size three require seven since d ≤ 13 by the [single-owner floors](README.md), hence the cost sum is at most 63−p+13, excluding p = 6. Enumerate nine types with repetition in sorted order, requiring total use of weight v to equal v times its multiplicity. This leaves 64 lists.

Let L, B, H be the rows of weight below, equal to and above four respectively, with N = |B|. Apply the following tests to each list.

1. Add labeled rows of L in weight order with every independent neighborhood among earlier rows. Keep maximum degree at most four since five independent light rows violate f ≥ 16. Check the bounds on f for all triples, quadruples and five-sets in L.
2. For each triple J in L with p = 6 or 7 compute costs on L outside J. For H use base weights as lower bounds. At six require all these numbers to equal five. Any light row seeing all of J cannot meet B by triangle-freeness since each B row sees exactly one member of J. Require its degree in L outside J plus |H| to be at least two by the deletion result. At seven require costs at least four, with the cost-four set Z a clique of size at most two. Require the sum E of positive excesses above five among these numbers to be at most one.
3. Enumerate possible neighborhoods M in L of a row in B. Keep independent subsets with f(U)+|M ∩ U| ≥ 12 for every four-set U in L. At p = 6 require one hit on J. At seven allow at most two hits and require Z ⊆ M if there are none. Reject an empty family. At most a(J) rows of B may miss J, where a is zero at six and 2−|Z| at seven. At seven at most 1−E rows can hit J twice.
4. For two nonadjacent weight-one rows require their degree sum in L plus N−2 to be at most twelve. Indeed each B row missing both forms a triple of value six with them. All other B rows missing both must be adjacent to it, so at most two miss both.
5. For each S in L of size k from one through five set

       R = min(b[k]+e(S), Σ over S of (9−w(i))) − Σ over S of deg_L(i),

   using the deletion bounds b above. This bounds the number of edges from S to B. Require R ≥ N times the minimum of |M ∩ S|. For each choice of one or two distinct triples of value six or seven, if every M hitting all chosen triples hits S, require R ≥ N minus the sum of their a values. Finally for each triple of value seven, if every M avoiding S hits it twice, require R ≥ N−(1−E). These are necessary by counting the possible exceptions in step 3.

Here +5 or +55 indicates the weights in H. The table gives all positive counts of labeled light graphs passing these tests.

| List | Graphs |
|---|---:|
| 12233 | 8 |
| 22223 | 18 |
| 123333 | 203 |
| 222333 | 558 |
| 1333333 | 6600 |
| 2222333+55 | 24 |
| 2223333+5 | 972 |
| 2233333 | 20150 |
| 13333333+5 | 7560 |
| 22333333+5 | 81450 |

## Three exclusions

The [column intersection test](endpoint40.md) rejects all 77 type multisets for 2233333 and all 26 for 22333333+5. Here the seven-row test is unchanged since it only uses the fourteen-vertex floor.

For 2222333+55 all 24 graphs have the following form, checkable at step 5. Three twos form an independent triple J. The fourth two v sees all of J. Each three sees a different pair in J. These are all the light edges.

Now p = 6. In T outside J, v has no neighbors in L or B. Thus it sees both fives and has the unique degree two. Adding back the cost five, its degree in G is seven and every other row outside J has degree eight in G. Within J the three degrees in T sum to eighteen and each pair sums to at most twelve, forcing six each. Their degrees in G are also eight.

A size-eight column C belongs to an owner of degree nine. Deleting its closed neighborhood removes nine plus the sum of the degrees in G of the rows of C, since its neighbors are independent. By the [40-edge lower bound](exclude39.md) this sum of row degrees is at most 112−9−40 = 63. Hence C contains v. It avoids J and both fives by independence. It cannot contain a three since its cheapest six would sum to at most 21. Its type is therefore 24444444.

The initial type enumeration gives 69,831 multisets for this list, with minimum number of size-eight columns two. Two such columns share v and at least five of the nine fours. Yet the intersection bound for 24444444 is three, since subtracting one at four largest entries leaves the cheapest seven summing to 22. This contradiction finishes the reduction.

Two implementations agreed on the 64 lists passing the column tests and the ten lists surviving the light graph tests. The counts in the table use labeled enumeration without symmetry reduction.
