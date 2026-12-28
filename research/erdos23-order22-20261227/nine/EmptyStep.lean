import TailBound
/-! A one-step all-false walk discharges the whole remaining subtree,
regardless of the eventual witness predicate. -/
namespace EmptyStep
open PrefixTree WalkLeaves
variable {n : ℕ}
theorem discharge (a k : ℕ) (sc : ℕ → Edges n → Bool) (P : Edges n)
    (h : walk a sc (fun _ => false) 1 k P = true)
    (r : ℕ) (ok : Edges n → Bool) : walk a sc ok (r+1) k P = true := by
  rw [walk,every_iff] at h ⊢
  intro F hf
  have bad : false = true := h F hf
  contradiction
end EmptyStep
