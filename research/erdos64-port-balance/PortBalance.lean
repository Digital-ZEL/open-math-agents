namespace PortBalance

-- The optimum has value num/den, bounded by err/total.
theorem gap (num den cap err total : Nat) (bd : den ≤ cap)
    (feasible : num*total ≤ err*den) (tiny : err*cap < total) :
    num = 0 := by
  have h := Nat.mul_le_mul_left err bd
  by_cases e : num = 0
  · exact e
  · have n : 1 ≤ num := by omega
    have t := Nat.mul_le_mul_right total n
    rw [Nat.one_mul] at t
    omega

-- Measured in units of g. Replacing one arc by the other flips parity.
theorem flip (base arc other target : Nat) (odd : (arc+other)%2 = 1) :
    (base+arc)%2 = target%2 ∨ (base+other)%2 = target%2 := by omega

theorem telescope (a b c x y : Nat)
    (u : x%2 = (a+b)%2) (v : y%2 = (b+c)%2) :
    (x+y)%2 = (a+c)%2 := by omega

theorem certificate :
    (∀ num den cap err total : Nat, den ≤ cap → num*total ≤ err*den →
       err*cap < total → num = 0) ∧
    (∀ base arc other target : Nat, (arc+other)%2 = 1 →
       (base+arc)%2 = target%2 ∨ (base+other)%2 = target%2) ∧
    (∀ a b c x y : Nat, x%2 = (a+b)%2 → y%2 = (b+c)%2 →
       (x+y)%2 = (a+c)%2) := ⟨gap, flip, telescope⟩
end PortBalance
#print axioms PortBalance.certificate
