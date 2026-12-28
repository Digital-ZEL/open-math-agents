import Mass64
import GraphLift13
/-! A joint cut bound for each of the checked graphs, under arbitrary
relabeling. The eight independent subsets need not be distinct. -/
namespace Cut64
open Core13 Finset
def masks := Mass64.rows.map Prod.fst

theorem bound {V α : Type} [LinearOrder V] (G : SimpleGraph V) (T : Finset V)
    (N : Finset α) (A : α → Finset V) (n : N.card = 8)
    (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (m : Nat) (listed : m ∈ masks) (e : I ≃ ↥(T : Set V))
    (eq : ∀ x y, G.Adj (e x).val (e y).val ↔ Aligned.graph m x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 17 := by
  obtain ⟨t,ht,rfl⟩ := List.mem_map.mp listed
  obtain ⟨good,key⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp Mass64.verified.2.2 t ht)
  apply Core13.Universal.fromRow G T N A n fr t.2 good e
  intro x y
  rw [← of_decide_eq_true key x y]
  exact eq x y
end Cut64
