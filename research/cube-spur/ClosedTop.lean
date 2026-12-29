import NearTop

namespace NumberCube.FlatCovers

private lemma coprimeEdge {b r : ℕ} (f : Fringe (2*b+1) r) :
    Nat.gcd (2*b+1) r = 1 := by
  have a : Nat.gcd (2*b+1) 2 = 1 := by
    rw [Nat.gcd_comm,Nat.gcd_rec,show (2*b+1)%2=1 by omega]
    decide
  rcases f with h|h|h
  · rw [h,Nat.add_comm (2*b+1),Nat.gcd_add_self_right]; simp
  · rw [h,Nat.add_comm (2*b+1),Nat.gcd_add_self_right]; exact a
  · rw [h,Nat.add_comm (2*b+1),Nat.gcd_add_self_right]
    exact Nat.Coprime.mul_right (show Nat.Coprime (2*b+1) 2 from a)
      (show Nat.Coprime (2*b+1) 2 from a)

private lemma extractPiece {S : ℕ → ℤ → Prop} {q : ℕ} {t : ℤ} (p : Piece S q t) :
    ∃ r h : ℕ, ∃ a : ℤ, q = r*(2*h+1) ∧ t = (2*(h:ℤ)+1)*a-h ∧ S r a := by
  cases p with
  | @mk r a h good => exact ⟨r,h,a,rfl,rfl,good⟩

/-- Exact test above the separating line, allowing three extra seed lengths. -/
theorem closedTop {S : ℕ → ℤ → Prop} (B : ℕ → Prop) (down : ∀ x y : ℕ, x ∣ y → B y → B x)
    (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ))
    (stable : ∀ r b : ℕ, 2*b+1 < r →
      (S r (3*(r:ℤ)-b) ↔ B (2*b+1) ∨ Fringe (2*b+1) r))
    (q d : ℕ) (size : 2*d+1 < q) :
    Tree S q (3*(q:ℤ)-d) ↔
      B ((2*d+1) / Nat.gcd (2*d+1) q) ∨
      q=2*d+1+Nat.gcd (2*d+1) q ∨
      q=2*d+1+2*Nat.gcd (2*d+1) q ∨
      q=2*d+1+4*Nat.gcd (2*d+1) q := by
  rw [single cap (by omega)]
  constructor
  · intro p
    obtain ⟨r,h,a,len,e,good⟩ := extractPiece p
    have c := cap r a good
    let b := (3*(r:ℤ)-a).toNat
    have eq : a = 3*(r:ℤ)-b := by unfold b; omega
    rw [len,eq] at e
    push_cast at e
    have factor : 2*d+1 = (2*b+1)*(2*h+1) := by zify; linarith
    rw [eq] at good
    rw [factor,len] at size
    have large : 2*b+1 < r := by
      by_contra bad
      exact (not_le.mpr size) (Nat.mul_le_mul_right _ (by omega))
    rcases (stable r b large).mp good with sm|f
    · have w : 2*h+1 ∣ Nat.gcd (2*d+1) q :=
        Nat.dvd_gcd ⟨2*b+1,by rw [factor,Nat.mul_comm]⟩ ⟨r,by rw [len,Nat.mul_comm]⟩
      have pos : 0 < Nat.gcd (2*d+1) q := Nat.gcd_pos_of_pos_left q (by omega)
      left
      apply down _ (2*b+1) _ sm
      obtain ⟨v,hv⟩ := w
      have prod : (2*d+1) / Nat.gcd (2*d+1) q * Nat.gcd (2*d+1) q = 2*d+1 :=
        Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
      refine ⟨v, ?_⟩
      rw [hv] at prod
      conv at prod => rhs; rw [factor]
      rw [Nat.mul_comm (2*h+1) v, ← Nat.mul_assoc] at prod
      rw [hv, Nat.mul_comm (2*h+1) v]
      exact (Nat.eq_of_mul_eq_mul_right (by omega : 0 < 2*h+1) prod).symm
    · rw [factor,len,Nat.gcd_mul_right,coprimeEdge f,one_mul]
      rcases f with u|u|u <;> rw [u,Nat.add_mul (2*b+1)] <;> omega
  · intro bound
    let w := Nat.gcd (2*d+1) q
    have pos : 0 < w := Nat.gcd_pos_of_pos_left q (by omega)
    obtain ⟨s,e⟩ := Nat.gcd_dvd_left (2*d+1) q
    obtain ⟨r,len⟩ := Nat.gcd_dvd_right (2*d+1) q
    change 2*d+1=w*s at e
    change q=w*r at len
    have odd : w%2=1 ∧ s%2=1 := by
      have eq := congrArg (fun i => i%2) e
      change (2*d+1)%2=w*s%2 at eq
      rw [Nat.mul_mod] at eq
      by_cases hw : w%2=0
      · rw [hw] at eq; simp at eq
      rw [show w%2=1 by omega,one_mul] at eq
      omega
    have sl : s < r := by
      by_contra bad
      exact (not_le.mpr size) (by rw [e,len]; exact Nat.mul_le_mul_left w (by omega))
    have legal : B s ∨ Fringe s r := by
      change B ((2*d+1)/w) ∨ q=2*d+1+w ∨ q=2*d+1+2*w ∨ q=2*d+1+4*w at bound
      rw [e,len,Nat.mul_comm w s,Nat.mul_comm w r] at bound
      rcases bound with h|h|h|h
      · left
        rwa [Nat.mul_div_cancel _ pos] at h
      · right; left; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul,one_mul]; exact h
      · right; right; left; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul]; exact h
      · right; right; right; apply Nat.eq_of_mul_eq_mul_right pos; rw [Nat.add_mul]; exact h
    have seed := (stable r (s/2) (by omega)).mpr (by rw [show 2*(s/2)+1=s by omega]; exact legal)
    have fact : 2*d+1=(2*(s/2)+1)*(2*(w/2)+1) := by
      rw [show 2*(s/2)+1=s by omega,show 2*(w/2)+1=w by omega,Nat.mul_comm s w]; exact e
    have L : q=r*(2*(w/2)+1) := by rw [show 2*(w/2)+1=w by omega,Nat.mul_comm]; exact len
    rw [L, show 3*((↑(r*(2*(w/2)+1):ℕ)):ℤ)-d =
        (2*((↑(w/2:ℕ)):ℤ)+1)*(3*(r:ℤ)-↑(s/2:ℕ))-↑(w/2:ℕ) by
      push_cast
      zify at fact
      linarith]
    exact Piece.mk (w/2) seed

end NumberCube.FlatCovers
