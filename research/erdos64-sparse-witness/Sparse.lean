import Std
namespace Sparse

-- 49/252 = 7/36, strictly less than 39/200.
theorem certificate :
    (7*200 < 39*36) ∧
    (∀ d : Nat, 2*(24*d+49) ≤ 49*(d+2)) ∧
    (∀ n B M : Nat, 200*n ≤ 39*(B*M) → 5*n ≤ B*M) ∧
    (∀ B g m : Nat, 200*(g-1) ≤ 39*B+200 → 3*m ≤ g →
        m-3 ≤ (13*B)/200) ∧
    (∀ n C bC : Nat, 252*C ≤ bC → 5*n ≤ 2*bC → 2*(n+C) ≤ bC) ∧
    (∀ B Q D s cost : Nat, Q ≤ D → (B*D)*s ≤ cost →
      cost < B*Q → s = 0 ∧ 6*cost+1 ≤ 6*(B*D)+1) ∧
    (∀ B w : Nat, 4*w ≤ B → 4*(3*w+2) ≤ 3*B+8) := by
  refine ⟨by decide,?_,?_,?_,?_,?_,?_⟩
  · intro d; omega
  · intro n B M h; omega
  · intro B g m h j; omega
  · intro n C bC h j; omega
  · intro B Q D s cost h j k
    have bound := Nat.mul_le_mul_left B h
    have zero : s = 0 := by
      apply Classical.byContradiction
      intro hn
      have bad := Nat.mul_le_mul_left (B*D) (show 1 ≤ s by omega)
      rw [Nat.mul_one] at bad
      omega
    omega
  · intro B w h; omega
end Sparse
