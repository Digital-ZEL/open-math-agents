# Erdős 23, 78 edges: a low-side restriction with five compensators

Paper research note, 2026-12-04 UTC. This continues the
[`|C′|=4` exclusion](78-edge-p5-m1-four-c-prime-exclusion.md) but
uses only the general cut and potential premises from the
[`p=5, |M|=1` reduction](78-edge-p5-m1-partial.md).
It excludes one low-side vertex type and bounds another when **`|C′|=5`**. It does not
exclude all five-compensator graphs and has no Lean or hosted checker
verdict.

Assume a triangle-free graph on 22 vertices with 78 edges, maximum
degree 10, and at least 18 monochromatic edges in every two-coloring.
Its independent high-degree set `S=T∪{m}` has five degree-10
vertices `T` and one degree-9 vertex `m`. The remaining set `D` has
16 vertices and 19 internal edges. For `z∈D`, put
`a=|N(z)∩T|`, `μ=[zm∈E]`, `τ=a+μ`, `δ=d_D(z)`.
Every vertex obeys `δ≤τ+1`; tight vertices (`δ=τ+1`) form a clique
of size at most two. Put `H={a≥3}`, `Y={a≤2,μ=1}`, and
`L₀={a≤2,μ=0}`. Both `H` and `Y` are independent.

The shifted potential `Ψ=Σ_D(a-3)(a+μ+δ-6)≤-3` gives
`W_C≥3+P_+-b`, with `C′={a≥4,a+μ+δ≤5}` and `b∈{0,1}`
counting a tight `(a,μ,δ)=(2,1,4)` vertex. Assume `|C′|=5`.
Then `W_C≤10`, so `P_+≤7+b≤8`. Vertices with `a=0` have
positive mass at least nine and cannot occur. The exact edge identity
and the `Y` split cut are

`Σ_Yδ=19-e_D(H,L₀)-e_D(L₀)`,

`Σ_Yδ≤10+Σ_Y(a-1)`.

## No vertex of `L₀` has `a=1`

Suppose `u∈L₀` has `a=1`. Its positive potential mass is
`2(5-δ(u))≥6`, with `δ(u)≤2`.

If `δ(u)=1`, its mass is eight. The allowance forces `b=1`,
`L₀={u}`, and every `Y` vertex has `a=2`, with one `δ=4` and
the others `δ=3`. Writing `y=|Y|`, this gives
`Σ_Yδ=3y+1`. The edge identity gives `Σ_Yδ≥18`, because
`e_D(H,{u})≤δ(u)=1`. The split cut gives
`3y+1≤10+y`, hence `y≤4` and `Σ_Yδ≤13`, a contradiction.
The case `δ(u)=0` costs ten positive units and is already impossible.

Now suppose `δ(u)=2`. Then `u` is tight and costs six units.
No `Y` vertex has `a=1`: if `b=0`, its minimum mass two would
exceed `P_+≤7`; if `b=1`, its minimum mass two would require
`δ=3` and a third tight vertex, while a nontight one costs at
least four. Thus every `Y` vertex has `a=2`.

If `b=1`, the only possible additional `L₀` vertex is a
nontight `(a,μ,δ)=(2,0,2)` vertex of positive mass two.
Indeed, a mass-one vertex would be a third tight vertex, and all
other types exceed the two remaining positive units.
If `L₀={u}`, the two unused positive units can lower the
degree sum of the nontight `Y` vertices by at most two. Hence
`Σ_Yδ≥3y−1`. The split cut gives `y≤5` and then
`Σ_Yδ≤10+y≤15`, whereas the edge identity gives
`Σ_Yδ≥19−δ(u)=17`, a contradiction.

If `L₀={u,x}`, the positive-mass allowance is exhausted.
The tight `Y` vertex has `δ=4`, and every other `Y` vertex
has `δ=3`, so `Σ_Yδ=3y+1`. The split cut gives `y≤4`
and `Σ_Yδ≤13`. The total `L₀` degree sum is four, and
the edge identity gives `Σ_Yδ≥19−Σ_{L₀}δ≥15`, since
every `L₀`-internal edge is counted at least once in
`Σ_{L₀}δ`. This is impossible.

Finally let `b=0`. If `L₀={u}`, the remaining positive-mass
allowance is at most one. Thus all `Y` vertices have `a=2`,
with total degree `Σ_Yδ=3y-ε` for some `ε∈{0,1}`.
The edge identity gives `Σ_Yδ≥17`, while the split cut gives
`3y-ε≤10+y`, hence `y≤5` and `Σ_Yδ≤15`, impossible.

The only other possibility is `L₀={u,x}`, where
`(a(x),μ(x),δ(x))=(2,0,3)` has positive mass one.
Both `u` and `x` are tight, hence adjacent. All seven positive
units are used, so every `Y` vertex has `a=2,δ=3` and all
five `C′` vertices have weight two. In particular these five
vertices are `D`-isolated and have `μ=0`, of type `(4,0,0)`
or `(5,0,0)`.

Put `A=e_D(H,L₀)` and `B=e_D(L₀)=1`. The total `L₀`
degree sum is `2+3=5`; the internal edge contributes two,
so `A≤3` and `A+B≤4`. The edge identity gives
`3y=Σ_Yδ≥15`, while the split cut gives `3y≤10+y`.
Thus `y=5`, `A=3`, and no `L₀`–`Y` edge exists.

There are now seven low vertices (`u,x` and five in `Y`),
five isolated `C′` vertices, and exactly four other vertices
in `H`. Of the 19 `D` edges, one is `ux`; no edge lies inside
`H` or `Y`, and no edge joins `L₀` to `Y`. Hence the four
remaining high vertices have total `D` degree 18.
Each has `D` degree at most four: an `a=3` vertex is nontight
because `u,x` already exhaust the tight budget, so
`δ≤τ≤4`; an `a=4` vertex can meet only `u`, the sole vertex
with `a≤1`; and an `a=5` vertex has no `D` neighbor because
there is no `a=0` vertex. Their total `D` degree is therefore
at most 16, a contradiction.

Thus **every `L₀` vertex has `a=2`** when `|C′|=5`.

## At most one `Y` vertex has `a=1`

Let `y₁,y₂` count the vertices of `Y` with `a=1,2`, respectively;
`a=0` was excluded above. Write `q=|L₀|`, let `s₁,s₂` be the
corresponding `Y` degree sums, and put `σ=Σ_{L₀}δ`.
Let `t₁,t₀` count tight vertices in `Y:a=1` and `L₀`.
Since `Y` is independent, `b+t₁≤1`; the total tight-vertex rule
also gives `b+t₁+t₀≤2`. Degree caps imply

`s₁≤2y₁+t₁`, `σ≤2q+t₀`, and `t₀≤q`. (1)

The three low-side positive potential masses are

`M₁=8y₁-2s₁`, `M₂=3y₂-s₂+b`, `M₀=4q-σ`.

The `+b` removes the single negative unit of a tight `Y:a=2`
vertex. All three masses are nonnegative and their sum is at most
`P_+≤7+b`. The split cut gives `s₁+s₂≤10+y₂`.
The exact edge identity and `σ≥e_D(H,L₀)+e_D(L₀)` give
`y₂≥9-σ`. Combining these inequalities yields

`8y₁-s₁+2y₂+4q-σ≤17`, hence
`8y₁-s₁+1≤3σ-4q≤2q+3t₀`. (2)

Using only `M₁+M₀≤7+b` gives
`2q≤7+b+t₀+2s₁-8y₁`. (3)

Equations (1)–(3) imply

`10y₁≤6+b+3t₁+4t₀`. (4)

Indeed, substitute (3) into (2) and then use
`s₁≤2y₁+t₁`. Under `b+t₁≤1` and `b+t₁+t₀≤2`, the right
side of (4) is at most 14: its maximum occurs at
`(b,t₁,t₀)=(0,0,2)`. Therefore `y₁≤1`. If `y₁=1`,
equation (4) forces `t₀≥1`, because with `t₀=0` its right
side is at most nine.

## The single `Y:a=1` vertex forces a second low-side tight vertex

Suppose `y₁=1` and `(b,t₁,t₀)=(0,0,1)`, allowing a tight
vertex in `H` as well. Then (1) gives `s₁≤2`, while (2)
and (3) reduce to

`9-s₁≤2q+3`, `2q≤2s₁`.

These force `s₁=2` and `q=2`: otherwise `q≤s₁≤2` and
`2q≥6-s₁` cannot both hold. Equality throughout gives
`σ=2q+t₀=5` and `y₂=9-σ=4`.
Now `M₁=4` and `M₀=3` exhaust `P_+≤7`, so `M₂=0` and
`s₂=3y₂=12`. The `Y` degree sum is therefore 14. The edge
identity gives `A+B=19-14=5`, where
`A=e_D(H,L₀)` and `B=e_D(L₀)`. But
`σ=A+2B+e_D(L₀,Y)=5`; hence `B=e_D(L₀,Y)=0`.

There are `q+y₁+y₂=7` low vertices and nine high vertices.
The five `C′` vertices each have weight two, since
`W_C≥3+P_+-b=10` and `W_C≤10`. Their only possible types
are `(a,μ,δ)=(4,0,0)` and `(5,0,0)`, so they are isolated
in `D`. Exactly five low vertices meet `m`; its other four
neighbors lie in `H`. Thus the four high vertices outside `C′`
all meet `m`. They cannot have a `D` edge to any `Y` vertex,
which also meets `m`, by triangle-freeness. No `C′` vertex
has a `D` edge, no `L₀`–`Y` edge exists, and `Y` is independent.
Every `Y` vertex would have `δ=0`, contradicting its degree
sum 14.

Thus **at most one `Y` vertex has `a=1`; if it exists, exactly
two vertices are tight, including at least one `L₀` vertex**.
An exact Opus 5.5 referee identified the degree-sum gap repaired above
and proposed the following further exclusion. Codex checked its
inequalities and case split independently.

## Excluding the single `Y:a=1` vertex

Suppose `y₁=1`. The preceding sections leave exactly three tightness
triples `(b,t₁,t₀)`: `(1,0,1)`, `(0,1,1)`, and `(0,0,2)`.
Write `A=e_D(H,L₀)`, `B=e_D(L₀)`, and `E=e_D(L₀,Y)`.
Then `σ=A+2B+E` and `s₁+s₂=19−A−B`.

In the first two triples, the tight pair straddles `Y` and `L₀`.
The pair must be adjacent, so `E≥1`. Consequently
`s₁+s₂≥20−σ`, and the split cut implies `y₂≥10−σ`.
Using this in the earlier inequality
`8y₁−s₁+2y₂+4q−σ≤17`, with `y₁=1`, yields

`11−s₁≤3σ−4q≤2q+3`. (5)

If `(b,t₁,t₀)=(1,0,1)`, then `s₁≤2` and (3) gives
`2q≤1+2s₁`, so `q≤s₁`. Equation (5) now requires
`11−s₁≤2s₁+3`, or `s₁≥3`, impossible.

If `(b,t₁,t₀)=(0,1,1)`, then `s₁=3`. Equation (3)
gives `q≤3`, while (5) forces `q=3` and `σ≥7`.
The degree cap gives `σ≤2q+1=7`, hence `σ=7`.
The potential/cut inequality gives `10+2y₂≤17`, so
`y₂≤3`; the strengthened split cut gives `y₂≥10−σ=3`.
Thus `y₂=3`. But `s₁+s₂≥20−σ=13` requires
`s₂≥10`, whereas `b=0` gives `s₂≤3y₂=9`.

Finally suppose `(b,t₁,t₀)=(0,0,2)`. Equation (3),
`s₁≤2`, and `t₀≤q` force `q=2`, `s₁=2`.
Both `L₀` vertices are tight, so `σ=6`; they are adjacent,
so `B=1` and `A+E=4`. Here `M₁=4` and `M₀=2`,
leaving `M₂=3y₂−s₂≤1`. The split cut gives
`s₂≤8+y₂`; together these imply `y₂≤4`.
The edge identity gives `s₁+s₂=18−A≥14`, since
`A≤4`, hence `s₂≥12`. With `b=0`, also
`s₂≤3y₂≤12`, so `y₂=4`, `s₂=12`, `A=4`, and
`E=0`.

There are seven low vertices, hence nine in `H`, of which five
are in `C′`. The five `Y` vertices meet `m`, so exactly four
high vertices meet `m`. As `P_+≥M₁+M₀=6`, the potential bound
gives `W_C≥9`: at most one `C′` vertex has weight one.
All 14 `Y`-edges go to `H`, because `Y` is independent and
`E=0`. Triangle-freeness makes their high endpoints avoid
`m`, as every `Y` vertex meets `m`.

If `W_C=10`, all five `C′` vertices have type `(4,0,0)`
or `(5,0,0)`, and are isolated. The four other high vertices
all meet `m`, leaving no high endpoint for the 14 edges.
If `W_C=9`, the unique weight-one `C′` vertex is either
`(4,1,0)` or `(4,0,1)`; the other four are isolated.
In the first case, only one high vertex outside `C′` can
avoid `m`. Its `D` degree is at most four: if `a=3`, use
`δ≤a+μ+1=4`; if `a=4`, it can meet only the one `a=1`
low vertex; if `a=5`, it has no `D` neighbor. This is
below 14.
In the second case, all four high vertices outside `C′`
meet `m`, and the only high vertex available to `Y` has
`D` degree one. Both are impossible.

Therefore **every low vertex has `a=2` when `|C′|=5`**.
This is a paper reduction; it does not exclude the entire
five-compensator graph case. Other low-side patterns
and the full five-compensator graph case remain open. This note
does not change the status of other 78-edge degree patterns or
the full Erdős 23 problem.

A [subsequent paper exclusion](78-edge-p5-m1-five-c-prime-exclusion.md)
uses this low-side lemma to rule out exactly five compensating
vertices in this degree pattern. It has no Lean or hosted checker verdict.
