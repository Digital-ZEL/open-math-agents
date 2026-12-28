import ScanLeaves
/-! Check a tree recursively without building the union of all leaves.
The split theorem also permits independent verification after any prefix. -/
namespace WalkLeaves
open PrefixTree Finset
variable {n : ℕ}
def every (L : Finset (Edges n)) (ok : Edges n → Bool) : Bool :=
  (L.filter fun E => ok E = false).card == 0

theorem every_iff (L : Finset (Edges n)) (ok : Edges n → Bool) :
    every L ok = true ↔ ∀ E ∈ L, ok E = true := by
  simp [every,filter_eq_empty_iff]

def walk (a : ℕ) (screen : ℕ → Edges n → Bool) (ok : Edges n → Bool) :
    ℕ → ℕ → Edges n → Bool
  | 0, _, E => ok E
  | r+1, k, E =>
    every ((grow E k a).filter fun F => screen (k+1) F)
      (walk a screen ok r (k+1))

theorem split_at (a : ℕ) (screen : ℕ → Edges n → Bool) (ok : Edges n → Bool)
    (r k : ℕ) :
    every (enumerate a screen k) (walk a screen ok r k) = true ↔
      ∀ F ∈ enumerate a screen (k+r), ok F = true := by
  induction r generalizing k with
  | zero => simp [every_iff,walk]
  | succ r ih =>
    rw [show k+(r+1) = k+1+r by omega,← ih (k+1),every_iff,every_iff]
    constructor
    · intro good F hf
      rw [enumerate] at hf
      obtain ⟨mem,sc⟩ := mem_filter.mp hf
      obtain ⟨E,he,child⟩ := mem_biUnion.mp mem
      have t := good E he
      rw [walk,every_iff] at t
      exact t _ (mem_filter.mpr ⟨child,sc⟩)
    · intro good E he
      rw [walk,every_iff]
      intro F hf
      obtain ⟨child,sc⟩ := mem_filter.mp hf
      apply good
      rw [enumerate]
      exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨E,he,child⟩,sc⟩

theorem root (a : ℕ) (screen : ℕ → Edges n → Bool) (ok : Edges n → Bool) :
    walk a screen ok n 0 ∅ = true ↔ ∀ F ∈ enumerate a screen n, ok F = true := by
  simpa [every_iff,enumerate] using split_at a screen ok n 0

open ProofLeaves BranchCut BaseCut
theorem checked {D : Matrix n → Prop} {a lo hi : ℕ}
    (alt : Graph n → Bool) (valid : ∀ g, alt g = true → D (rel g))
    (tests : ℕ → List (Equiv.Perm (Fin n))) (prop : Edges n → Proposal n)
    (pass : walk a (RangeTree.screen lo hi a tests)
      (fun E => accept alt a E (prop E)) n 0 ∅ = true) :
    Ready D a lo hi tests := by
  apply certified alt valid prop
  unfold run
  exact decide_eq_true ((root _ _ _).mp pass)
end WalkLeaves
