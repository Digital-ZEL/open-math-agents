import Std
namespace Tight

theorem certificate :
    (∀ p g m : Nat, p ≤ 125 → 500*(g-1) ≤ 191*p → 3*m ≤ g →
      g ≤ 48 ∧ (m ≥ 16 → m = 16 ∧ g = 48)) ∧
    (∀ p l : Nat, p ≤ 125 → 48 ≤ l → ¬500*l ≤ 191*p) ∧
    (∀ a b w : Nat, 22 ≤ a → 22 ≤ b → 3 ≤ w →
       a+b+(w-1) ≤ 47 → w ≤ 4 ∧ (a = 22 ∨ b = 22)) ∧
    (∀ j i : Nat, 1 ≤ i → i ≤ 2 →
      (2*(j+i))%6=2 ∨ (2*(j+i))%6=4 ∨
      (2*(j+(3-i)))%6=2 ∨ (2*(j+(3-i)))%6=4) := by
  refine ⟨?_,?_,?_,?_⟩ <;> intros <;> omega

end Tight
