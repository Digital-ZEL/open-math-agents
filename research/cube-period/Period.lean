import Depth

namespace NumberCube.FlatCovers

/-- The doubled defect of the start, plus one, factors under odd dilation. -/
def Admits (B : ℕ → Prop) (q d : ℕ) : Prop :=
  ∃ b h : ℕ, B b ∧ 2*d+1 = (2*b+1)*(2*h+1) ∧ (2*h+1) ∣ q

variable {S : ℕ → ℤ → Prop} {B : ℕ → Prop}

private lemma largeSeed {q r b h d : ℕ} (size : 22*(2*d+1) ≤ q)
    (factor : 2*d+1 = (2*b+1)*(2*h+1)) (len : q = r*(2*h+1)) :
    2*b+22 ≤ r := by
  rw [factor,len,← Nat.mul_assoc] at size
  have t := Nat.le_of_mul_le_mul_right size (by omega)
  omega

private lemma unpack {q : ℕ} {t : ℤ} (p : Piece S q t) :
    ∃ r h : ℕ, ∃ a : ℤ, q = r*(2*h+1) ∧ t = (2*(h:ℤ)+1)*a-h ∧ S r a := by
  cases p with
  | @mk r a h good => exact ⟨r,h,a,rfl,rfl,good⟩

/-- Beyond the threshold, membership depends only on divisors of 2d+1. -/
theorem defect (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+22 ≤ r → (S r (3*(r:ℤ)-b) ↔ B b))
    (q d : ℕ) (size : 22*(2*d+1) ≤ q) :
    Tree S q (3*(q:ℤ)-d) ↔ Admits B q d := by
  rw [single cap (by omega)]
  constructor
  · intro p
    obtain ⟨r,h,a,len,e,good⟩ := unpack p
    have c := cap r a good
    let b := (3*(r:ℤ)-a).toNat
    have eq : a = 3*(r:ℤ)-b := by unfold b; omega
    rw [len,eq] at e
    push_cast at e
    have factor : 2*d+1 = (2*b+1)*(2*h+1) := by
      zify
      linarith
    rw [eq] at good
    exact ⟨b,h,(stable r b (largeSeed size factor len)).mp good,factor,
      ⟨r,by rw [len,Nat.mul_comm]⟩⟩
  · rintro ⟨b,h,m,factor,r,len⟩
    rw [Nat.mul_comm] at len
    have good := (stable r b (largeSeed size factor len)).mpr m
    rw [len, show 3*((↑(r*(2*h+1):ℕ)):ℤ)-d =
        (2*(h:ℤ)+1)*(3*(r:ℤ)-b)-h by
      push_cast
      zify at factor
      linarith]
    exact Piece.mk h good

theorem periodicDefect (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+22 ≤ r → (S r (3*(r:ℤ)-b) ↔ B b))
    (q d : ℕ) (size : 22*(2*d+1) ≤ q) :
    Tree S (q+(2*d+1)) (3*((↑(q+(2*d+1):ℕ)):ℤ)-d) ↔ Tree S q (3*(q:ℤ)-d) := by
  rw [defect cap stable _ d (by omega),defect cap stable q d size]
  constructor
  · rintro ⟨b,h,m,e,dv⟩
    have w : 2*h+1 ∣ 2*d+1 := ⟨2*b+1,by rw [e,Nat.mul_comm]⟩
    exact ⟨b,h,m,e,(Nat.dvd_add_left w).mp dv⟩
  · rintro ⟨b,h,m,e,dv⟩
    exact ⟨b,h,m,e,Nat.dvd_add dv ⟨2*b+1,by rw [e,Nat.mul_comm]⟩⟩

end NumberCube.FlatCovers
