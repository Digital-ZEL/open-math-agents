# Unequal weights for 51 more order-13 prefixes

Tilt.verified checks 51 distinct prefix edge sets. Every graph in the stated band that contains one of them satisfies BaseCut.Weights. TiltReduction.checked inserts them into the order-22 reduction through TiltSkip.small. It retains SweepSkip.large and both global certificate hypotheses. The problem remains open.

## Why unequal weights help

For two complementary sides on the first eleven vertices, let c count prefix edges crossing the partition. Each side costs at most 27 − c single edges at order 13. For any independent prefix subset with i and j vertices on the two sides, the two later vertices give price bounds min(i, j + 3) and min(j, i + 3). Give the sides positive integer weights p and q. If v bounds their weighted price sum for every such subset, it suffices that

    (p + q)(27 − c) + 8v < 18(p + q).

For mask 219798973744203 the sides are 126 and 1921. With c = 26, weights 1 and 2 and v = 6, the comparison is 51 < 54. Equal weights fail the same sufficient test. Each Lean tree covers independent sets by omitting the chosen vertex or excluding its neighbors. The proof converts the bound to the original symmetric matrix convention.

## Scope and reproduction

On the supplied inventories from [the previous sweep](../sweep185/), exact rational interval intersection finds 51 new order-13 and zero new order-14 masks for this particular complementary-cut bound. For each independent subset, the worst price occurs with all later vertices included under the prefix-only constraints. Intersect the strict linear inequalities for the first weight as a fraction of total weight. Exchanging sides permits fixing vertex 10 on the second side. For a nonempty partition each side has a singleton, so the worst normalized fee is at least one half. An empty side crosses no edges. These observations justify the preliminary cutoffs. The search result and inventory completeness are outside the Lean theorem.

Use Lean 4.33.1 and the compiled SweepReduction imports of commit e265d774a86b15d070f1da9c28a9dac2b6f391e6 on LEAN_PATH. From tilt51 in the companion archive run

    sha256sum --quiet -c sources.sha256
    python3 audit.py ../inventory/remaining13.txt
    python3 search.py ../inventory
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Tilt.olean Tilt.lean
    leanchecker -v Tilt

The audit checks literal edges and cut data, tests all 13-vertex subsets against prefix independence and rejects a reversed edge and a changed weight. Remove the second field of each rows.json entry from inventory/remaining13.txt to obtain the 82,200 remaining masks. The order-14 inventory stays at 92,708.
