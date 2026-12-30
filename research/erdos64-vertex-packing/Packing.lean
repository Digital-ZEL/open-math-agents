namespace Packing

-- All probabilities have been cleared using a common denominator.
-- K counts forced decisions, marginal b, exceptional probability e.
theorem forecast (J b e a z k : Nat)
    (unionBound : b ≤ a+e)
    (cost : 2*J*a ≤ 2*k+J*b)
    (budget : k ≤ z) :
    J*b ≤ 2*z + 2*J*e := by
  have t := Nat.mul_le_mul_left J unionBound
  rw [Nat.mul_add] at t
  rw [Nat.mul_assoc] at cost
  rw [Nat.mul_assoc 2 J e]
  omega

theorem branches (k : Nat) : k ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have pos := Nat.pow_pos (by decide : 0 < 2) (n:=k)
    rw [Nat.pow_succ]
    omega

-- m is the sum of residual degrees, b the degree mass on marked vertices,
-- x the size of the excluded set, v := D*x. 
theorem count (J n m b v len C : Nat)
    (choose : 4000*C ≤ J)
    (positive : 1 ≤ J)
    (sum : m ≤ C*n)
    (sparse : 4000*(len+1)*v ≤ n)
    (mass : J*b ≤ 2*m + 2*J*((len+1)*v)) :
    1000*b ≤ n := by
  have a := Nat.mul_le_mul_right n choose
  have w := Nat.mul_le_mul_left J sparse
  have z := Nat.mul_le_mul_left 2000 sum
  have r := Nat.mul_le_mul_left 1000 mass
  rw [Nat.mul_assoc] at a
  rw [Nat.mul_assoc 4000] at w
  rw [Nat.mul_add,Nat.mul_assoc 2 J] at r
  rw [Nat.mul_left_comm J 4000] at w
  have h : J * (1000*b) ≤ J*n := by
    rw [Nat.mul_left_comm J 1000]
    omega
  exact Nat.le_of_mul_le_mul_left h (by omega)

theorem certificate :
    (∀ J b e a z k : Nat, b ≤ a+e → 2*J*a ≤ 2*k+J*b →
       k ≤ z → J*b ≤ 2*z+2*J*e) ∧
    (∀ k : Nat, k ≤ 2^k) ∧
    (∀ J n m b v len C : Nat, 4000*C ≤ J → 1 ≤ J → m ≤ C*n →
       4000*(len+1)*v ≤ n → J*b ≤ 2*m + 2*J*((len+1)*v) → 1000*b ≤ n) :=
  ⟨forecast,branches,count⟩
end Packing
#print axioms Packing.certificate
