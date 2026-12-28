import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
/-! A common budget for all selected rows, including repeated labels. -/
namespace Remainder
open Finset
open scoped Classical
variable {V I : Type} [DecidableEq V] [DecidableEq I]
def fee (J U : Finset V) : ℕ := min (J ∩ U).card (1+(J \ U).card)
def hits (L : Finset I) (A : I → Finset V) (x : V) := (L.filter fun i => x ∈ A i).card

theorem joint (L : Finset I) (A : I → Finset V) (U : Finset V)
    (a m : ℕ) (d : V → ℕ)
    (cap : ∀ x ∈ U, d x + hits L A x ≤ a)
    (hard : 18 + (∑ x ∈ U, d x) ≤ m + ∑ i ∈ L, fee (A i) U) :
    ∀ P ⊆ L,
    18 + 2*(∑ x ∈ U, d x) +
      (∑ x ∈ U, (a - (d x + hits L A x))) +
      (∑ i ∈ P, ((A i ∩ U).card - fee (A i) U)) ≤ m + U.card*a := by
  intro P sub
  have eq : (∑ x ∈ U, hits L A x) = ∑ i ∈ L, (A i ∩ U).card := by
    unfold hits
    simp only [card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => ?_
    have z : A i ∩ U = U.filter fun x => x ∈ A i := by ext; simp [and_comm]
    rw [z,card_filter]
  have b := sum_congr (show U=U from rfl) fun x hx => Nat.sub_add_cancel (cap x hx)
  rw [sum_add_distrib,sum_add_distrib,eq,sum_const,smul_eq_mul] at b
  have c := sum_congr (show L=L from rfl) fun i _ =>
    Nat.sub_add_cancel (show fee (A i) U ≤ (A i ∩ U).card from min_le_left _ _)
  rw [sum_add_distrib] at c
  have h := sum_le_sum_of_subset_of_nonneg (f:=fun i => (A i ∩ U).card - fee (A i) U)
    sub (fun _ _ _ => Nat.zero_le _)
  omega
end Remainder
