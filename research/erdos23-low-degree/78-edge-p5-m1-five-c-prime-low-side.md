# Erdős 23, 78 edges: a low-side restriction with five compensators

Paper research note, 2026-12-04 UTC. This continues the
[`|C′|=4` exclusion](78-edge-p5-m1-four-c-prime-exclusion.md) but
uses only the general cut and potential premises from the
[`p=5, |M|=1` reduction](78-edge-p5-m1-partial.md).
It excludes one low-side vertex type when **`|C′|=5`**. It does not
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
Therefore the total `L₀` degree sum is at most four. The tight
`Y` vertex has `δ=4`, and all other `Y` vertices have `δ=3`,
so `Σ_Yδ=3y+1`. The split cut gives `y≤4` and
`Σ_Yδ≤13`. The edge identity gives
`Σ_Yδ≥19-Σ_{L₀}δ≥15`, since every `L₀`-internal edge is
counted at least once in `Σ_{L₀}δ`. This is impossible.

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
The possible `Y` vertices with `a=1`, other low-side patterns,
and the full five-compensator graph case remain open. This note
does not change the status of other 78-edge degree patterns or
the full Erdős 23 problem.
