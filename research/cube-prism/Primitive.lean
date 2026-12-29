import Depth

namespace NumberCube.FlatCovers

/-- Positive starts encoded by the odd coordinate twice the start minus one. -/
def Marked (S : ℕ → ℤ → Prop) (r h : ℕ) : Prop :=
  ∃ a : ℤ, S r a ∧ 2*a-1 = (h:ℤ)

def Reduced (S : ℕ → ℤ → Prop) (r h : ℕ) : Prop :=
  Marked S r h ∨ (r = 1 ∧ h = 5)

private lemma unpack {S : ℕ → ℤ → Prop} {q : ℕ} {t : ℤ} (p : Piece S q t) :
    ∃ n w : ℕ, ∃ a : ℤ, q = n*(2*w+1) ∧ t = (2*(w:ℤ)+1)*a-w ∧ S n a := by
  cases p with
  | @mk n a w ha => exact ⟨n,w,a,rfl,rfl,ha⟩

theorem primitive {S : ℕ → ℤ → Prop}
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (shrink : ∀ r h v : ℕ, 0 < r → 0 < h → v % 2 = 1 →
      Marked S (r*v) (h*v) → Reduced S r h)
    (five : ∀ n : ℕ, 1 < n → n % 2 = 1 → Marked S n (5*n))
    (r h g : ℕ) (t : ℤ) (hr : 0 < r) (hh : 0 < h)
    (odd : g % 2 = 1) (cop : Nat.gcd h r = 1)
    (enc : 2*t-1 = ((h*g:ℕ):ℤ)) (big : 1 < r*g) (high : ((r*g:ℕ):ℤ) < 2*t) :
    Tree S (r*g) t ↔ Reduced S r h := by
  rw [single cap high]
  constructor
  · intro p
    obtain ⟨n,w,a,e,f,A⟩ := unpack p
    have pos : 0 < 2*a-1 := by
      have pos : 0 < ((h*g:ℕ):ℤ) := by exact_mod_cast Nat.mul_pos hh (by omega : 0 < g)
      rw [f] at enc
      by_contra bad
      nlinarith [mul_nonpos_of_nonpos_of_nonneg (show 2*a-1 ≤ 0 by omega)
        (show 0 ≤ 2*(w:ℤ)+1 by omega)]
    let m := (2*a-1).toNat
    have ma : (m:ℤ) = 2*a-1 := by unfold m; omega
    have E : h*g=m*(2*w+1) := by
      rw [f] at enc
      push_cast at enc
      zify
      rw [ma]
      linarith
    have dv : 2*w+1 ∣ g := by
      have G : Nat.gcd (h*g) (r*g) = g := by rw [Nat.gcd_mul_right,cop,one_mul]
      rw [← G,E,e]
      exact Nat.dvd_gcd (dvd_mul_left _ _) (dvd_mul_left _ _)
    obtain ⟨v,V⟩ := dv
    have vo : v%2=1 := by
      rw [V,Nat.mul_mod,show (2*w+1)%2=1 by omega,one_mul] at odd
      omega
    rw [V,Nat.mul_comm (2*w+1) v,← Nat.mul_assoc] at e E
    have x := Nat.eq_of_mul_eq_mul_right (by omega : 0 < 2*w+1) e
    have y := Nat.eq_of_mul_eq_mul_right (by omega : 0 < 2*w+1) E
    apply shrink r h v hr hh vo
    rw [x,y]
    exact ⟨a,A,ma.symm⟩
  · rintro (⟨a,A,E⟩|⟨rfl,rfl⟩)
    · have L : r*g = r*(2*(g/2)+1) := by rw [show 2*(g/2)+1=g by omega]
      have F : t = (2*((g/2:ℕ):ℤ)+1)*a-↑(g/2:ℕ) := by
        push_cast at enc
        rw [← E] at enc
        have gg : (g:ℤ)=2*((g/2:ℕ):ℤ)+1 := by omega
        rw [gg] at enc
        linarith
      rw [L,F]
      exact Piece.mk _ A
    · rw [one_mul] at big ⊢
      obtain ⟨a,A,E⟩ := five g big odd
      have eq : t = (2*(0:ℤ)+1)*a-0 := by omega
      rw [eq,show g=g*(2*0+1) by simp]
      exact Piece.mk 0 A

end NumberCube.FlatCovers
