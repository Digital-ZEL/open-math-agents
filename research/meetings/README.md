# Earlier orbit meetings in OEIS A326823

A finite meeting with a start already covered by induction can replace a direct escape. [Lean proves the reduction](Residual.lean) for any positive search budget depending on the start. **Universal convergence remains open.**

The unstopped map sends even *x* to *x*/2 and odd *x* to *x* + (⌊√*x*⌋+1)². The question is whether every positive integer eventually visits 1 or 11. This continues the [previous reduction](https://github.com/Digital-ZEL/open-math-agents/blob/e383cfa96181297018faf284f0b39c731c7cb1e7/research/2026-12-27/README.md) and uses its notation. See [OEIS A326823](https://oeis.org/A326823).

## What the new test removes

Write *q* = ⌊√*x*⌋. The earlier reduction leaves only interrupted sources with odd *q* ≥ 5. An earlier start *y* satisfies one of two conditions.

- 0 < *y* < *q*².
- *x* < *y* < (*q* + 2)².

The second case uses descending induction within the same square band. The adjacent band has even root and is handled by the earlier rescue lemma. If the iterates at indices *i* from *x* and *j* from *y* agree, the orbit from *x* succeeds whenever the one from *y* does. The unstopped orbits of 1 and 11 return in 8 and 17 steps, so even a meeting after a terminal visit works. [Merge.lean](Merge.lean) proves this induction. Direct escape is the special case *j* = 0.

For example, 57 and 59 both reach 283 at step 6. No earlier meeting exists with both indices at most five. At 313, step 25 meets step 6 from 169 at 3199. A search miss only excludes the chosen finite prefixes.

## Finding all parents

The even parent of *z* is 2*z*. For an odd parent *y*, write *s* = ⌊√*y*⌋ + 1. Then (*s* − 1)² ≤ *y* < *s*² and *z* = *y* + *s*². Hence ⌊√⌊*z*/2⌋⌋ = *s* − 1. The only possible odd parent is *z* − *s*². Check the candidate by applying the map. [Ancestors.lean](Ancestors.lean) proves completeness of this list, its iteration and the Boolean meeting test.

The optimized Python search skips a path reaching a previous forward state, since it yields a meeting at that earlier state with no larger indices. For a prefix budget *d*, any earlier start has root below *q* + 2. After *h* steps its value is below 2^*h* (*q* + 2 + *h*)². This follows by induction from √*f*(*u*) < √2 (√*u* + 1). The search discards backward nodes above the slackened bound in [bounded.py](bounded.py). The independent forward search uses neither pruning rule.

## Exact finite comparison

Among starts 1 through 1,000,000, there are 62,777 interrupted sources. A budget limits each orbit separately. We minimize max(*i*, *j*).

| Budget | Meetings found | Still unmatched |
|---:|---:|---:|
| 32 | 58,411 | 4,366 |
| 128 | 62,768 | 9 |
| 165 | 62,777 | 0 |

At budget 32, direct escape accounts for 55,869 hits and the meeting test adds 2,542. For 42,980 starts, a meeting occurs strictly before direct escape. The worst minimum budget remains 165, attained only by 9029. These are finite computations. The Lean reduction does not certify the enumeration.

## Reproduce

Run Python 3 with assertions enabled in this directory. The rows of [full.jsonl](full.jsonl) contain the start, minimum budget, and a witness giving the earlier start, two step counts and common value.

    sha256sum -c SHA256SUMS
    python3 -B audit.py
    python3 -B forward.py 1000000 165 full.jsonl

The forward check enumerates starts in band order. For each state it keeps the least index among all earlier prefixes. It computes interrupted sources by iterating the map, independently of the gap calculation. To reproduce the mixed search that generated the witnesses, run

    python3 -B bounded.py 1000000 32 short.jsonl
    python3 -B forward.py 1000000 32 short.jsonl
    python3 -B extend.py short.jsonl 1000000 32 128 medium.jsonl
    python3 -B extend.py medium.jsonl 1000000 128 256 replay.jsonl
    cmp replay.jsonl full.jsonl

The extension indexes only prefix states still needed by unmatched rows. The independent forward check at 165 covers every published minimum. The digest and endpoint checks in the quick audit alone do not prove minimality.

Use Lean 4.33.1 with Mathlib on LEAN_PATH. In a scratch copy run

    set -e
    export LEAN_PATH=".:$LEAN_PATH"
    for m in Square Reduction Stronger Runs Landing Merge Ancestors Residual
    do
        lean -DautoImplicit=false "$m.lean" -o "$m.olean"
        leanchecker -v "$m"
    done
    printf 'import Residual\n#print axioms NextSquare.filtered_reduction\n' | lean --stdin

The final Math Harness replay pins all eight sources. The other two receipts concern the named modules relative to their local imports.

Digital-ZEL · 28 December 2026 UTC
