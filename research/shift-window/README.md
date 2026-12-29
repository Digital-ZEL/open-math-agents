# A bounded search for distinct integer shifts

Take k distinct original integers at least a. Apply m prescribed nonzero signed shifts, each to a different original. All k+m labels, including the shifted ones, must be distinct. Minimize the sum of the k originals. An optional upper endpoint b applies to every label.

**For any feasible instance with m ≥ 1, some optimum uses at most 8m−7 candidate starts per shift.** The number of starts is independent of k, the interval width and the sizes of the shifts. This gives a finite algorithm even on a half-line. On a half-line there is a further reduction to at most 5m−4 originals and shifts of size O(m²), with an explicit change in the objective.

For example let k be 10¹⁰⁰ and a = −1. Take shifts 1, −2 and the 1,000 successive integers starting at 10¹³⁰. The minimum is **k(k−3)/2 + 3**. The reduced problem has six originals, lower bound zero, shifts 1 and 2, and minimum 16. The code reconstructs all 1,002 signed pairs and stores the other originals as intervals.

The matching problem arose from [hidden weights in integer cubes](https://github.com/Digital-ZEL/open-math-agents/pull/47). A matching is a necessary condition in that application. It only describes neighbors shifted once and does not check all cube lines.

## Orient the pairs

Write each pair as (u,u+d) with d positive. Count only u for now. Restoring the original signs adds the constant C equal to the sum of the magnitudes of the negative shifts. Put

    Pₐ(k) = k(2a+k−1)/2,    h = k−m,    t = a+h,    R = 4(m−1).

The h unpaired originals will be called singles. For a length d put B = b−d, or take B unbounded on the half-line.

**Window theorem.** In one optimal matching every low endpoint u lies in

    max(a, min(t,B)−R) ≤ u ≤ min(t+R,B).

For an unbounded B the interval is simply [max(a,t−R), t+R]. Each interval has at most 2R+1 = 8m−7 choices. Enumerate disjoint pairs from these windows and complete each selection with the h cheapest unused integers. A feasible matching exists exactly when this search finds one, assuming k ≥ m and at least k+m available labels.

### Proof

Choose an optimum that maximizes the sum of the low endpoints among ties. Such an optimum exists on the half-line too. The objective is an integer bounded below, and for a fixed objective all originals are bounded above since the others are at least a. Each mate is then determined by its shift.

Fix one pair (u,u+d), with the remaining 2m−2 endpoints in F and singles in S. At most R starts conflict with F because each endpoint forbids two starts. Write v = u+d.

**Too far left.** If u < min(t,B)−R, choose a start x between u+1 and min(t,B) avoiding these conflicts. Write y = x+d. Recycle old endpoints as follows.

| New endpoints already in S | Change to S | Change in the objective including the pair |
|---|---|---|
| Both | Replace x,y by u,v | u−x |
| Only x | Replace x by u | 0 |
| Only y | Replace y by u | −d |
| Neither | Replace some z ≥ x by u | x−z |

In the last row such a z exists. Otherwise S together with u would give h+1 distinct labels in [a,x), which has at most h members. The changes respect all disjointness requirements, including when x = v. They improve the cost or increase the sum of low endpoints at equal cost, a contradiction.

**Too far right.** If u > t+R, among the h+R+1 starts from a to t+R choose x avoiding both conflicts with F and membership in S. If x+d is a single, replace that single by u, lowering the cost by d. Otherwise keep S and lower the cost by u−x. This half of the argument applies to every optimum, without the tie rule.

The Lean theorem `ShiftWindow.locality` proves this exchange with a general finite F and radius 2|F|. Its b denotes the upper bound on the low endpoint, called B here. On a half-line substitute any finite B ≥ max(u,t). The choice of a global optimum and the reductions below are written deductions.

## A smaller problem on a half-line

### Remove an initial interval

For m ≥ 1 the oriented minimum minus Pₐ(k) is constant once k ≥ 5m−4. Indeed, if k > 5m−4 the lower window bound exceeds a. The label a must be a single, since otherwise an existing single could be lowered to a. Delete it and translate all remaining labels down by one. Conversely translate any solution of size k−1 up by one and append a as a single. Both operations preserve the excess over Pₐ. Repeat as needed.

### Remove a separated tail of shifts

Sort the lengths as d₁ ≤ ⋯ ≤ dₘ. If d₁ ≥ m, use the first k labels as originals and assign the lengths in increasing order to the largest m of them. The mates strictly increase and start at or above a+k. The oriented minimum is Pₐ(k).

Otherwise, for 1 ≤ q < m, one may discard all lengths after q whenever

    d_(q+1) − d_q ≥ m + 3q − 3.

Keep the same k. Forgetting pairs while keeping their low endpoints as singles gives one direction. To reverse this, solve for just the first q lengths. Every low endpoint is at most a+k+3q−4 by the upper window bound. Thus every mate is at most a+k+3q−4+d_q. The singles are the cheapest k−q unused labels, so each is at most a+k+q−1, also within that last bound for q ≥ 1 and d_q ≥ 1.

Assign the remaining lengths in increasing order to the largest m−q singles. The least of these singles is at least a+k−m, so its new mate is at least a+k+3q−3+d_q. All new mates are strictly increasing and beyond the entire previous assignment. The original sum has not changed.

Repeat the deletion until no rule applies. If s lengths remain, then either s = 0 or s ≥ 2. In the latter case d₁ ≤ s−1 and every successive gap is at most s+3q−4. Summing gives

    d_s ≤ (s−1)(5s−6)/2.

Use k′ = min(k,5s−4) when s > 0 and k′ = 0 otherwise. Normalize the lower endpoint to zero. The original minimum is the reduced minimum plus

    Pₐ(k) − P₀(k′) + C.

The witness lifts by prepending the deleted singles, translating the other labels, undoing the tail deletions in reverse order, then restoring signs and input order. An upper endpoint can block the new mates, so these two reductions are specific to the half-line.

## Using the solver

Run with Python 3.10 or later. No third-party Python packages are needed.

```python
from distinct_shifts import distinct_shifts, shift_kernel, check_assignment

r = distinct_shifts(6, 0, [1, 2, 21], upper=21)
assert r["minimum"] == 16
assert distinct_shifts(6, 0, [20, 20, 21], upper=21)["status"] == "infeasible"

k = 10**100
ds = [1, -2] + [10**130+i for i in range(1000)]
r = shift_kernel(k, -1, ds)
assert r["model"] == {"count":6, "lower":0, "shifts":[1, 2]}
assert r["minimum"] == check_assignment(k, -1, ds, r["witness"]) == k*(k-3)//2+3
```

The earlier [residue and near-equality methods](https://github.com/Digital-ZEL/open-math-agents/blob/9a79fd5acf377bec7b6c301422ef10550bdd9a85/research/hidden-spectrum/METHOD.md) run first. The new fallback searches at most 12 pairs, with a separate limit of 60,000 visited nodes. Use `window_states=None` to remove this node limit for up to 12 pairs, or zero to disable the fallback. Exhaustive search can be exponential. For more than 12 pairs the formulas and earlier bounds remain available. On the half-line use `shift_kernel` to reduce the instance before solving. Set `solve=False` to inspect just the reduced input and offset.

The output distinguishes an exact minimum, a proof of infeasibility and unresolved bounds. An interrupted search retains only checked witnesses and earlier proven lower bounds. In `distinct_shifts` the independent budget answer `within_limit` can be null. A missing minimum alone does not imply impossibility.

### Why the search can skip branches

Order equivalent copies of each length by increasing cost and then decreasing start. This visits every unordered selection only once. Relax all unplaced pairs to singles and fill the cheapest remaining labels for a partial lower bound. A second bound uses the cut c = a+k−½. Above the initial k labels each selected low u costs u−c. Each missing label v below the cut costs c−v. There are equally many additions and holes, so these charges sum to the excess. A chosen pair contributes at least

    max(0,u−c) + max(0,c−u−d).

Its mate below c is a guaranteed hole. These contributions are disjoint. All remaining copies of the same length cost at least the current charge in the chosen order. The code doubles the charges for integer arithmetic.

## Verification

```bash
sha256sum -c SHA256SUMS
python3 -B check_receipt.py
python3 -B -m unittest discover -s .
python3 -B bench_shifts.py
python3 -B audit_window.py
python3 -B audit_kernel.py
```

The window audit forces the new algorithm even for instances settled by older formulas. It compares 9,890 exhaustive small inputs, 900 wider bounded inputs and 357 half-line inputs with direct enumeration. The half-line oracle gets a finite cap from a feasible sum and the least sum of the other k−1 originals. Separately, of 2,240 inputs on four fixed grids, the earlier methods settled 1,241. The additional search gives 968 further exact minima and 31 further exclusions. These counts refer to inputs to one optimization problem.

The reduction audit compares 9,095 structured and 250 additional signed cases against the unreduced window search. The prior regression suite also checks 10,405 bounded inputs and 12,288 equal-length formulas.

For a fresh replay, use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and dependencies on LEAN_PATH.

```bash
export LEAN_PATH="$PWD:$LEAN_PATH"
lean -DautoImplicit=false -o ShiftWindow.olean ShiftWindow.lean
leanchecker -v ShiftWindow
printf 'import ShiftWindow\n#check ShiftWindow.locality\n#print axioms ShiftWindow.locality\n' | lean --stdin
```

The reviewed receipt records the exact statement and source digest. The independent replay matched the compiled object and reported only propext, Classical.choice and Quot.sound. The Python optimizer and the global deductions have separate evidence as described above.
