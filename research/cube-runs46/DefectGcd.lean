import Period

namespace NumberCube.FlatCovers

/-- One gcd replaces the scan over admissible upper offsets. -/
theorem defectGcd {S : ℕ → ℤ → Prop}
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+22 ≤ r → (S r (3*(r:ℤ)-b) ↔ b ≤ 45))
    (q d : ℕ) (size : 22*(2*d+1) ≤ q) :
    Tree S q (3*(q:ℤ)-d) ↔ 2*d+1 ≤ 91*Nat.gcd (2*d+1) q := by
  rw [defect (B := fun b => b ≤ 45) cap stable q d size]
  constructor
  · rintro ⟨b,h,bound,e,dv⟩
    have other : 2*h+1 ∣ 2*d+1 := ⟨2*b+1,by rw [e,Nat.mul_comm]⟩
    have f := Nat.dvd_gcd other dv
    have pos : 0 < Nat.gcd (2*d+1) q := Nat.gcd_pos_of_pos_left q (by omega)
    have less := Nat.le_of_dvd pos f
    exact e.le.trans (Nat.mul_le_mul (by omega) less)
  · intro bound
    let w := Nat.gcd (2*d+1) q
    have pos : 0 < w := Nat.gcd_pos_of_pos_left q (by omega)
    obtain ⟨s,e⟩ := Nat.gcd_dvd_left (2*d+1) q
    change 2*d+1=w*s at e
    change 2*d+1 ≤ 91*w at bound
    rw [e,Nat.mul_comm 91] at bound
    have small := Nat.le_of_mul_le_mul_left bound pos
    have odd : w%2=1 ∧ s%2=1 := by
      have eq := congrArg (fun i => i%2) e
      change (2*d+1)%2=w*s%2 at eq
      rw [Nat.mul_mod] at eq
      by_cases hw : w%2=0
      · rw [hw] at eq; simp at eq
      rw [show w%2=1 by omega,one_mul] at eq
      omega
    refine ⟨s/2,w/2,by omega,?_,?_⟩
    · rw [show 2*(s/2)+1=s by omega,show 2*(w/2)+1=w by omega,Nat.mul_comm s w]
      exact e
    · rw [show 2*(w/2)+1=w by omega]
      exact Nat.gcd_dvd_right _ _

end NumberCube.FlatCovers
