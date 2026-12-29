import SixteenRoots
import GraphLift13
namespace SixteenCut
open Core13 Finset
theorem bound {V α : Type} [LinearOrder V] (G : SimpleGraph V) (T : Finset V)
    (N : Finset α) (A : α → Finset V) (n : N.card = 8)
    (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (e : I ≃ ↥(T : Set V)) (H : BaseCut.Matrix 13)
    (eq : ∀ x y, G.Adj (e x).val (e y).val ↔ H x y)
    (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ SixteenRoots.roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 17 := by
  obtain ⟨r,ok,key⟩ := SixteenRoots.sound H peak v h he
  apply Core13.Universal.fromRow G T N A n fr r ok e
  exact fun x y => (eq x y).trans (key x y)
end SixteenCut
