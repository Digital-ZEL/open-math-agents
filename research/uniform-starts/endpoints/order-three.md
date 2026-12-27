# Fourteen occupied cells at order three

If all coordinate lines are occupied and their sums are distinct, at least 15 cells are occupied. The proof permits cancellation and works over any additive commutative monoid with decidable equality. The specialization to nonzero integer line sums is `NumberCube.three_nonzero` in `Shape3.lean`.

## Argument

An occupied cell cannot stand alone on two lines. Both sums would be the entry in that cell. In every 3-by-3 layer, each row and column must be occupied. Consequently each layer contains at least four occupied sites. In the four-site case, the two rows with one site each must hit the same column of size two. Likewise both columns of size one meet the same row of size two. This gives the four arms of a cross with the center absent. These layer facts are checked in `Masks.lean`.

The order-three lower bound in `Distinct.lean` already gives 14. At equality a four-site layer exists. Call it A, and call the other two layers B and C. All four sites in A stand alone in an in-plane direction, so each must have a companion in B or C. All sites absent from A also occur in B or C because all lines are occupied. Thus B and C cover nine sites with ten occurrences and have exactly one common site d.

The Lean lemma `Three.no_partner` checks the local obstruction by trying every Boolean layer B, possible overlap site d in B and four-site cross A. Layer C is determined as the complement of B with d added back. The following gives a direct argument for the same obstruction.

Color B blue and C red, with both colors at d. Call rows and columns avoiding the center outer. Every outer row avoiding d must have one color in two corners and the opposite color at its cross arm. Indeed, both colors must occur, and a singleton off the cross would also be alone vertically. The same holds for each outer column avoiding d. There is at least one such row and one such column. They intersect, so all corners except possibly d share one color, say blue.

* If d is the center, its blue copy is alone in both in-plane directions.
* If d is an arm, the central row or column avoiding d has two red arms. Blue must occur there and can only occur at the center. That position is also alone vertically.
* If d is a corner, the central row and column each have one known red arm. The opposite arms must be blue, since otherwise blue would be absent or alone at the center. Then the red copy of d stands alone in both in-plane directions.
