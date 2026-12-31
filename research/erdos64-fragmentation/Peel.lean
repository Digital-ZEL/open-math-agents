import Std
namespace Peel

-- Fixed exponent comparisons in units of 1/2000 of the degree saving.
-- P <= p^(11/10), R = P^8.  The last 1 in each sum covers n >= N/p.
def margins : Bool :=
  11*(8*170+1+3)+10 < 20000 &&
  11*(8*165+6)+10 < 20000 &&
  11*(8*150+12)+10 < 20000 &&
  8*165+6 < 8*170-1

theorem certificate :
    margins = true ∧
    (∀ n a t : Nat, 2*a ≤ n → t ≤ n →
      (t ≤ n-a ∨ (a ≤ t ∧ t-a ≤ n-a))) ∧
    (∀ V M F E : Nat, 3*V ≤ 2*M → M ≤ F+E → 3*V ≤ 2*(F+E)) ∧
    (∀ A F E V X b d : Nat, A ≤ b → F ≤ 2*d →
       E ≤ b → 3*V ≤ 2*(F+E) → X ≤ A+V → X ≤ 2*b+2*d) ∧
    (∀ w p : Nat, w ≤ 2*p → 3*w+2 ≤ 6*p+2) ∧
    (∀ a b u : Nat, 2 ≤ u → u ∣ a → u ∣ b → u ∣ a+b) := by
  refine ⟨by decide,?_,?_,?_,?_,?_⟩
  · intros; omega
  · intros; omega
  · intros; omega
  · intros; omega
  · intro a b u _ ha hb
    exact Nat.dvd_add ha hb
end Peel
