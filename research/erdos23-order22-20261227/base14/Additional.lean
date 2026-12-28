import ExtraTable
import GraphLift14
/-! An independent family on a listed base admits total cost at most seventeen. -/
namespace Core14.Universal.Additional
open Finset
theorem cut {V α : Type} [LinearOrder V] (G : SimpleGraph V) (T : Finset V)
    (N : Finset α) (A : α → Finset V) (n : N.card = 7)
    (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (listed : ∃ r ∈ Core14.Extra.table, ∃ e : I ≃ ↥(T : Set V),
      ∀ x y, G.Adj (e x).val (e y).val ↔ edge r.g x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 17 := by
  obtain ⟨r,hr,e,h⟩ := listed
  exact fromRow G T N A n fr r (List.all_eq_true.mp Core14.Extra.table_ok r hr) e h
end Core14.Universal.Additional
