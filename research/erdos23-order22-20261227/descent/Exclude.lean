import Descent
/-! A successful walk with every terminal forbidden rules out the prefix.
No witness table and no assumption about any other prefix are needed. -/
namespace Descent
open BaseCut PrefixTree
variable {n a lo hi : ℕ}
theorem excluded (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (P : Edges n)
    (dead : run z a (OpenSetBound.screen z lo hi a s) (fun _ => false) (n-k) k P = true) :
    ¬ ∃ H : Matrix n, RangeTree.Peak H a lo hi ∧ PrefixTree.slice H k = P := by
  rintro ⟨H,hp,rfl⟩
  have valid (j : ℕ) :
      OpenSetBound.screen z lo hi a s j (PrefixTree.slice H j) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp z hz s j,Trim.safe hp j⟩,TailBound.safe hp j⟩,
        Strong.safe hp z hz j⟩,Fork.safe hp z hz j⟩,OpenSetBound.safe hp z hz j⟩
  have bad : false = true := follow hp z hz _ (fun _ => false) valid (n-k) k (by omega) dead
  contradiction
end Descent
