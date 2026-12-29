import Cubic
import Nine0
import Nine1
import Nine2
import Nine3
import Nine4
import Nine5

namespace NumberCube.Half.Growth.Direct

private lemma strongFive {q m : ℕ} {t : ℤ} (base : Covers q t) (hq : 6 ≤ q)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) (i : ℕ) (hi : i ≤ 13) :
    Covers (5*q+m+i) t := by
  let v := 4*q+m+i
  have hv : 24 ≤ v := by unfold v; omega
  have right : Covers v (t+12*q) := by
    by_cases top : 3*(v:ℤ)-38 ≤ t+12*q
    · exact labels39 v _ (by omega) top (by unfold v; omega)
    by_cases e : 3*(v:ℤ)-39 = t+12*q
    · rw [← e]; exact Seed39.labels v (by omega)
    by_cases f : 3*(v:ℤ)-40 = t+12*q
    · rw [← f]; exact Seed40.labels v (by omega)
    rw [show t+12*(q:ℤ) = 3*(v:ℤ)-41 by unfold v at *; omega]
    exact Seed41.labels v (by omega)
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+v = 5*q+m+i by unfold v; omega] at h

private lemma nine {q v : ℕ} (base : Covers q (12*(v:ℤ))) (hq : 6 ≤ q)
    (i : ℕ) (hi : i ≤ 5) :
    Covers (9*q+8*v+i-3) (12*(v:ℤ)) := by
  let s := 8*q+8*v+i-3
  have right : Covers s (12*(v:ℤ)+12*q) := by
    have si : s+3 = 8*q+8*v+i := by unfold s; omega
    interval_cases i
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(4) by omega]
      exact Nine0.labels s (by omega) (by omega)
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(3) by omega]
      exact Nine1.labels s (by omega) (by omega)
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(1) by omega]
      exact Nine2.labels s (by omega) (by omega)
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(0) by omega]
      exact Nine3.labels s (by omega) (by omega)
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(-2) by omega]
      exact Nine4.labels s (by omega) (by omega)
    · rw [show 12*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(-3) by omega]
      exact Nine5.labels s (by omega) (by omega)
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+s = 9*q+8*v+i-3 by unfold s; omega] at h

/-- Use nine first for digits 0 through 38. Reverse the order for 39 through 44. -/
theorem fortyFive {q v : ℕ} (base : Covers q (12*(v:ℤ))) (hq : 6 ≤ q)
    (d : ℕ) (hd : d < 45) :
    Covers (45*q+44*v+d-15) (12*(v:ℤ)) := by
  by_cases first : d ≤ 38
  · let i := min 5 (d/5)
    have a := nine base hq i (by unfold i; omega)
    have b := strongFive a (m := 4*v) (by omega) (by omega) (by omega) (d-5*i)
      (by unfold i; omega)
    rwa [show 5*(9*q+8*v+i-3)+4*v+(d-5*i) = 45*q+44*v+d-15 by unfold i; omega] at b
  · have a := strongFive base (m := 4*v) hq (by omega) (by omega) 3 (by decide)
    have b := nine a (by omega) (d-39) (by omega)
    rwa [show 9*(5*q+4*v+3)+8*v+(d-39)-3 = 45*q+44*v+d-15 by omega] at b

theorem fourthWindow (v : ℕ) (ht : 54 ≤ 12*v)
    (p : ℕ) (hp : Triple p) (h q : ℕ)
    (lo : (60*v+11)*(45^h*p) ≤ 12*q+12*v+14)
    (hi : 12*q+12*v < (60*v+148)*(45^h*p)+8) :
    6 ≤ q ∧ Covers q (12*(v:ℤ)) := by
  induction h generalizing q with
  | zero =>
    simp only [pow_zero,one_mul] at lo hi
    obtain ⟨j,r,f,rfl⟩ := hp
    have b := packetWindow (4*v) (3*v) (by omega) (by omega) (by omega) r f j q
      (by rw [show 20*(3*v)=60*v by omega]; omega)
      (by rw [show 20*(3*v)=60*v by omega]; omega)
    rwa [show 4*((↑(3*v):ℤ))=12*v by omega] at b
  | succ h ih =>
    rw [show (60*v+11)*(45^(h+1)*p) = 45*((60*v+11)*(45^h*p)) by ring] at lo
    rw [show (60*v+148)*(45^(h+1)*p) = 45*((60*v+148)*(45^h*p)) by ring] at hi
    have pos : 0 < 45^h*p := Nat.mul_pos (Nat.pow_pos (by decide)) hp.pos
    have enough := Nat.le_mul_of_pos_right (60*v+11) pos
    let x := q+15-44*v
    obtain ⟨size,base⟩ := ih (x/45) (by unfold x; omega) (by unfold x; omega)
    have r := fortyFive base size (x%45) (by omega)
    rw [show 45*(x/45)+44*v+x%45-15=q by unfold x; omega] at r
    exact ⟨by unfold x at size; omega,r⟩

def Quad (P : ℕ) : Prop := ∃ h p, Triple p ∧ P = 45^h*p

lemma Quad.pos {P} (a : Quad P) : 0 < P := by
  obtain ⟨h,p,f,rfl⟩ := a
  exact Nat.mul_pos (Nat.pow_pos (by decide)) f.pos

theorem quadBlock (k P : ℕ) (fp : Quad P) (hk : 6*P ≤ k)
    (a : ℤ) (v : ℕ) (ht : endStart (k*2) a = 12*(v:ℤ))
    (l : tip (k*k) P ≤ 12*v+26) (u : 12*v ≤ tip (k*k) P) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have pos := fp.pos
  have size := room pos hk
  have sq := Nat.mul_le_mul hk hk
  have pp := Nat.mul_le_mul_left P (show 1 ≤ P by omega)
  obtain ⟨low,high⟩ := division pos (show 11*P ≤ 12*(k*k) by nlinarith)
  have d : 5*P-1+1 = 5*P := by omega
  have e := congrArg (fun x => x*(12*v)) d
  have left := Nat.mul_le_mul_left (5*P-1) u
  have right := Nat.mul_le_mul_left (5*P-1) (show tip (k*k) P+1 ≤ 12*v+27 by omega)
  have lo : (60*v+11)*P ≤ 12*(k*k)+12*v+14 := by nlinarith
  have hi : 12*(k*k)+12*v < (60*v+148)*P+8 := by nlinarith
  rw [folded,ht]
  apply assemble
  obtain ⟨h,p,hp,rfl⟩ := fp
  exact (fourthWindow v (by omega) p hp h (k*k) lo hi).2

private lemma noThree {p} (f : Triple p) : Nat.Coprime 3 p := by
  obtain ⟨h,q,g,rfl⟩ := f
  apply ((by decide : Nat.Coprime 3 175).pow_right h).mul_right
  induction g with
  | one => decide
  | five _ ih => exact (by decide : Nat.Coprime 3 5).mul_right ih
  | big _ ih => exact (by decide : Nat.Coprime 3 13).mul_right ih

private lemma differentG {i j p s : ℕ} (h : i < j) (f : Triple p) :
    45^i*p ≠ 45^j*s := by
  intro e
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ,Nat.mul_assoc,Nat.mul_assoc] at e
  have d := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 45)) e
  have div : 3 ∣ p := by rw [d]; exact ⟨15*45^n*s,by ring⟩
  have bad := (noThree f).eq_one_of_dvd div
  omega
private lemma triple (h i j : ℕ) : Triple (175^h*(13^i*5^j)) := by
  refine ⟨h,_,?_,rfl⟩
  have f (n : ℕ) : Factor (13^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .big ih
  have g (n : ℕ) : Factor (5^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .five ih
  exact (f _).times (g _)

lemma quadUnique {m h i j n g a b : ℕ}
    (e : 45^m*(175^h*(13^i*5^j)) = 45^n*(175^g*(13^a*5^b))) :
    m = n ∧ h = g ∧ i = a ∧ j = b := by
  have same : m = n := by
    rcases lt_trichotomy m n with l|l|l
    · exact False.elim (differentG l (triple _ _ _) e)
    · exact l
    · exact False.elim (differentG l (triple _ _ _) e.symm)
  subst n
  exact ⟨rfl,tripleUnique (Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 45)) e)⟩

private def dozen (k p : ℕ) (d : Fin 2) : ℕ := tip (k*k) p / 12 - d.val

lemma fourthCount {α : Type} (k : ℕ) (P : α → ℕ) (injP : Function.Injective P)
    (fp : ∀ i, Quad (P i)) (sz : ∀ i, 6*P i ≤ k) :
    ∃ t : α × Fin 2 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have size (i : α) : 80 ≤ tip (k*k) (P i) := by
    have ps := (fp i).pos
    have w := room ps (sz i)
    omega
  refine ⟨fun x => 12*(dozen k (P x.1) x.2 : ℤ), ?_, ?_⟩
  · rintro ⟨i,d⟩ ⟨j,e⟩ eq
    change 12*(dozen k (P i) d : ℤ) = 12*(dozen k (P j) e : ℤ) at eq
    unfold dozen at eq
    have hi := size i
    have hj := size j
    rcases lt_trichotomy (P i) (P j) with h|h|h
    · have gap := separated (fp i).pos h (sz j)
      omega
    · have ij := injP h
      subst j
      have de : d = e := Fin.ext (by omega)
      subst e
      rfl
    · have gap := separated (fp j).pos h (sz i)
      omega
  · rintro ⟨i,d⟩
    have hi := size i
    change 54 ≤ 12*(dozen k (P i) d : ℤ) ∧ _
    constructor
    · unfold dozen; omega
    intro a h
    exact quadBlock k _ (fp i) (sz i) a (dozen k (P i) d) h
      (by unfold dozen; omega) (by unfold dozen; omega)

theorem quadruples (k M H I J : ℕ) (hk : 6*(45^M*(175^H*(13^I*5^J))) ≤ k) :
    ∃ t : (Fin (M+1) × Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 2 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply fourthCount k (fun x => 45^x.1.val*(175^x.2.1.val*(13^x.2.2.1.val*5^x.2.2.2.val)))
  · rintro ⟨m,h,i,j⟩ ⟨n,g,a,b⟩ eq
    obtain ⟨z,u,v,w⟩ := quadUnique eq
    exact Prod.ext (Fin.ext z) (Prod.ext (Fin.ext u) (Prod.ext (Fin.ext v) (Fin.ext w)))
  · exact fun x => ⟨_,_,triple _ _ _,rfl⟩
  · intro x
    exact le_trans (Nat.mul_le_mul_left 6 (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega))
      (Nat.pow_le_pow_right (by decide) (by omega)))))) hk

theorem signedQuadruples (k M H I J : ℕ) (hk : 6*(45^M*(175^H*(13^I*5^J))) ≤ k) :
    ∃ a : ((Fin (M+1) × Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 2) × Bool → ℤ, Function.Injective a ∧
      ∀ x, IsLeast (fixedSupport (k*2) (a x)) (6*k^2) := by
  obtain ⟨t,inj,good⟩ := quadruples k M H I J hk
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
