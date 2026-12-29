import Slice

namespace NumberCube.FlatCovers

def properWidths (q : ℕ) : Finset ℕ :=
  (Finset.range q).filter fun g => g % 2 = 1 ∧ g ∣ q

def slot (D h r : ℕ) : ℕ :=
  if h ≤ 2*D+1 then h/2 else if r = h+4 then D+2 else D+1

theorem sliceBound {S : ℕ → ℤ → Prop} (D : ℕ)
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+1 < r →
      (S r (3*(r:ℤ)-b) ↔ b ≤ D ∨ Fringe (2*b+1) r))
    (q : ℕ) (A : Finset ℕ)
    (good : ∀ d ∈ A, 2*d+1 < q ∧ Tree S q (3*(q:ℤ)-d)) :
    A.card ≤ (properWidths q).card * (D+2+q%2) := by
  let f := fun d : ℕ =>
    let g := Nat.gcd (2*d+1) q
    (g,slot D ((2*d+1)/g) (q/g))
  have eval (d g h r : ℕ) (s : Slice D q g h r) (e : 2*d+1=h*g) :
      f d = (g,slot D h r) := by
    change (Nat.gcd (2*d+1) q,slot D ((2*d+1)/Nat.gcd (2*d+1) q)
      (q/Nat.gcd (2*d+1) q)) = _
    have pos : 0 < g := by have := s.1; omega
    rw [e,sliceGcd s,s.2.2.1,Nat.mul_div_cancel _ pos,Nat.mul_div_cancel _ pos]
  rw [← Finset.card_range (D+2+q%2), ← Finset.card_product]
  apply Finset.card_le_card_of_injOn f
  · intro d hd
    obtain ⟨g,h,r,s,e⟩ := (sliceIff D cap stable q d).mp (good d hd)
    rw [eval d g h r s e]
    apply Finset.mem_product.mpr
    have gh := s.1
    have ho := s.2.1
    have fq := s.2.2.1
    have par : q%2=r%2 := by rw [fq,Nat.mul_mod,gh,mul_one,Nat.mod_mod]
    constructor
    · apply Finset.mem_filter.mpr
      have le := Nat.le_of_dvd (by omega : 0 < 2*d+1) (show g ∣ 2*d+1 from ⟨h,by rw [e,Nat.mul_comm h g]⟩)
      have lt := (good d hd).1
      exact ⟨Finset.mem_range.mpr (le.trans_lt lt),gh,⟨r,by rw [fq,Nat.mul_comm]⟩⟩
    · apply Finset.mem_range.mpr
      change slot D h r < _
      unfold slot
      split_ifs <;> omega
  · intro d hd b hb eq
    obtain ⟨g,h,r,s,e⟩ := (sliceIff D cap stable q d).mp (good d hd)
    obtain ⟨G,H,R,t,v⟩ := (sliceIff D cap stable q b).mp (good b hb)
    rw [eval d g h r s e, eval b G H R t v] at eq
    have wg := (Prod.mk.inj eq).1
    subst G
    have pos : 0 < g := by have := s.1; omega
    have same := Nat.eq_of_mul_eq_mul_right pos (t.2.2.1.symm.trans s.2.2.1)
    subst R
    have hs := s.2.1
    have ht := t.2.1
    have u := s.2.2.2.2.2
    have w := t.2.2.2.2.2
    unfold Fringe at u w
    have z := (Prod.mk.inj eq).2
    have hH : h = H := by
      unfold slot at z
      split_ifs at z <;> omega
    subst H
    omega

end NumberCube.FlatCovers
