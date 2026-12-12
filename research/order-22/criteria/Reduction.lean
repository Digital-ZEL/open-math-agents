import Verify
import Profile
namespace Rings22
open Bridge PivotCover SparseHalf
open scoped Classical

def RefinedRemaining : Prop :=
  ∀ (G : Graph) (W : Bag), W.card = 22 → G.CliqueFree 3 → Supported G W →
    Saturated G W → ∀ v ∈ W, (∀ i ∈ W, deg G W i ≤ deg G W v) →
    6 ≤ deg G W v → deg G W v ≤ 8 →
    (deg G W v ≤ 7 → ∀ i ∈ W, 4 ≤ deg G W i) →
    (∀ A ⊆ W, A.card = 9 → 2 ≤ (G.induce (A : Set V)).edgeFinset.card) →
    Profile G W → Half G W

theorem refinedReduction (pending : RefinedRemaining) {G : Graph} {W : Bag}
    (size : W.card = 22) (tri : G.CliqueFree 3) (supp : Supported G W) : Half G W := by
  apply reduceHalf _ size tri supp
  intro K S n t s sat v hv mx lo hi minD nine
  by_contra bad
  exact bad (pending K S n t s sat v hv mx lo hi minD nine (necessary n t bad))
end Rings22
