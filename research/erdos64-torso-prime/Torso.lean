namespace Torso

-- A separator costing at most c per boundary vertex loses at most
-- c*b from either side. The smaller surviving side is at most k*c*b.
theorem separator (x y b k c s : Nat) (h : x ≤ y+b)
    (left : x ≤ s+c*b ∨ y ≤ s+c*b) (small : s ≤ k*(c*b)) :
    x ≤ (k*c+c+1)*b := by
  rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

theorem matching (n k m : Nat) (hk : 1 ≤ k)
    (h : n ≤ 8*m ∨ n ≤ 4*(k*(2*m))) : n ≤ 8*k*m := by
  have hm := Nat.mul_le_mul_right m hk
  rw [Nat.one_mul] at hm
  rw [Nat.mul_left_comm k 2, ← Nat.mul_assoc 4] at h
  rw [Nat.mul_assoc]
  omega

theorem certificate :
    (∀ x y b k c s : Nat, x ≤ y+b → (x ≤ s+c*b ∨ y ≤ s+c*b) →
      s ≤ k*(c*b) → x ≤ (k*c+c+1)*b) ∧
    (∀ n k m : Nat, 1 ≤ k → (n ≤ 8*m ∨ n ≤ 4*(k*(2*m))) → n ≤ 8*k*m) :=
  ⟨separator, matching⟩
end Torso
#print axioms Torso.certificate
