import All175

namespace NumberCube.Half.Growth.Direct

/-- A multiplier with one complete interval of digits at a given start. -/
def Packet (t f : ℕ) : Prop :=
  0 < f ∧ ∃ c : ℕ,
    f*t+8 ≤ 12*c+t+8*f ∧
    12*(c+f)+t+2 ≤ f*t+14*f ∧
    ∀ q d : ℕ, 18 ≤ q → Covers q (t:ℤ) → d < f →
      Covers (f*q+c+d) (t:ℤ)

inductive Packed (t : ℕ) : ℕ → Prop where
  | one : Packed t 1
  | mul {p f} : Packed t p → Packet t f → Packed t (f*p)

lemma Packed.pos {p t : ℕ} (hp : Packed t p) : 0 < p := by
  induction hp with
  | one => decide
  | mul _ h ih => exact Nat.mul_pos h.1 ih

theorem packetCover (t p : ℕ) (ht : 54 ≤ t) (hp : Packed t p) (n : ℕ)
    (lo : (5*t+11)*p ≤ 12*n+t+14)
    (hi : 12*n+t < (5*t+148)*p+8) :
    18 ≤ n ∧ Covers n (t:ℤ) := by
  have size := Nat.le_mul_of_pos_right (5*t+11) hp.pos
  constructor
  · omega
  clear size
  induction hp generalizing n with
  | one =>
    rw [Nat.mul_one] at lo hi
    exact labels39 n (t:ℤ) (by omega) (by omega) (by omega)
  | @mul p f hp step ih =>
    obtain ⟨pf,c,cl,ch,rule⟩ := step
    rw [show (5*t+11)*(f*p)=f*((5*t+11)*p) by ring] at lo
    rw [show (5*t+148)*(f*p)=f*((5*t+148)*p) by ring] at hi
    have room := Nat.le_mul_of_pos_right (5*t+11) hp.pos
    have nonneg := Nat.mul_le_mul_left f room
    have ft := Nat.mul_le_mul_left f ht
    have small : c ≤ n := by nlinarith
    let q := (n-c)/f
    let d := (n-c)%f
    have digit : d < f := Nat.mod_lt _ pf
    have eq : n=f*q+c+d := by
      have := Nat.mod_add_div (n-c) f
      unfold d q
      omega
    have left : (5*t+11)*p ≤ 12*q+t+14 := by
      apply Nat.le_of_mul_le_mul_left _ pf
      rw [eq] at lo
      nlinarith
    have right : 12*q+t < (5*t+148)*p+8 := by
      suffices h : f*(12*q+t) < f*((5*t+148)*p+8) from Nat.lt_of_mul_lt_mul_left h
      rw [eq] at hi
      nlinarith
    rw [eq]
    exact rule q d (by omega) (ih q left right) digit

theorem packetMinimum (t k p : ℕ) (a : ℤ) (ht : 54 ≤ t) (hp : Packed t p)
    (lo : (5*t+11)*p ≤ 12*(k*k)+t+14)
    (hi : 12*(k*k)+t < (5*t+148)*p+8) (start : endStart (k*2) a = t) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  exact (packetCover t p ht hp (k*k) lo hi).2

end NumberCube.Half.Growth.Direct
