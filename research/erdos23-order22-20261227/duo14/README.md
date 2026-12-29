# Erdős #23 at order 22 · Charging selected columns against remaining degree

[Duo.capacity](Duo.lean) bounds the number of edges crossing from a visible prefix to the remaining vertices. The argument applies to any set R of visible columns.

Let t be the number of remaining vertices, d a degree cap, and v the sum of the degrees inside the visible graph. Let b be the maximum size of an eligible independent neighborhood after removing R. Each remaining vertex sends at most b edges outside R on the visible side. Each selected column j receives at most d minus its already visible degree. The total number of crossing edges is therefore at most

    u = t b + Σ(j in R) (d − seen(j)).

The full degree sum is at most v + u + td by the degree cap. It is also at most v + 2u + floor(t²/2) by Mantel's bound inside the remaining triangle-free graph. Either inequality can rule out a prefix. [Duo.exclude](Duo.lean) verifies the test with an explicit guard that R contains only visible vertices.

## Seven depth-twelve exclusions

For each of the seven order-14 masks in [DuoSeven](DuoSeven.lean), v = 24, d = 3 and t = 2. The two largest eligible neighborhoods both contain columns 9 and 10, numbered from zero. One of those columns already has degree two. Choose that column. Removing it reduces the largest neighborhood size from three to two, so u = 2 × 2 + 1 = 5. The degree sum is at most 24 + 5 + 6 = 35, below the required 36. In the last two cases selecting column 9 alone would leave the upper bound at 36.

DuoSeven.checked verifies that neither the empty selection nor Crown.reject excludes these masks. DuoSeven.exclusions verifies distinctness and impossibility in the specified band. The seven depth-eleven parents each have other children in the external inventory. The depth-eleven totals remain 4,191 exemptions at order 13 and 1,680 exclusions at order 14.

[DuoWalk.reuse](DuoWalk.lean) preserves successful Refined walks for any column selector. [Duo22.remaining](Duo22.lean) still requires both general walks. No claim is made that the external inventories equal the Lean enumerations or that these are all possible exclusions.

## Reproduction

Use Python 3.10 or later with assertions enabled. The helper evaluates one supplied prefix. It does not establish membership in the search tree.

    sha256sum --quiet -c sources.sha256
    python3 -B verify.py
    python3 -B test_erdos23_budget.py
    python3 -B audit.py
    python3 -B erdos23_budget.py 14 12 9223940486522341515 9
    python3 -B erdos23_budget.py 14 12 9223940486522341515 10

The last two commands return upper bounds 35 and 36 respectively. The independent audit scans all 4,096 subsets per mask. To check parent membership too, append the sorted Yew residual inventory and the depth-twelve kept12-14.actual file as arguments to audit.py.

For full replay use Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Build [Yew](../yew14/) and its dependencies and include their compiled modules on LEAN_PATH. Run bash replay.sh with GNU coreutils. The Math Harness reviews cover the named declarations relative to those imports. The separate arithmetic receipt covers only the identities in goal.json.

To reproduce the targeted search, place the earlier yew14 package alongside this one. Run python3 -B discover.py PRIOR CHILDREN with the same two inventory paths. It tests pairs of possible neighborhoods for prefixes where the initial independent-set bound has slack, then looks for a single column yielding a rejection. The selection heuristic is separate from the Lean proofs.
