import Direct13
import Seed15
import Seed16
import Seed17
import Seed18
import Seed19
import Seed20
import Seed21
import Seed22
import Seed23
import Seed24
import Seed25
import Seed26
import Seed27
import Seed28
import Seed29
import Seed30
import Seed31
import Seed32
import Seed33
import Seed34
import Seed35
import Seed36
import Seed37
import Seed38

namespace NumberCube.Half.Growth.Direct

theorem labels39 (q : ℕ) (t : ℤ) (hq : 18 ≤ q)
    (lo : 3*(q:ℤ)-38 ≤ t) (hi : t ≤ 3*q) : Covers q t := by
  by_cases upper : 3*(q:ℤ)-14 ≤ t
  · exact labelings15 q t (by omega) upper hi
  by_cases h15 : t = 3*(q:ℤ)-15
  · rw [h15]; exact Seed15.labels q (by omega)
  by_cases h16 : t = 3*(q:ℤ)-16
  · rw [h16]; exact Seed16.labels q (by omega)
  by_cases h17 : t = 3*(q:ℤ)-17
  · rw [h17]; exact Seed17.labels q (by omega)
  by_cases h18 : t = 3*(q:ℤ)-18
  · rw [h18]; exact Seed18.labels q (by omega)
  by_cases h19 : t = 3*(q:ℤ)-19
  · rw [h19]; exact Seed19.labels q (by omega)
  by_cases h20 : t = 3*(q:ℤ)-20
  · rw [h20]; exact Seed20.labels q (by omega)
  by_cases h21 : t = 3*(q:ℤ)-21
  · rw [h21]; exact Seed21.labels q (by omega)
  by_cases h22 : t = 3*(q:ℤ)-22
  · rw [h22]; exact Seed22.labels q (by omega)
  by_cases h23 : t = 3*(q:ℤ)-23
  · rw [h23]; exact Seed23.labels q (by omega)
  by_cases h24 : t = 3*(q:ℤ)-24
  · rw [h24]; exact Seed24.labels q (by omega)
  by_cases h25 : t = 3*(q:ℤ)-25
  · rw [h25]; exact Seed25.labels q (by omega)
  by_cases h26 : t = 3*(q:ℤ)-26
  · rw [h26]; exact Seed26.labels q (by omega)
  by_cases h27 : t = 3*(q:ℤ)-27
  · rw [h27]; exact Seed27.labels q (by omega)
  by_cases h28 : t = 3*(q:ℤ)-28
  · rw [h28]; exact Seed28.labels q (by omega)
  by_cases h29 : t = 3*(q:ℤ)-29
  · rw [h29]; exact Seed29.labels q (by omega)
  by_cases h30 : t = 3*(q:ℤ)-30
  · rw [h30]; exact Seed30.labels q (by omega)
  by_cases h31 : t = 3*(q:ℤ)-31
  · rw [h31]; exact Seed31.labels q (by omega)
  by_cases h32 : t = 3*(q:ℤ)-32
  · rw [h32]; exact Seed32.labels q (by omega)
  by_cases h33 : t = 3*(q:ℤ)-33
  · rw [h33]; exact Seed33.labels q (by omega)
  by_cases h34 : t = 3*(q:ℤ)-34
  · rw [h34]; exact Seed34.labels q (by omega)
  by_cases h35 : t = 3*(q:ℤ)-35
  · rw [h35]; exact Seed35.labels q (by omega)
  by_cases h36 : t = 3*(q:ℤ)-36
  · rw [h36]; exact Seed36.labels q (by omega)
  by_cases h37 : t = 3*(q:ℤ)-37
  · rw [h37]; exact Seed37.labels q (by omega)
  by_cases h38 : t = 3*(q:ℤ)-38
  · rw [h38]; exact Seed38.labels q (by omega)
  omega

-- Dividing the terminal endpoint by 5 or 13 costs bounded rounding error.
theorem wideWindow (m : ℕ) (t : ℤ) (ht : 54 ≤ t)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (p : ℕ) (hp : Factor p) (q : ℕ)
    (lo : (5*t.toNat+11)*p ≤ 12*q+t.toNat+14)
    (hi : 12*q+t.toNat < (5*t.toNat+148)*p+8) :
    6 ≤ q ∧ Covers q t := by
  induction hp generalizing q with
  | one =>
    simp only [Nat.mul_one] at lo hi
    exact ⟨by omega,labels39 q t (by omega) (by omega) (by omega)⟩
  | @five p f ih =>
    rw [show (5*t.toNat+11)*(5*p) = 5*((5*t.toNat+11)*p) by ring] at lo
    rw [show (5*t.toNat+148)*(5*p) = 5*((5*t.toNat+148)*p) by ring] at hi
    have size := Nat.le_mul_of_pos_right ((5*t.toNat+11)) f.pos
    let b := (q-m)/5
    obtain ⟨hb,base⟩ := ih b (by unfold b; omega) (by unfold b; omega)
    have next := Growth.five base (by omega) l u ((q-m)%5) (by omega)
    rw [show 5*b+m+(q-m)%5 = q by unfold b; omega] at next
    exact ⟨by unfold b at hb; omega,next⟩
  | @big p f ih =>
    rw [show (5*t.toNat+11)*(13*p) = 13*((5*t.toNat+11)*p) by ring] at lo
    rw [show (5*t.toNat+148)*(13*p) = 13*((5*t.toNat+148)*p) by ring] at hi
    have size := Nat.le_mul_of_pos_right ((5*t.toNat+11)) f.pos
    let x := q+8-t.toNat
    have lx : (5*t.toNat+11)*p ≤ 12*(x/13)+t.toNat+14 := by unfold x; omega
    have ux : 12*(x/13)+t.toNat < (5*t.toNat+148)*p+8 := by unfold x; omega
    obtain ⟨hb,base⟩ := ih (x/13) lx ux
    have next := thirteen base (by omega) (by omega) (x%13+1) (by omega)
    rw [show 13*(x/13)+t.toNat+(x%13+1)-9 = q by unfold x; omega] at next
    exact ⟨by unfold x at hb; omega,next⟩

/-- Rightmost member of a certified block, with q the number of six-cycles. -/
def tip (q p : ℕ) := (12*q-11*p)/(5*p-1)

lemma room {k p : ℕ} (hp : 1 ≤ p) (hk : 6*p ≤ k) :
    80*p ≤ tip (k*k) p := by
  apply (Nat.le_div_iff_mul_le (by omega : 0 < 5*p-1)).mpr
  have sq := Nat.mul_le_mul hk hk
  have a := Nat.mul_le_mul_left (80*p) (show 5*p-1 ≤ 5*p by omega)
  have b := Nat.mul_le_mul_left p hp
  apply Nat.le_sub_of_add_le
  have small : 5*p-1 ≤ 5*p := by omega
  nlinarith

lemma division {q p : ℕ} (hp : 1 ≤ p) (hq : 11*p ≤ 12*q) :
    (5*p-1)*tip q p + 11*p ≤ 12*q ∧
    12*q < (5*p-1)*(tip q p + 1)+11*p := by
  have h := Nat.div_mul_le_self (12*q-11*p) (5*p-1)
  have g := Nat.lt_mul_div_succ (12*q-11*p) (by omega : 0 < 5*p-1)
  rw [Nat.mul_comm] at h
  unfold tip
  omega

theorem block (k p : ℕ) (hp : Factor p) (hk : 6*p ≤ k)
    (a t : ℤ) (ht : endStart (k*2) a = t)
    (l : (tip (k*k) p : ℤ)-26 ≤ t) (u : t ≤ tip (k*k) p) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have pos := hp.pos
  have size := room pos hk
  have sq := Nat.mul_le_mul hk hk
  have pp := Nat.mul_le_mul_left p (show 1 ≤ p by omega)
  obtain ⟨low,high⟩ := division pos (show 11*p ≤ 12*(k*k) by nlinarith)
  have d : 5*p-1+1 = 5*p := by omega
  have e := congrArg (fun x => x*t.toNat) d
  have left := Nat.mul_le_mul_left (5*p-1) (show t.toNat ≤ tip (k*k) p by omega)
  have right := Nat.mul_le_mul_left (5*p-1) (show tip (k*k) p+1 ≤ t.toNat+27 by omega)
  rw [folded,ht]
  apply assemble
  exact (wideWindow ((t.toNat+2)/3) t (by omega) (by omega) (by omega) p hp (k*k)
    (by nlinarith) (by nlinarith)).2

lemma separated {k p s : ℕ} (hp : 1 ≤ p) (h : p < s) (hk : 6*s ≤ k) :
    tip (k*k) s+27 ≤ tip (k*k) p := by
  have sq := Nat.mul_le_mul hk hk
  have ss := Nat.mul_le_mul_left s (show 1 ≤ s by omega)
  have size := room (show 1 ≤ s by omega) hk
  obtain ⟨low,_⟩ := division (show 1 ≤ s by omega) (show 11*s ≤ 12*(k*k) by nlinarith)
  apply (Nat.le_div_iff_mul_le (by omega : 0 < 5*p-1)).mpr
  have gap := Nat.mul_le_mul_right (tip (k*k) s) (show 5*p-1+5 ≤ 5*s-1 by omega)
  apply Nat.le_sub_of_add_le
  have small : 5*p-1 ≤ 5*p := by omega
  nlinarith
private lemma different {i j : ℕ} (h : i < j) (a b : ℕ) :
    13^i * 5^a ≠ 13^j * 5^b := by
  intro e
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ, Nat.mul_assoc, Nat.mul_assoc] at e
  have d := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 13)) e
  have div : 13 ∣ 5^a := by rw [d]; exact ⟨13^n*5^b,by ring⟩
  have bad := ((by decide : Nat.Coprime 13 5).pow_right a).eq_one_of_dvd div
  omega

private lemma uniqueFactor {i j a b : ℕ} (e : 13^i * 5^a = 13^j * 5^b) :
    i = j ∧ a = b := by
  have same : i = j := by
    rcases lt_trichotomy i j with h|h|h
    · exact False.elim (different h a b e)
    · exact h
    · exact False.elim (different h b a e.symm)
  subst j
  have h := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 13)) e
  refine ⟨rfl, ?_⟩
  rcases lt_trichotomy a b with k|k|k
  · exact False.elim ((Nat.pow_lt_pow_right (by decide : 1 < 5) k).ne h)
  · exact k
  · exact False.elim ((Nat.pow_lt_pow_right (by decide : 1 < 5) k).ne h.symm)

private lemma factors (i j : ℕ) : Factor (13^i*5^j) := by
  have f (n : ℕ) : Factor (13^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .big ih
  have g (n : ℕ) : Factor (5^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .five ih
  exact (f _).times (g _)

private def label (k p : ℕ) (d : Fin 27) : ℤ := (tip (k*k) p : ℤ) - d.val

private lemma distinct {k p s : ℕ} {d e : Fin 27} (fp : Factor p) (fs : Factor s)
    (hp : 6*p ≤ k) (hs : 6*s ≤ k) (eq : label k p d = label k s e) :
    p = s ∧ d = e := by
  unfold label at eq
  rcases lt_trichotomy p s with h|h|h
  · have gap := separated fp.pos h hs
    omega
  · subst s
    exact ⟨rfl,Fin.ext (by omega)⟩
  · have gap := separated fs.pos h hp
    omega

/-- Every exponent rectangle supplies 27 positive starts per product.
    Reflected starts also follow from the same theorem. -/
theorem rectangles (k I J : ℕ) (hk : 6*(13^I*5^J) ≤ k) :
    ∃ t : Fin (I+1) × Fin (J+1) × Fin 27 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have size (i : Fin (I+1)) (j : Fin (J+1)) : 6*(13^i.val*5^j.val) ≤ k := by
    exact le_trans (Nat.mul_le_mul_left 6 (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega))
      (Nat.pow_le_pow_right (by decide) (by omega)))) hk
  refine ⟨fun x => label k (13^x.1.val*5^x.2.1.val) x.2.2, ?_, ?_⟩
  · rintro ⟨i,j,d⟩ ⟨a,b,e⟩ h
    obtain ⟨p,r⟩ := distinct (factors _ _) (factors _ _) (size i j) (size a b) h
    obtain ⟨u,v⟩ := uniqueFactor p
    exact Prod.ext (Fin.ext u) (Prod.ext (Fin.ext v) r)
  · rintro ⟨i,j,d⟩
    have f := factors i.val j.val
    have h := room f.pos (size i j)
    have pos := f.pos
    change 54 ≤ label k (13^i.val*5^j.val) d ∧ _
    constructor
    · unfold label; omega
    intro a start
    apply block k _ f (size i j) a _ start
    · change _ ≤ label k (13^i.val*5^j.val) d
      unfold label; omega
    · change label k (13^i.val*5^j.val) d ≤ _
      unfold label; omega

/-- A signed count of at least 54 (I+1) (J+1) distinct starts. -/
theorem signedRectangles (k I J : ℕ) (hk : 6*(13^I*5^J) ≤ k) :
    ∃ a : (Fin (I+1) × Fin (J+1) × Fin 27) × Bool → ℤ, Function.Injective a ∧
      ∀ x, IsLeast (fixedSupport (k*2) (a x)) (6*k^2) := by
  obtain ⟨t,inj,good⟩ := rectangles k I J hk
  let c : ℤ := 1-3*((↑(k*2):ℤ)^2)
  have hc : c ≤ 1 := by unfold c; nlinarith [sq_nonneg (↑(k*2):ℤ)]
  refine ⟨fun x => if x.2 then t x.1 else c-t x.1, ?_, ?_⟩
  · rintro ⟨i,b⟩ ⟨j,d⟩ eq
    have hi := (good i).1
    have hj := (good j).1
    cases b <;> cases d <;> simp only [Bool.false_eq_true, if_false, if_true] at eq
    · exact Prod.ext (inj (sub_right_inj.mp eq)) rfl
    · omega
    · omega
    · exact Prod.ext (inj eq) rfl
  · rintro ⟨i,b⟩
    apply (good i).2
    have hi := (good i).1
    unfold endStart
    change max (if b then t i else c-t i) (c-(if b then t i else c-t i)) = t i
    cases b <;> simp only [Bool.false_eq_true, if_false, if_true] <;> omega

end NumberCube.Half.Growth.Direct
