import Capacity
/-! Filter each parent's children before merging the lists of extensions. -/
namespace PrefixTree
open Finset
variable {n : ℕ}
def early (a : ℕ) (test : ℕ → Edges n → Bool) : ℕ → Finset (Edges n)
  | 0 => {∅}
  | k+1 => (early a test k).biUnion fun E =>
      (grow E k a).filter fun F => test (k+1) F

theorem same (a : ℕ) (test : ℕ → Edges n → Bool) (k : ℕ) :
    early a test k = enumerate a test k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [early,enumerate,ih]
    ext E
    simp only [mem_biUnion,mem_filter]
    constructor
    · rintro ⟨P,hP,he,ht⟩
      exact ⟨⟨P,hP,he⟩,ht⟩
    · rintro ⟨⟨P,hP,he⟩,ht⟩
      exact ⟨P,hP,he,ht⟩
end PrefixTree
