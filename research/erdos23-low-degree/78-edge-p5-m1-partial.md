# Erdős 23, 78 edges: the five degree-10, one degree-9 pattern

Paper research note, 2026-12-04 UTC. Two exact Claude Opus 5.5 requests
proposed the reductions below. The cut identities, degree counts, sign cases,
one-vertex classification, and final coloring were checked independently.
No Lean or hosted Open Math Agents checker verdict exists. This note does
**not** exclude the whole degree pattern.

Suppose a triangle-free graph `G` on 22 vertices has 78 edges, maximum
degree 10, and at least 18 monochromatic edges in every two-coloring.
Assume its vertices of degree at least nine are the independent set
`S=T∪{m}`, where `T` has five degree-10 vertices and `m` has degree nine.
Let `D=V∖S`; then `|D|=16`, `e(D)=19`, and there are 59 `S`-`D` edges. For
`x∈D`, put `a(x)=|N(x)∩T|`, `μ(x)=[xm∈E]`, `τ=a+μ`, `δ=d_D(x)`, and
`e(x)=d(x)-6`. Thus `Σ_D a=50`, `Σ_D μ=9`, `Σ_D δ=38`, and `Σ_D e=1`.

## Cuts and a necessary low-degree class

For any `X⊆D`, color `X` with `S∖Y` and `D∖X` with `Y⊆S`. Counting
monochromatic edges and then choosing the better color for each vertex of
`S` gives the necessary inequality

`e_D(X,D∖X) ≤ 1 + Σ_{s∈S} min(|N(s)∩X|, |N(s)∩(D∖X)|)`. (1)

With `Y=∅`, moving an independent `X` from the `S` side's opposite color
gives `Σ_X(δ-τ)≤1`; for general `X` it gives
`Σ_X(δ-τ)-2e_D(X)≤1`. In particular, `δ≤τ+1` for each vertex. Call
`x` **tight** when `δ=τ+1`. Two nonadjacent tight vertices would give
`19-1-1=17` monochromatic edges, so tight vertices form a clique. Since
`G` is triangle-free, there are at most two; if there are two, they are
adjacent.

The neighborhood `N(t)` of any `t∈T` is independent. Its cut gives
`Σ_{x∈N(t)}d(x)≤78-18=60`. Since `|N(t)|=10`, summing over `T` yields
`Σ_D a(x)e(x)≤0`. Because `Σ_D e=1`, the shifted potential

`Ψ := Σ_D(a-3)e = Σ_D ae - 3 ≤ -3`. (2)

Triangle-freeness makes `H={x∈D:a(x)≥3}` independent: endpoints of a
`D` edge have disjoint `T`-neighborhoods, and `3+3>5`. Write
`L=D∖H={a≤2}` and `L₁={a=2, μ=1}`. The signs in (2) are:

- A vertex with `a=3` contributes zero.
- A vertex with `a≥4` and `d≤5` contributes negatively. Call these
  vertices `C′`. Their possible `(a,μ,δ; weight)` types are
  `(4,0,0;2)`, `(4,1,0;1)`, `(4,0,1;1)`, `(5,0,0;2)`, where
  `weight=(a-3)(6-d)`. In particular each has `δ≤1`.
- In `L`, the only negative term is a tight `L₁` vertex, with
  `(a,μ,δ,d)=(2,1,4,7)` and contribution `-1`. Two such vertices cannot
  both be tight: they share neighbor `m` and cannot be adjacent, whereas
  two tight vertices would have to be adjacent.
- Every other nonzero term is positive. Indeed `δ≤τ+1` implies
  `d≤2τ+1`. A vertex of `L` outside `L₁` has `d≤5`; a vertex of `L₁`
  with `d=6` contributes zero. For `a≥4`, `d≥7` contributes positively.

Let `W_C` be the total weight magnitude from `C′`, `P_+` the total
positive `Ψ` contribution, and `b∈{0,1}` the number of tight `L₁`
vertices. Equation (2) gives

`W_C ≥ 3 + P_+ - b ≥ 2 + P_+`. (3)

Thus `C′` is nonempty. The earlier, weaker class `{a≥3,d≤5}` is not the
final residual.

## Exactly one `C′` vertex is impossible

Suppose `C′={c}`. Its weight is at most two, so (3) forces weight two,
`b=1`, and `P_+=0`. Every vertex of `L` must therefore lie in `L₁`.
Indeed, `a≤1` implies `τ≤2`, `d≤5`, and a strictly positive `Ψ` term.
When `a=2`, attaining `d=6` requires `μ=1` because `d≤2τ+1`;
the one remaining possibility with `d=7` is the tight `L₁` vertex.
The set `L₁` is independent because all its vertices meet `m`; `H` is
independent as above. The unique tight `L₁` vertex has `δ=4`, and every
other `L₁` vertex has `δ=3`. All 19 `D` edges meet `L₁`, so
`19=3|L₁|+1` and `|L₁|=6`.

An `H` vertex with `a≥4` cannot meet `L₁`, since the endpoints of a `D`
edge would then have at least `4+2>5` distinct `T` neighbors. It is
`D`-isolated. Such a vertex is either `c` or has degree six, in which case
`a=5, μ=1`; call the latter type `F`. Every remaining `H` vertex has
`a=3`; call its set `R`.

If `k=|F|` and `r=|R|`, vertex and `T`-incidence counts give
`k+r=9` and `a(c)+12+5k+3r=50`, hence `2k=11-a(c)`.
Weight two allows either `a(c)=4` or `a(c)=5`; the former gives
`2k=7`, impossible. Thus `c` has `(a,μ,δ,d)=(5,0,0,5)`,
`k=3`, `r=6`. The `m`-incidence count is `6+3+Σ_R μ=9`, so every
`R` vertex has `μ=0`.

All 19 `D` edges run from `L₁` to `R`. Each `R` vertex has `δ≤4`;
the `R` degree sum is 19, so five have `δ=3` and one has `δ=4`.
These are the only two tight vertices and they are adjacent. Along any
`L₁`-`R` edge, the endpoint `T`-neighborhoods are a pair and a triple,
disjoint in the five-element `T`; they are complementary. This pair and
triple are constant within each connected component. In a component
without the tight edge, both sides have equal size by degree-three
counting; in the component with it, both sides again have equal size by
degree-four-plus-degree-three counting. A simple component needs at least
three vertices on each side, or four on each side if it contains the
tight edge. Since each side has only six vertices in all, there is just
one component. Every `L₁` vertex therefore meets the same pair `P⊂T`,
and every `R` vertex meets its complementary triple `Q=T∖P`.

Color `P∪{m}∪R∪{c}` red and `Q∪L₁∪F` blue. Every `L₁`-`R` edge and
every edge incident to `L₁` or `R` from `S` is cut. The only
monochromatic edges are two from `c` to `P` and three from each of the
three `F` vertices to `Q`: `2+3·3=11`. This contradicts the assumed
minimum of 18.

Therefore the degree pattern can survive only if **`|C′|≥2`**, subject
to (1)–(3). This is a paper reduction, not an exclusion of the entire
78-edge case.

## Why the stronger cuts matter

The local degree and neighborhood inequalities alone permit a graph with
`|C′|=1`. For example, take `T=P⊔Q` with `|P|=2`, `|Q|=3`; one `c`
adjacent to all `T`; three `F` vertices adjacent to all of `S`; six
`L₁` vertices adjacent to `P∪{m}`; six `R` vertices adjacent to `Q`;
and a cyclic 3-regular bipartite graph between `L₁` and `R` plus one
additional edge: index each side by `i∈ℤ/6ℤ`, join `L_i` to
`R_i,R_{i+1},R_{i+2}`, then add the missing edge `L_0R_3`. It is
triangle-free with the required degree pattern and
19 `D` edges. Every degree-10 neighborhood cut leaves exactly 18 edges,
but the red-blue coloring above leaves 11. Thus those local inequalities
alone do not prove the full case; inequality (1) detects it.

The remaining `|C′|≥2` branch needs a cut or a sharper structural
classification. Neither Opus call supplied a complete exclusion.

A [later paper cut](78-edge-p5-m1-two-c-prime.md) excludes `|C′|=2`;
the current residual has `|C′|≥3`.
