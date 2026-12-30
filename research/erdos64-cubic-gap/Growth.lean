namespace Growth

-- All scores and lengths are nonnegative integers.
def A (k : Nat) : Nat :=
  if k ≤ 4 then 10 else 85 * (6 * (A (k/2+2) + 100) + 1)
termination_by k
decreasing_by omega

theorem bound (k : Nat) : A k + 101 ≤ 56832 * (max 1 (k-4))^9 := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k ≤ 4
    · rw [A, if_pos h, Nat.sub_eq_zero_of_le h]
      decide
    rw [A, if_neg h]
    by_cases j : k = 5
    · subst k
      change 85 * (6 * (A 4 + 100) + 1) + 101 ≤ 56832 * (max 1 (5-4))^9
      rw [A, if_pos (by decide : 4 ≤ 4)]
      decide
    have u := ih (k/2+2) (by omega)
    have b : (2 * max 1 (k/2+2-4))^9 ≤ (max 1 (k-4))^9 :=
      Nat.pow_le_pow_left (by omega) 9
    rw [Nat.mul_pow] at b
    rw [show (2:Nat)^9 = 512 by decide] at b
    omega

theorem reach (k i j x y : Nat)
    (holes : i+j ≤ 2)
    (left : k/2+2 < x+2*i) (right : k/2+2 < y+2*j) :
    k < x+y := by omega

theorem gap (T W total lastL lastU power oldL oldU newL : Nat)
    (ht : 100 ≤ T) (hw : W = 6*T)
    (flow : 85*(4*T) ≤ 2*total)
    (endLoss : total ≤ lastL + 4*(W+1) + 4)
    (large : 4*lastL ≤ 3*lastU)
    (dyadic : lastU < 2*power)
    (prev : oldU < power) (ratio : 4*oldL ≤ 3*oldU)
    (step : newL ≤ oldL + 4*(W+1) + 2) :
    4*(W+1) < power ∧ newL ≤ power := by omega

theorem density (l h p d e delta k : Nat)
    (balance : l = 2*h+d)
    (pairs : l + 3*e ≤ 2*p + 6*d)
    (centres : p ≤ h)
    (outgoing : delta ≤ 4*(h-p) + e)
    (stubs : k ≤ 2*delta) :
    k ≤ 20*d ∧ l+h ≤ 3*p+9*d := by omega

theorem size (n d k p : Nat) (pos : 1 ≤ d) (width : k ≤ 20*d)
    (order : n ≤ 3*p + 9*d) (cover : 2*p ≤ k*A k) :
    n ≤ 90000*(20*d)^10 := by
  have b := bound k
  have pow : (max 1 (k-4))^9 ≤ (20*d)^9 := Nat.pow_le_pow_left (by omega) 9
  have a : A k ≤ 56832 * (20*d)^9 := by omega
  have c := Nat.mul_le_mul width a
  rw [← Nat.mul_assoc, Nat.mul_comm (20*d) 56832, Nat.mul_assoc, ← Nat.pow_succ'] at c
  change k*A k ≤ 56832 * (20*d)^10 at c
  have t : 20*d ≤ (20*d)^10 := by
    have h := Nat.pow_le_pow_left (show 1 ≤ 20*d by omega) 9
    rw [Nat.pow_succ]
    simpa using Nat.mul_le_mul_right (20*d) h
  omega

theorem certificate :
    (∀ k, A k + 101 ≤ 56832 * (max 1 (k-4))^9) ∧
    (∀ k i j x y, i+j ≤ 2 → k/2+2 < x+2*i → k/2+2 < y+2*j → k < x+y) ∧
    (∀ l h p d e delta k : Nat, l = 2*h+d → l+3*e ≤ 2*p+6*d → p ≤ h →
      delta ≤ 4*(h-p)+e → k ≤ 2*delta → k ≤ 20*d ∧ l+h ≤ 3*p+9*d) ∧
    (∀ n d k p, 1 ≤ d → k ≤ 20*d → n ≤ 3*p + 9*d →
      2*p ≤ k*A k → n ≤ 90000*(20*d)^10) ∧
    (∀ T W a b c P x y z : Nat, 100 ≤ T → W = 6*T →
      85*(4*T) ≤ 2*a → a ≤ b+4*(W+1)+4 → 4*b ≤ 3*c → c < 2*P →
      y < P → 4*x ≤ 3*y → z ≤ x+4*(W+1)+2 → 4*(W+1)<P ∧ z≤P) :=
  ⟨bound, reach, density, size, gap⟩
end Growth
#print axioms Growth.certificate
