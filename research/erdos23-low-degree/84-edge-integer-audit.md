# Erdős 23, 84 edges: correction to an integer-case count

Paper arithmetic audit, 2026-12-04 UTC. This note corrects the raw
`e84-scheduled` Opus 5.5 response. It proves no graph exclusion. No Lean or
hosted checker verdict is claimed.

Assume a triangle-free graph on 22 vertices with 84 edges, maximum degree at
most 10, and at least 18 monochromatic edges in every two-coloring. Let `T`
and `M` be the degree-10 and degree-9 vertices, respectively, `p=|T|`,
`D=V\(T∪M)`, `j(v)=9-d(v)` for `v∈D`, and
`s=Σ_{v∈D}(j(v)-1)`. Degree counting gives

`|M|=s-8-2p`, `|D|=30+p-s`, and `Σ_D j=30+p`.

If `M` is independent, then `T∪M` is independent. Coloring it alone gives
`10p+9|M|≤66`, and counting its crossing edges gives
`e(D)=156+8p-9s≥18`. If `p>0`, the neighborhood cut at a degree-10 vertex
also gives `s≥14`. These are necessary conditions only.

Enumerating nonnegative integer `p,s,|M|,|D|` under **exactly these
conditions** leaves 26 rows:

| `p` | admissible `s` | rows |
|---:|:---|---:|
| 0 | 8–15 | 8 |
| 1 | 14–16 | 3 |
| 2 | 14–17 | 4 |
| 3 | 14–18 | 5 |
| 4 | 16–18 | 3 |
| 5 | 18–19 | 2 |
| 6 | 20 | 1 |

The enumeration can be reproduced with:

```python
rows = {}
for p in range(23):
    for s in range(31):
        m, d = s - 8 - 2*p, 30 + p - s
        if (m >= 0 and d >= 0 and s >= (14 if p else 0)
                and 156 + 8*p - 9*s >= 18 and 10*p + 9*m <= 66):
            rows.setdefault(p, []).append(s)
assert rows == {0: list(range(8, 16)), 1: list(range(14, 17)),
                2: list(range(14, 18)), 3: list(range(14, 19)),
                4: list(range(16, 19)), 5: [18, 19], 6: [20]}
```

The raw response calls its table “43 surviving cases.” That table does not
apply its own `s≥14` and independent-set cut consistently. More critically,
independence of `M` has only been established from the 9–9 edge lemma when
`p≤1` or `p≥5`. For `2≤p≤4`, the displayed 26-row enumeration is
**conditional** on `M` being independent and cannot be used as an exhaustive
list of graph cases. When `M` has edges, the correct identity is
`e(D)=156+8p-9s+e(M)`, and `10p+9|M|≤66` is not justified by coloring
`T∪M`. Neither the raw 43-row table nor this conditional 26-row table closes
the 84-edge case.
