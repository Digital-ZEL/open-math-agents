# Erdős 23, 78 edges: a low-side restriction with four compensators

Paper research note, 2026-12-04 UTC. An exact Claude Opus 5.5 response
proposed the lemma below. Codex independently checked its potential
mass table, cut identity, inequalities (1)–(8), and final tight-vertex
case split. It narrows **only** `|C′|=4` in the five-degree-10,
one-degree-9 pattern. It does not exclude that case and has no Lean or
hosted checker verdict.

Use the hypotheses and notation of the [prior reduction](78-edge-p5-m1-partial.md).
Thus `G` is triangle-free with 22 vertices, 78 edges, maximum degree
10, and at least 18 monochromatic edges in every two-coloring. The
independent high-degree set `S=T∪{m}` has five degree-10 vertices `T`
and one degree-9 vertex `m`. The remaining 16 vertices `D` induce 19
edges. For `x∈D`, write `a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, and
`δ=d_D(x)`. Put `H={a≥3}`, `L={a≤2}`, `Y=L∩N(m)`, `L₀=L∖Y`.
Both `H` and `Y` are independent. Every vertex satisfies
`δ≤τ+1`. Tight vertices (`δ=τ+1`) form a clique of size at most two.

The shifted potential `Ψ=Σ_D(a-3)(a+μ+δ-6)≤-3` gives
`W_C≥3+P_+-b`, where `C′={a≥4,a+μ+δ≤5}`, `W_C` is the absolute
negative mass from `C′`, `P_+` is total positive mass, and
`b∈{0,1}` counts a tight `(a,μ,δ)=(2,1,4)` vertex. Assume
`|C′|=4`. Each `C′` vertex contributes at most two units, so
`P_+≤5+b≤6`.

## Excluding `a≤1` from the low side

Any vertex with `a=0` costs at least nine positive units, exceeding
the allowance. An `L₀` vertex with `a=1` costs `2(5-δ)≥6`.
If one exists, the allowance forces `b=1`, `δ=2`, and no other
positive term. It is the only `L₀` vertex. Every `Y` vertex then
has `a=2`, with one tight `δ=4` vertex and all others `δ=3`.
Writing `y=|Y|`, we have `Σ_Yδ=3y+1`.

The exact edge identity

`Σ_Yδ=19-e_D(H,L₀)-e_D(L₀)`

gives `Σ_Yδ≥17`, since the sole `L₀` vertex has `δ=2`.
Coloring `Y∪T` against `(D∖Y)∪{m}` and using the minimum-loss
hypothesis gives the split cut

`Σ_Yδ≤10+Σ_Y(a-1)=10+y`.

It follows that `3y+1≤10+y`, hence `y≤4`, so
`Σ_Yδ≤13`, a contradiction. Thus every `L₀` vertex has `a=2`.

Now suppose some `Y` vertex has `a=1`. Let `y₁,y₂` count the `Y`
vertices with `a=1,2`; put `q=|L₀|`, `s₁=Σ_{Y:a=1}δ`,
`s₂=Σ_{Y:a=2}δ`, and `σ=Σ_{L₀}δ`. Let `t₁,t₀` count tight
vertices in `Y:a=1` and `L₀`, respectively. Tightness gives

`s₁≤2y₁+t₁`, `σ≤2q+t₀`, `t₀≤q`,
`b+t₁≤1`, and `b+t₁+t₀≤2`. (1)

The positive masses from `Y:a=1`, `Y:a=2`, and `L₀` are,
respectively,

`M₁=8y₁-2s₁`, `M₂=3y₂-s₂+b`, and `M₀=4q-σ`.

The split cut and edge identity give

`s₁+s₂≤10+y₂`, `e_D(H,L₀)+e_D(L₀)≥9-y₂`,
and therefore `y₂≥9-σ`. (2)

Using the first inequality in (2),
`M₂≥2y₂-10+s₁+b`. Since
`M₁+M₂+M₀≤P_+≤5+b`, we obtain

`8y₁-s₁+2y₂+4q-σ≤15`. (3)

Insert `y₂≥9-σ` from (2), then `σ≤2q+t₀` from (1):

`8y₁-s₁+3≤2q+3t₀`. (4)

The nonnegativity of `M₂` separately gives

`2q≤5+b+t₀+2s₁-8y₁`. (5)

Combining (4), (5), and `s₁≤2y₁+t₁` gives

`10y₁≤2+b+3t₁+4t₀`. (6)

Using `t₀≤q` in (5) instead gives

`4y₁≤5+b+2t₁-t₀`. (7)

If `y₁≥2`, the left side of (7) is at least eight, while its
right side is at most seven because `b+t₁≤1`. If `y₁=1`, (7)
and the total tight bound restrict the cases as follows:

| `(b,t₁)` | largest allowed `t₀` | largest right side of (6) |
|---|---:|---:|
| `(0,0)` | 1 | 6 |
| `(1,0)` | 1 | 7 |
| `(0,1)` | 1 | 9 |

Each is below the required ten. Therefore `y₁=0`.
Every low-side vertex has **`a=2`**.

## Consequences and remaining rows

Any `a=4` vertex is `D`-isolated: a `D` neighbor would have to
have `a≤1`, which was excluded. It has degree `4+μ≤5`, so it lies
in `C′`. An `a=5` vertex is also `D`-isolated; it lies in `C′`
exactly when `μ=0`. Consequently

`#{a=4}+#{a=5,μ=0}=4`.

The vertex and `T`-incidence counts reduce to
`n₂+n₃+n₄+n₅=16` and `n₃+2n₄+3n₅=18`.
Equations (2), (4), (5), and the tightness bounds leave these
necessary `L₀` count rows:

| `t₀` | `b` | `q=|L₀|` |
|---:|---:|---:|
| 0 | 0 | 2 |
| 0 | 1 | 2 or 3 |
| 1 | 0 or 1 | 1, 2, or 3 |
| 2 | 0 | 2 or 3 |

Every row must also satisfy `y₂≥9-σ`, the `m`-incidence count,
and all graph-level cuts. These are necessary degree rows, not
realizable graphs. The next obligation is to analyze the edges
between `a=3` vertices and the complementary `T`-pair classes of
the `a=2` vertices. The `|C′|=4` case and the full theorem remain
open.

A [later paper argument](78-edge-p5-m1-four-c-prime-exclusion.md)
uses this low-side restriction to exclude `|C′|=4`; it is not a Lean
or hosted checker result.
