import NearTop

namespace NumberCube.FlatCovers

/-- Width, odd reduced defect and remaining seed length. -/
def Slice (D q g h r : ℕ) : Prop :=
  g % 2 = 1 ∧ h % 2 = 1 ∧ q = r*g ∧ h < r ∧ Nat.gcd h r = 1 ∧
    (h ≤ 2*D+1 ∨ Fringe h r)

theorem sliceGcd {D q g h r : ℕ} (s : Slice D q g h r) :
    Nat.gcd (h*g) q = g := by
  rw [s.2.2.1, Nat.gcd_mul_right, s.2.2.2.2.1, one_mul]

theorem sliceUnique {D q g h r G H R : ℕ}
    (s : Slice D q g h r) (t : Slice D q G H R) (eq : h*g = H*G) :
    g = G ∧ h = H ∧ r = R := by
  have wg : g = G := by rw [← sliceGcd s, eq, sliceGcd t]
  subst G
  have pos : 0 < g := by have := s.1; omega
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_right pos eq,
    Nat.eq_of_mul_eq_mul_right pos (s.2.2.1.symm.trans t.2.2.1)⟩

theorem sliceIff {S : ℕ → ℤ → Prop} (D : ℕ)
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+1 < r →
      (S r (3*(r:ℤ)-b) ↔ b ≤ D ∨ Fringe (2*b+1) r))
    (q d : ℕ) :
    (2*d+1 < q ∧ Tree S q (3*(q:ℤ)-d)) ↔
      ∃ g h r : ℕ, Slice D q g h r ∧ 2*d+1 = h*g := by
  constructor
  · rintro ⟨size,tree⟩
    have m := (nearTop D cap stable q d size).mp tree
    let g := Nat.gcd (2*d+1) q
    have pos : 0 < g := Nat.gcd_pos_of_pos_left q (by omega)
    obtain ⟨h,e⟩ := Nat.gcd_dvd_left (2*d+1) q
    obtain ⟨r,f⟩ := Nat.gcd_dvd_right (2*d+1) q
    change 2*d+1 = g*h at e
    change q = g*r at f
    rw [Nat.mul_comm g h] at e
    rw [Nat.mul_comm g r] at f
    have odd : h%2=1 ∧ g%2=1 := by
      have t := congrArg (fun x => x%2) e
      change (2*d+1)%2=h*g%2 at t
      rw [Nat.mul_mod] at t
      by_cases u : h%2=0
      · rw [u] at t; simp at t
      rw [show h%2=1 by omega,one_mul] at t
      omega
    have cop : Nat.gcd h r = 1 := by
      have z : Nat.gcd (2*d+1) q = 1*g := (one_mul g).symm
      rw [e,f,Nat.gcd_mul_right] at z
      exact Nat.eq_of_mul_eq_mul_right pos z
    rw [e,f] at size
    refine ⟨g,h,r,⟨odd.2,odd.1,f,Nat.lt_of_mul_lt_mul_right size,cop,?_⟩,e⟩
    change 2*d+1 ≤ (2*D+1)*g ∨ q=2*d+1+g ∨ q=2*d+1+2*g ∨ q=2*d+1+4*g at m
    rw [e,f] at m
    rcases m with u|u|u|u
    · exact Or.inl (Nat.le_of_mul_le_mul_right u pos)
    · right; left; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul,one_mul]; exact u
    · right; right; left; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul]; exact u
    · right; right; right; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul]; exact u
  · rintro ⟨g,h,r,s,e⟩
    have size : 2*d+1 < q := by
      rw [e,s.2.2.1]
      exact Nat.mul_lt_mul_of_pos_right s.2.2.2.1 (by have := s.1; omega)
    refine ⟨size,(nearTop D cap stable q d size).mpr ?_⟩
    rw [e,sliceGcd s,s.2.2.1]
    rcases s.2.2.2.2.2 with u|(u|u|u)
    · exact Or.inl (Nat.mul_le_mul_right g u)
    · right; left; rw [u,Nat.add_mul,one_mul]
    · right; right; left; rw [u,Nat.add_mul]
    · right; right; right; rw [u,Nat.add_mul]

end NumberCube.FlatCovers
