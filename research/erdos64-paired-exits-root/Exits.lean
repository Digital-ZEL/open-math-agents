namespace Exits

-- Two separate regions. The two prefix differences agree, but
-- prefix lengths and the two suffix lengths can vary freely.
theorem adjust (p q a b r s c : Nat) (same : q+a = b+p) :
    (q+1+r)+(a+1+s)+c = (p+r)+(b+s)+c+2 := by omega

-- Each prepared connected witness can hit at most h other regions.
theorem pair (n h : Nat) (large : 2*h+2 ≤ n) :
    2*(n*h) < n*(n-1) := by
  rw [Nat.mul_left_comm]
  exact Nat.mul_lt_mul_of_pos_left (by omega) (by omega)

-- Sum over at most 2m+1 possible signed differences.
theorem patterns (n m h : Nat)
    (large : (2*m+1)*(2*h+1) < n) :
    (2*m+1)*(2*h+2) ≤ n+2*m := by
  rw [show 2*h+2 = (2*h+1)+1 by omega, Nat.mul_add, Nat.mul_one]
  omega

theorem certificate :
  (∀ p q a b r s c : Nat, q+a = b+p →
    (q+1+r)+(a+1+s)+c = (p+r)+(b+s)+c+2) ∧
  (∀ n h : Nat, 2*h+2 ≤ n → 2*(n*h) < n*(n-1)) ∧
  (∀ n m h : Nat, (2*m+1)*(2*h+1) < n →
    (2*m+1)*(2*h+2) ≤ n+2*m) :=
  ⟨adjust,pair,patterns⟩
end Exits
#print axioms Exits.certificate
