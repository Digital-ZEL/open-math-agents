import Std

/- Numerical consequences of the graph identities in the accompanying note. -/
namespace EdgeDeficits

theorem core (e a b deficit : Nat)
    (left : e + a = 39) (right : 39 ≤ e + b)
    (degrees : 2*e + a + b + deficit = 80) :
    deficit ≤ 2 ∧ e + b + deficit = 41 := by
  omega

theorem cross (firstSix last : Nat)
    (half : 14 ≤ firstSix) (sorted : firstSix ≤ 6*last) :
    17 ≤ firstSix + last := by
  omega

theorem sides (e a b c da db : Nat)
    (left : e + a = 39) (right : 39 ≤ e + b)
    (fees : 17 ≤ c) (lhs : a + c + da = 49) (rhs : b + c + db = 49) :
    db ≤ da ∧ da + 7 ≤ e ∧ b ≤ 32 := by
  omega

theorem lower (e a b deficit : Nat)
    (left : e + a = 39) (bound : b ≤ 32)
    (degrees : 2*e + a + b + deficit = 80) :
    9 ≤ e + deficit := by
  omega

theorem triple (k d : Nat) (large : 14 ≤ k) (degree : d + 3 = k) :
    k - 1 ≤ 3*(d/2) ∧ 2*(d - d/2) ≤ 3*(d/2) := by
  omega

theorem budget (n k : Nat) (large : 14 ≤ k) (order : 2*k ≤ n) :
    50*(3*((k-3)/2)) ≤ n*n := by
  have least := Nat.mul_le_mul order order
  have eq : 2*k*(2*k) = 4*(k*k) := by
    rw [Nat.mul_mul_mul_comm]
  rw [eq] at least
  by_cases h : k = 14
  · subst k
    omega
  have step : 15*4*k ≤ k*(4*k-15) + 15*15 := by
    have m := Nat.mul_le_mul_right (4*k-15) (show 15 ≤ k by omega)
    rw [Nat.mul_sub] at m
    omega
  rw [Nat.mul_sub, Nat.mul_left_comm k 4] at step
  omega

theorem fourBudget (n k : Nat) (large : 19 ≤ k) (order : 2*k ≤ n) :
    50*(4*((k-4)/2)) ≤ n*n := by
  have least := Nat.mul_le_mul order order
  have eq : 2*k*(2*k) = 4*(k*k) := by
    rw [Nat.mul_mul_mul_comm]
  rw [eq] at least
  by_cases h : k = 19
  · subst k
    omega
  have step := Nat.mul_le_mul_right (k-5) (show 20 ≤ k by omega)
  rw [Nat.mul_sub, Nat.mul_sub] at step
  omega

theorem correction (d total incident internal outsideEdges : Nat)
    (cap : total ≤ 4*(d - d/2))
    (loss : 8 ≤ 2*internal + outsideEdges)
    (count : incident + internal + outsideEdges ≤ total) :
    incident ≤ 4*(d/2) := by
  omega

#print axioms core
#print axioms cross
#print axioms sides
#print axioms lower
#print axioms triple
#print axioms budget
#print axioms fourBudget
#print axioms correction
end EdgeDeficits
