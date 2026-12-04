> Paper research note, 2026-12-04 UTC. This is a corrected version of an exact Claude Opus 5.5 response. A second independent Opus referee found the case analysis sound conditional on the cut inputs; Codex checked those inputs from the 91-edge hypotheses and independently enumerated the nine final integer rows. The original response had a non-load-bearing early c=3 neighbour list error, corrected below. No Lean or hosted Open Math Agents checker has accepted this argument. The full Erdős 23 target and the 91-edge s=1 row remain open.

# Result: the s=0 residual is excluded by a paper argument

The residual, as you stated it, admits **no** graph. The argument below is a complete case analysis, but I have checked it only by hand. It has not been machine-checked. Every count is written out so a checker or Lean formalization can follow it line by line.

To avoid clashing with your *s*, I write **h** for the number of D-vertices with c=6 ("hubs") and **n_k** for the number with c=k. For w∈M, let A_w=N(w) and D'_w=D∖A_w.

## Lemmas (all derived from the stated hypotheses)

**L1.** If z∈D'_w, then d_{A_w}(z)≥4, from the single move 2d_A(z)−8≥−1. Since z has degree 8, split among M, A_w and D'_w, this gives **d_{D'_w}(z) ≤ 4−c(z)**.

**L2.** c(x)≠5. If c(x)=5, then x∈D'_w for the missing w, and L1 gives 5≤4. So c ∈ {0,1,2,3,4,6}.

**L3 (neighbour cost).** Suppose c(x)≤4, with K=N_M(x) and L=M∖K.
- Every D-neighbour y of x has N_M(y)⊆L, by triangle-freeness.
- For each w∈L, x∈D'_w, so at most 4−c(x) neighbours of x miss w.
- Summing over w∈L gives

  **Σ_{y∈N_D(x)} (6−c(x)−c(y)) ≤ (6−c(x))(4−c(x)).**

Specialized to each value of c(x):
- **c=4:** all 4 D-neighbours have N_M(y)=L exactly, so c(y)=2.
- **c=3:** Σ(3−c(y))≤3. At this point neighbours may have c∈{0,1,2,3}; c4 and hub neighbours are impossible. After Step 3 proves n₁=0, the possibilities reduce to {0,2,3}. Any c=3 neighbour has neighbourhood exactly L.
- **c=2:** Σ(4−c(y))≤8.
- **c=1:** the 7 neighbours satisfy Σc(y)≥20. Since c(y)≤3 (no c4 or hub neighbours), all neighbours have c=3 except at most one, which has c=2.

**L4.** σ_w=54−e(M,D'_w), and e(M,D'_w)=19−e(D'_w)≤19. So **σ_w≥35**.

**L5 (M∪Z cut).** Colour M∪Z red and D∖Z blue, for any Z⊆D. The loss is 37−f(Z), where

  **f(Z)=Σ_Z(8−2c)−2e(Z)**.

The residual hypothesis requires **f(Z)≤19**.

**L6.** codeg(w,w')≥4, and each w has at most one partner with codeg 4. These are your stated facts.

## Step 1: h=0 is impossible

With no hubs, every c≤4. By L4, each w has 9 neighbours with Σc≥35, so at least 8 of them have c=4.

- Counting M–C4 incidences: 4n_4≥48, so n_4≥12.
- By L3(c=4), the C4–C2 edges number 4n_4≥48.
- Each c2 vertex has D-degree 6, so n_2≥8.
- Then n_4+n_2≥20>16. Contradiction.

## Step 2: h≥1 forces n_0=2

Each hub has D-degree 2, and both neighbours have c=0. So n_0≥2.

Take Z=C0 in L5. Every c0 vertex lies in every D'_w, so by L1 it has at most 4 neighbours in C0.
- n_0=3: Mantel gives e≤2, so f≥20.
- n_0=4: Mantel gives e≤4, so f≥24.
- n_0≥5: 2e≤4n_0, so f≥4n_0≥20.

All of these violate L5, so **n_0=2**. Call the two vertices y₁,y₂.

Every hub is adjacent to both y₁ and y₂. So y₁≁y₂, since otherwise a hub would close a triangle.

## Step 3: n₁=0

Take Z=C0∪C1∪C2. By L3(c=1), C1 has no C0 or C1 neighbours, so e(C1,C2)≤n₁.

For each c2 vertex, let j₀,j₁,j₂ count its neighbours with c=0,1,2. L3 gives 4j₀+3j₁+2j₂≤8. Then
- 2e(Z)=Σ_{C2}(2j₀+2j₁+j₂)≤4n₂+e₁₂/2≤4n₂+n₁/2,
- f(Z)=16+6n₁+4n₂−2e(Z)≥16+5.5n₁.

If n₁≥1, then f≥21.5>19. So n₁=0.

## Step 4: only h∈{4,5,6} survive

Let T'=D∖(C6∪C0). It has 14−h vertices, all with c∈{2,3,4}, and Σc=54−6h. Two consequences:
- Subtracting three times the vertex count from the c-sum gives **n₄−n₂=12−3h**.
- From the C4–C2 edges, 4n₄≤6n₂.

Checking each value:
- h=1,2,3: n₂≥18, 12, 6 respectively. Then n₂+n₄ exceeds |T'|.
- h=7: n₄=n₂−9≥0 forces n₂≥9>7.
- h≥8: impossible in the same way, and h≤9 anyway.

Each w has exactly **9−h neighbours in T'**: all hubs lie in N(w), and no c0 vertex does.

A grouping fact used below: each c4 vertex with neighbourhood K needs 4 distinct c2 vertices with neighbourhood exactly M∖K. So any nonempty C4 "group" needs ≥4 identical c2 copies.

## Step 5: h=4 (n₄=n₂=k, n₃=10−2k, so k∈{0,4,5})

**k=0.** All 10 T' vertices have c=3.
- By L3(c=3), each has at least 4 neighbours with the complementary triple.
- So there is a single complementary class (K,L) with p+q=10 and p,q≥4.
- Each w has 5 T'-neighbours, so p=q=5.
- For w∈K and w'∈L, codeg=4+0=4. Each w∈K then has three partners with codeg 4, violating L6.

**k=5.** There is one group: all c4 vertices have neighbourhood K.
- Each K-point is already saturated by its 5 c4 neighbours, so all c2 vertices equal L={a,b}.
- Then codeg(K,a)=codeg(K,b)=4, violating L6.

**k=4.** All 4 c2 vertices equal L and all c4 vertices equal K.
- Incidence counts force the two c3 triples to partition M.
- A c3 vertex with triple T₁ needs 5 neighbours inside T₂, at cost ≤3.
- The available neighbours are: the single T₂-copy (cost 0), L-copies (cost 1 each), and the y's (cost 3 each). The cheapest choice of 5 costs ≥4. Contradiction.

## Step 6: h=5 (each w has 4 T'-neighbours; each y has 3 T'-neighbours)

Here n₂∈{3,…,6}, n₄=n₂−3 and n₃=12−2n₂.

**n₂=6 (n₄=3, n₃=0).**
- The structure is forced: 3 c4 vertices equal to K, 4 c2 vertices equal to L, and 2 c2 vertices r₁,r₂ partitioning K.
- Each L-copy has 3 c4 neighbours. Its 3 remaining neighbours have cost ≤8, which forces exactly {r₁,r₂,one y}.
- Then r₁ already has cost 8 from its 4 L-copies. It needs 2 more neighbours, each costing ≥2. Contradiction.

**n₂=5 and n₂=4.**
- There are exactly 4 L-copies, and they saturate a and b. So every c3 triple lies inside K.
- Such a c3 vertex needs 5 neighbours with neighbourhood ⊆{k,a,b}. Only L-copies (cost 1) and y's (cost 3) qualify.
- The cheapest choice is 4 L-copies plus one y, costing ≥7>3. Contradiction.

**n₂=3 (n₄=0, n₃=6).** There is one complementary class (K,L) with p+q=6 and p,q≥2.
- **p=2, q=4:** the c2 vertices are the 3 pairs of K. A c2 vertex has at most 4 L-copies as neighbours, so at least 2 of its neighbours are y's. Its cost is ≥4+8=12>8. Contradiction. The case p=4, q=2 is symmetric.
- **p=q=3:** the c2 vertices form a perfect matching of M, with 1 or 3 crossing pairs.
  - A K-copy needs 2 neighbours beyond the 3 L-copies.
  - At most one c2 pair lies inside L.
  - So its cost is ≥1+3=4>3. Contradiction.

## Step 7: h=6 (each w has 3 T'-neighbours)

Here n₂∈{6,7}.

- **n₂=6 (n₃=2).** A c3 vertex has at most 1 c3 neighbour. Its other 4 neighbours each cost ≥1, so its cost is ≥4>3. Contradiction.
- **n₂=7 (n₄=1).** The c4 vertex needs ≥4 c2 copies equal to L. But a∈L has only 3 T'-neighbours. Contradiction.

## Conclusion

No triangle-free graph satisfies the s=0 residual hypotheses. Specifically, there is no graph with:
- 22 vertices, 91 edges, Δ=9,
- min-loss ≥18,
- M independent with |M|=6 and degree 9,
- |D|=16 with degree 8.

Some notes for anyone checking this:
- **Codegree facts:** L6 (at most one codegree 4 per row) is needed only for h=4 with k=0 and k=5. The bound e(D')≤9 is never used.
- **Cuts beyond the given ones:** besides the A_w-neighbourhood moves you supplied, the proof uses only the M∪Z cut family (L5). This is the one step to check carefully against the global cut condition.
- **Status:** this is a hand proof only. No code, solver, Lean or checker was run.
