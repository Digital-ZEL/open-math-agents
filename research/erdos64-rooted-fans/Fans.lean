namespace Fans

-- Supporting line for the exponential, with the negative term moved left.
theorem tangent (f l : Nat) :
    (f+1)*2^l ≤ l*2^l + 2^f := by
  by_cases h : f < l
  · have t := Nat.mul_le_mul_right (2^l) (show f+1 ≤ l by omega)
    exact Nat.le_trans t (Nat.le_add_right _ _)
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt h)
    have t : k+1 ≤ 2^k := by
      clear hk
      induction k with
      | zero => decide
      | succ i ih =>
        rw [Nat.pow_succ]
        omega
    rw [hk, Nat.pow_add, Nat.mul_comm (2^l), Nat.add_assoc, Nat.add_mul]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ t) _

-- Probabilities multiplied by a common denominator.
theorem walk (l t b e g a k m : Nat)
    (hit : t ≤ a+e)
    (lower : 2*l*a ≤ k+l*b)
    (upper : k+a ≤ l*a+m)
    (extra : b ≤ t+g) :
    t ≤ (l+1)*e + l*g + m := by
  have r := Nat.mul_le_mul_left l extra
  have s := Nat.mul_le_mul_left l hit
  rw [Nat.mul_add] at r s
  rw [Nat.succ_mul l e]
  rw [Nat.mul_assoc 2 l] at lower
  omega

-- p is newly absorbed degree mass. y and z stand for separate errors.
theorem growth (d c p t y z w : Nat)
    (internal : 4*c ≤ d)
    (marks : 2*d ≤ t+2*c+2*p)
    (forecast : t ≤ y+z+w)
    (small : 4*w ≤ d) :
    d ≤ y+z+2*p := by omega

theorem certificate :
  (∀ f l : Nat, (f+1)*2^l ≤ l*2^l + 2^f) ∧
  (∀ l t b e g a k m : Nat, t ≤ a+e → 2*l*a ≤ k+l*b → k+a ≤ l*a+m →
    b ≤ t+g → t ≤ (l+1)*e+l*g+m) ∧
  (∀ d c p t y z w : Nat, 4*c ≤ d → 2*d ≤ t+2*c+2*p →
    t ≤ y+z+w → 4*w ≤ d → d ≤ y+z+2*p) :=
  ⟨tangent,walk,growth⟩
end Fans
#print axioms Fans.certificate
