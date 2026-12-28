import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.IntervalCases
/-! Intersecting rows at an edge in a regular triangle-free graph. -/
namespace ChargeFlip
open Finset SimpleGraph
open scoped Classical
variable {V : Type} [DecidableEq V]
set_option maxHeartbeats 2000000

noncomputable def dn (G : SimpleGraph V) (S : Finset V) (i : V) := (S.filter (G.Adj i)).card
lemma addDN (G : SimpleGraph V) (A B : Finset V) (dis : Disjoint A B) (i : V) :
    dn G (A ∪ B) i = dn G A i + dn G B i := by
  unfold dn
  rw [filter_union,card_union_of_disjoint (Disjoint.mono (filter_subset _ _) (filter_subset _ _) dis)]

lemma soloInd (G : SimpleGraph V) (tri : G.CliqueFree 3) (Z : Finset V) (x : V) :
    ∀ i ∈ Z.filter (G.Adj x), ∀ j ∈ Z.filter (G.Adj x), ¬ G.Adj i j :=
  fun _ hi _ hj ij => tri _ (is3Clique_triple_iff.mpr ⟨(mem_filter.mp hi).2,(mem_filter.mp hj).2,ij⟩)


theorem rowHits (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3)
    (k : ℕ) (reg : ∀ i ∈ W, dn G W i=k)
    (x y : V) (_hx : x ∈ W) (hy : y ∈ W) (xy : G.Adj x y) :
    let A := W.filter (G.Adj x)
    let B := W.filter (G.Adj y)
    let D := W \ (A ∪ B)
    ∀ p ∈ A, let J := D.filter (G.Adj p)
             (B.filter fun q => ∃ i ∈ J, G.Adj q i).card ≤ J.card := by
  intro A B D p hp J
  have aw : A ⊆ W := filter_subset _ _
  have bw : B ⊆ W := filter_subset _ _
  have ab : Disjoint A B := disjoint_left.mpr fun i ia ib =>
    tri _ (is3Clique_triple_iff.mpr ⟨xy,(mem_filter.mp ia).2,(mem_filter.mp ib).2⟩)
  have pa : dn G A p = 0 := card_eq_zero.mpr (filter_eq_empty_iff.mpr (soloInd G tri W x p hp))
  have eq := addDN G D (A ∪ B) sdiff_disjoint p
  rw [show D ∪ (A ∪ B) = W from sdiff_union_of_subset (union_subset aw bw),
    reg p (aw hp),addDN G A B ab,pa,zero_add] at eq
  have sub : (B.filter fun q => ∃ i ∈ J, G.Adj q i) ⊆ B \ B.filter (G.Adj p) := by
    intro q h
    obtain ⟨hq,i,hi,qi⟩ := mem_filter.mp h
    exact mem_sdiff.mpr ⟨hq,fun e => tri _
      (is3Clique_triple_iff.mpr ⟨(mem_filter.mp e).2,(mem_filter.mp hi).2,qi⟩)⟩
  have c := card_sdiff_add_card_eq_card (filter_subset (G.Adj p) B)
  have nb : B.card=k := reg y hy
  change k = J.card + (B.filter (G.Adj p)).card at eq
  exact (card_le_card sub).trans (by omega)
end ChargeFlip
