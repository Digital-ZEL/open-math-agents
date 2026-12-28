import Eligible
import OpenSplit
/-! Restricted growth for the final two rows. A certified terminal
can be accepted before testing whether its labeling is maximal. -/
namespace Paired64
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut Finset

def mid (s : Adaptive.Hints 13) (P : Edges 13) :=
  (Eligible.nextRows 0 8 11 P).filter fun E => OpenSetBound.screen 0 36 54 8 s 12 E

def check (s : Adaptive.Hints 13) (ok : Edges 13 → Bool) (P : Edges 13) :=
  every (mid s P) fun E =>
    every (Eligible.nextRows 0 8 12 E) fun F =>
      ok F || !(OpenSetBound.screen 0 36 54 8 s 13 F)

theorem follow {H : Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    (s : Adaptive.Hints 13) (ok : Edges 13 → Bool)
    (pass : check s ok (PrefixTree.slice H 11) = true) :
    ok (PrefixTree.slice H 13) = true := by
  have safe (k : ℕ) : OpenSetBound.screen 0 36 54 8 s k (PrefixTree.slice H k) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe peak 0 rfl s k,Trim.safe peak k⟩,TailBound.safe peak k⟩,
        Strong.safe peak 0 rfl k⟩,Fork.safe peak 0 rfl k⟩,OpenSetBound.safe peak 0 rfl k⟩
  have mem : PrefixTree.slice H 12 ∈ mid s (PrefixTree.slice H 11) :=
    mem_filter.mpr ⟨Eligible.extend peak 0 rfl 11 (by decide),safe 12⟩
  unfold check at pass
  have h := (every_iff _ _).mp ((every_iff _ _).mp pass _ mem) _ (Eligible.extend peak 0 rfl 12 (by decide))
  exact (Bool.or_eq_true_iff.mp h).resolve_right (by rw [safe 13]; decide)

theorem reach {D : Matrix 13 → Prop} (s : Adaptive.Hints 13)
    (alt : Graph 13 → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (small : ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
      ∃ u : Edges 13 → Proposal 13, check s (fun E => accept alt 8 E (u E)) P = true)
    (H : Matrix 13) (h : RangeTree.Band H 8 36 54) :
    ∃ p, D (act H p) ∨ Weights (act H p) 8 := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  have valid (k : ℕ) (_ : k ≤ 13) :
      OpenSetBound.screen 0 36 54 8 s k (PrefixTree.slice (act H p) k) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp 0 rfl s k,Trim.safe hp k⟩,TailBound.safe hp k⟩,
        Strong.safe hp 0 rfl k⟩,Fork.safe hp 0 rfl k⟩,OpenSetBound.safe hp 0 rfl k⟩
  obtain ⟨u,pass⟩ := small _ (RangeTree.path hp.1 _ valid 11 (by decide))
  have hit := follow hp s _ pass
  let E := PrefixTree.slice (act H p) 13
  let q := (u E).perm
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) 8
  have eq : adj E = act H p := RangeTree.full hp.1
  rw [← eq,← decode]
  rcases Bool.or_eq_true_iff.mp hit with row|cert
  · exact Or.inl (sound _ row)
  · exact Or.inr ((exactTest _ _).mp ⟨_,_,cert⟩)
end Paired64
