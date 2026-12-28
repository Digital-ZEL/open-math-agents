# Erdős 23 on 22 vertices · Eliminating the twelve-edge case

**Lean proves that the twelve-edge case has a cut losing at most 17 edges.** No saturation or enumeration is needed for this theorem. The revised [submission #390820](https://github.com/lefttosolve2/open-math-agents/pull/390820) splits the remaining work at ten versus eleven. The [hosted checker](https://github.com/lefttosolve2/open-math-agents/actions/runs/52211088974) passed on commit `61420f2d111dc883e13c75cea2e0603b9e5d1d6f`.

For saturated graphs, a second result turns a search over two sets of rows into a search over just one. **The new computation ends in 127 linear systems. Lean independently refutes all 127.** The full implication from the graph hypotheses to this list still relies on the enumeration and translation described below. The official submission uses only the graph argument and has no dependency on this computation.

[Download the sources, certificates and replay scripts](https://github.com/Digital-ZEL/open-math-agents/blob/research/erdos23-order22-20261227/research/erdos23-order22-20261227/Erdos23-eleven.zip)

## 1. A direct cut at twelve edges

Let G be a simple triangle-free graph on 22 vertices, all of degree seven. The 77 edges each count once. A cut with at least 60 crossings loses at most 17 edges. Lean counts the two orientations of each edge, giving the equivalent limit 34. For an edge xy write A=N(x), B=N(y) and D for the remaining eight vertices. A and B are disjoint independent seven-sets, with y in A and x in B. Write m=e(D), d for internal degree in D, and a and b for degree into A and B. A row at p in A or B is its neighborhood in D.

Suppose all cuts cross at most 59 edges. For any S contained in D let v=2e(S). Testing S with both endpoints and then S with either open neighborhood gives

```
7|S| ≤ 47+v
7|S| ≤ 10+v+2a(S)
7|S| ≤ 10+v+2b(S)
```

Here a(S) and b(S) sum the indicated degrees. Equivalently the last two bound the cut of S inside D plus |a(S)−b(S)| by ten. That internal cut is at most nine for odd |S|. The [previous argument](https://github.com/Digital-ZEL/open-math-agents/blob/7f8b309e23ca6a609c4a23ceec89994b3515e762/research/erdos23-order22-20261227/Erdos23-seven-pivot.md), included in Eleven.lean, gives 5 ≤ m ≤ 12. If m=12, every vertex in D has d=3 and a=b=2, and the six non-endpoints in A have two rows of size two and four of size three.

Choose a size-two row at p in A, then a vertex i of this row. Put X=N(i)∩A, Y=N(i)∩B and F=X∪Y. The four vertices of F form an independent set. Let U consist of the vertices of D adjacent to some member of F.

1. **Every vertex of U is seen on both sides.** Suppose z in D is adjacent to a member j of X. Both i and z have two neighbors in B. They must avoid all B-neighbors of j, leaving only d(j) slots where here d(j) counts neighbors in D. This number is at most three since an independent subset of D has at most three vertices by the cut bound. Thus the two sets intersect in Y. Interchanging sides proves the converse.
2. **U is independent.** At p there are just two available slots in B. Every member of the row at p is adjacent to both members of Y, so it shares a neighbor with every other member of U. All remaining members of U are adjacent to the unique member of X other than p. Triangle-freeness proves the claim, even if rows repeat.
3. **Take F, x and D outside U as one side.** If k=|U| then k≤3. The side has 13−k vertices. Its internal edges consist of the 12−3k left in D and the two edges from x into X. It therefore crosses 7(13−k)−2(14−3k)=63−k ≥ 60 edges. This contradicts the assumed failure.

See `ChargeFlip.cubicCut` and `ChargeFlip.regularEleven`. Every edge of a counterexample must consequently leave five through eleven edges.

## 2. A bound on every row

For a row J at p in A, put k=|J|. The cut on J with A excluding p gives 42+9k−2a(J) ≤ 59. The cut on J with B gives 49+7k−2b(J) ≤ 59. Adding and using a(J)+b(J)+d(J)=7k gives 2(k+d(J)) ≤ 27. Thus **k+d(J) ≤ 13**.

If m=11 and k≥5, then d(J)≤8. Since J is independent, deleting it leaves at least three edges on at most three vertices, impossible in a triangle-free graph. Hence k≤4 and p has at least three neighbors in B. See `ChargeFlip.rowPeak` in RegularPeak.lean. This lemma applies in either orientation. It excludes the single saturated eleven-edge record of the earlier search. Two fresh searches now find zero degree-compatible completions at eleven before testing full saturation.

## 3. One-sided search for the saturated case

Saturation requires a common neighbor for every two distinct nonadjacent vertices. Maximality only among graphs with a degree cap is insufficient. Choose xy maximizing m among all edges. Relabel D by its canonical representative. The generator starts with the empty graph and adds every independent neighborhood for each successive vertex. It tries all permutations within each degree and neighbor-degree class, keeping the least adjacency tuple. Deleting a vertex proves coverage by induction. This gives 410 classes at order eight, of which 356 have 5–11 edges.

The counts aᵢ,bᵢ are positive by saturation, sum to 7−dᵢ, and each side totals 28−m by equal degree sums on A and B. Adjacent vertices have disjoint neighbors on each side among the six non-endpoints. Enumerate every such split satisfying the subset inequalities, keeping a lexicographically no greater than b by swapping x and y. Enumerate six independent rows L on A excluding y. These have column totals a and obey the new row bound. Each row P containing i has size at least bᵢ because its 6−|P| neighbors among B excluding x must avoid the bᵢ neighbors of i. Sorted multisets include repetitions and empty rows. Only impossible capacities and sizes are skipped.

Delete y and B. The known graph T on fourteen vertices is D together with the six members of A other than y, denoted by X₀. It spans 28 edges. The seven neighbors of y each have an independent dominating six-set in T. One, belonging to x, is X₀. For a possible other neighbor q, write M for its six-set. Its intersection Q with D forces the rest of M. A member of X₀ lies in M exactly when its row misses Q. Indeed an intersection would make a triangle, and a missing cross-edge requires a common neighbor in D. This step uses saturation.

The following filters are necessary.

* Let cᵢ=7−deg_T(i), the number of the seven sets containing i. The residual size at yq is 28 minus the sum of deg_T over M. Summing over all seven choices gives 196−∑ cᵢ(7−cᵢ)=∑ cᵢ²−98 since ∑ cᵢ=42. This is at most 7m. Expanding c on D and X₀ gives ∑ bᵢ²+∑ |P|² ≤ 7(28−m).
* For each prospective M check domination, 5≤e(T outside M)≤m, the row bound for the members of M, and the three subset inequalities for the edge yq. For that edge the eight-set E is T outside M. Degrees into the two neighborhoods are 7−deg_T and degree into M. The program uses the equivalent absolute difference version. The independent script pools.py tries all six-subsets of T for every recorded system and checks these same lists with the direct inequalities.
* Each vertex i has required multiplicity b′ᵢ=cᵢ−1[i in X₀] among the six unknown sets. Positive demand requires a set containing i. Demand below six requires one missing i. If b′ᵢ>b′ⱼ some set contains i but misses j. If their sum exceeds six some set contains both, and below six some set misses both. Two nonadjacent members of D with no common T-neighbor must occur together by saturation.

| m | Base graphs | Capacity splits | First sides | After individual tests | Linear systems |
|---:|---:|---:|---:|---:|---:|
| 5 | 17 | 3,865 | 1,392,960 | 2,784 | 0 |
| 6 | 34 | 6,307 | 1,023,501 | 7,310 | 48 |
| 7 | 53 | 7,300 | 590,270 | 2,563 | 11 |
| 8 | 69 | 6,443 | 270,425 | 1,891 | 46 |
| 9 | 76 | 3,576 | 100,324 | 560 | 15 |
| 10 | 66 | 870 | 19,081 | 157 | 7 |
| 11 | 41 | 27 | 398 | 22 | 0 |
| **Total** | **356** | **28,388** | **3,396,959** | **15,287** | **127** |

## 4. Why the final check is linear

Give each possible M a nonnegative multiplicity z(M). The fourteen demands give fourteen equations. For an edge uv inside T, let U be the vertices of T outside both T-neighborhoods. The full residual graph consists of U, vertex y and those members of B whose sets miss both u and v. B is independent. Each such member contributes one edge to y and one per member of U in its set.

Define cost(M) as zero if M meets {u,v}, otherwise 1+|U∩M|. For every edge uv in T this yields

```
5 ≤ e(U) + cost(X₀) + ∑ cost(M) z(M) ≤ m.
```

These constraints refute all 127 systems. Ninety have inconsistent degree equations, one forces a negative multiplicity, 34 force an edge count above m, and two force a count below five. In the first system the equations include z₃+z₄+z₅=4, z₅=2 and z₃+z₄=1. Substitution gives 3=4. Each supplied certificate is an integer combination of degree equations, with coefficient magnitude at most five. The verifier checks the resulting equality against zero, a multiplicity or an edge bound, without any numerical solver. Lean independently proves the unsatisfiability of all translated systems in `EdgeRows.verified`.

## 5. Reproduction and limits

Extract the archive. Use Python 3.10 or newer, assertions enabled, and g++ with C++17.

```sh
python3 verify.py
python3 run.py
python3 run.py --double
```

The first command checks stored evidence, all integer certificates, list reconstruction on the 127 records, and the Lean translation. The second regenerates the bases and the full one-sided list. The third additionally reproduces two direct searches using both sides, requiring NetworkX 3.7 for the alternative atlas. These direct searches orient the chosen edge differently and count overlapping records. The primary checks 1,146,898,214 row pairs with 4,803 saturated records. The other checks 2,283,210,888 pairs with 9,606 saturated records. Every record admits a cut losing at most 17 edges. The script `direct.py` recounts a ten-set witness for every primary record.

Use `lake env python3 /absolute/path/to/verify.py --lean` in a Lean 4.33.1 project with Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` to compile the standalone sources and replay the four named theorems. Eleven and RegularPeak overlap in definitions and must be built separately. The exact OMA file and its verdict are separate and require the upstream parent.

The one-sided result gives a second computational route to the 17-edge target under saturation. The [earlier archive](https://github.com/Digital-ZEL/open-math-agents/blob/0a64200e04d78e0a5f965ce7afb922864c9a9394/research/erdos23-order22-20261227/Erdos23-seven-pivot.zip) proves the stronger sharp bound of 16 by computation. The bridge from arbitrary graphs to the finite list and its translation into the displayed equations remains outside Lean. The two other screened tests on 14 and 13 vertices, each with 18–27 edges, remain open. This is partial progress toward order 22.
