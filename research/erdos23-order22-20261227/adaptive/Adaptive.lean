import Frontier
/-! A proposer may depend on the entire current prefix. The list of all
permutations occurs only in the specification, never in the executable walk. -/
namespace Adaptive
open PrefixTree WalkLeaves Finset
variable {n : ℕ}
abbrev Hints (n : ℕ) := ℕ → Edges n → List (Equiv.Perm (Fin n))

def screen (lo hi a : ℕ) (pick : Hints n) (k : ℕ) (E : Edges n) :=
  RangeTree.screen lo hi a (fun _ => pick k E) k E

noncomputable def allTests (n : ℕ) (_k : ℕ) : List (Equiv.Perm (Fin n)) :=
  Finset.univ.toList

theorem subset (lo hi a : ℕ) (pick : Hints n) (k : ℕ) :
    enumerate a (RangeTree.screen lo hi a (allTests n)) k ⊆
    enumerate a (screen lo hi a pick) k := by
  induction k with
  | zero => simp [enumerate]
  | succ k ih =>
    intro F mem
    rw [enumerate] at mem ⊢
    obtain ⟨src,pass⟩ := mem_filter.mp mem
    obtain ⟨E,hE,step⟩ := mem_biUnion.mp src
    refine mem_filter.mpr ⟨mem_biUnion.mpr ⟨E,ih hE,step⟩,?_⟩
    obtain ⟨kept,room⟩ := Bool.and_eq_true_iff.mp pass
    obtain ⟨cap,tests⟩ := Bool.and_eq_true_iff.mp kept
    refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨cap,?_⟩,room⟩
    exact List.all_eq_true.mpr fun p _ => List.all_eq_true.mp tests p (by simp [allTests])

theorem transfer (lo hi a : ℕ) (pick : Hints n) (ok : Edges n → Bool)
    (pass : walk a (screen lo hi a pick) ok n 0 ∅ = true) :
    walk a (RangeTree.screen lo hi a (allTests n)) ok n 0 ∅ = true := by
  apply (root _ _ _).mpr
  intro F hf
  exact (root _ _ _).mp pass F (subset lo hi a pick n hf)
end Adaptive
