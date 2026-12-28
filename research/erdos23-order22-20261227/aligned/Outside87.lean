import Aligned
import OpenEnd
/-! The order-13 proposer is only required outside the 87 checked matrices. -/
namespace Outside87
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000
open PrefixTree ProofLeaves BranchCut WalkLeaves TwoBooleans TwoTrees
def listed (E : Edges 13) : Bool :=
  Aligned.rows.any fun t => decide (∀ x y,
    permGraph E (Equiv.refl _) x y = Aligned.graph t.1 x y)

theorem row (E : Edges 13) (h : listed E = true) :
    Row13 (adj E) := by
  obtain ⟨t,ht,eq⟩ := List.any_eq_true.mp h
  obtain ⟨good,key⟩ := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp Aligned.verified.2.2 t ht)
  refine ⟨t.2,good,fun x y => ?_⟩
  rw [← of_decide_eq_true key x y, ← of_decide_eq_true eq x y]
  unfold adj
  exact (decide_eq_true_iff).symm

def terminal (E : Edges 13) (u : Proposal 13) :=
  listed E || test (permGraph E u.perm) 8 u.cuts u.weight

theorem convertWalk (screen : ℕ → Edges 13 → Bool) (r k : ℕ) (size : k+r = 13)
    (small : ∀ P ∈ enumerate 8 screen k, ∃ u : Edges 13 → Proposal 13,
      walk 8 screen (fun E => terminal E (u E)) r k P = true) :
    ∀ E ∈ enumerate 8 screen 13, ∃ p, Row13 (Orderly.act (adj E) p) ∨
      ∃ C w, test (permGraph E p) 8 C w = true := by
  classical
  let ok (E : Edges 13) := decide (∃ u, terminal E u = true)
  have lift (r k : ℕ) (P : Edges 13) (u : Edges 13 → Proposal 13)
      (h : walk 8 screen (fun E => terminal E (u E)) r k P = true) :
      walk 8 screen ok r k P = true := by
    induction r generalizing k P with
    | zero => exact decide_eq_true ⟨u P, by simpa [walk] using h⟩
    | succ r ih =>
      rw [walk,every_iff] at h ⊢
      exact fun E he => ih _ _ (h E he)
  have cover : every (enumerate 8 screen k) (walk 8 screen ok r k) = true := by
    rw [every_iff]
    intro P hp
    obtain ⟨u,h⟩ := small P hp
    exact lift r k P u h
  have all : ∀ F ∈ enumerate 8 screen (k+r), ok F = true := (split_at 8 screen ok r k).mp cover
  rw [size] at all
  intro E he
  have passE : ok E = true := all E he
  unfold ok at passE
  obtain ⟨u,h⟩ := of_decide_eq_true passE
  unfold terminal at h
  rcases Bool.or_eq_true_iff.mp h with hit|pass
  · exact ⟨Equiv.refl _, Or.inl (row E hit)⟩
  exact ⟨u.perm, Or.inr ⟨_,_,pass⟩⟩

theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (right : Graph 14 → Option Core14.Row)
    (small : ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
      ∃ u : Edges 13 → Proposal 13,
        walk 8 (OpenSetBound.screen 0 36 54 8 s) (fun E => terminal E (u E)) 2 11 P = true)
    (large : ∀ P ∈ enumerate 7 (OpenSetBound.screen 0 36 56 7 t) 11,
      ∃ v : Edges 14 → Proposal 14,
        walk 7 (OpenSetBound.screen 0 36 56 7 t) (fun E => accept (packed14 right) 7 E (v E)) 3 11 P = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply OpenEnd.reduce (s := s) (t := t) _
    (OpenSetBound.split 0 11 (by decide) 7 56 t _ (sound14 right) large)
  exact convertWalk (OpenSetBound.screen 0 36 54 8 s) 2 11 rfl small
end Outside87
