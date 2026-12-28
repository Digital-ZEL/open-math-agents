import Bare87
import GraphLift13
/-! An independent family on a listed base admits total cost at most seventeen. -/
namespace Core13.Universal.Bare
open Finset
theorem cut {V α : Type} [LinearOrder V] (G : SimpleGraph V) (T : Finset V)
    (N : Finset α) (A : α → Finset V) (n : N.card = 8)
    (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (listed : ∃ r ∈ Core13.Raw.bare87, ∃ e : I ≃ ↥(T : Set V),
      ∀ x y, G.Adj (e x).val (e y).val ↔ edge r.g x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 17 := by
  obtain ⟨r,hr,e,h⟩ := listed
  exact fromRow G T N A n fr r (List.all_eq_true.mp Core13.Raw.bare87_ok r hr) e h
end Core13.Universal.Bare
