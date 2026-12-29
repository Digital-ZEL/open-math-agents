import Windows
import Seed39
import Seed40
import Seed41
import Seven0
import Seven2
import Seven4
import Seven6
import Seven8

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

private lemma seven {q v : ℕ} (base : Covers q (4*(v:ℤ))) (hq : 6 ≤ q)
    (i : ℕ) (hi : i ≤ 4) :
    Covers (7*q+2*v+i-2) (4*(v:ℤ)) := by
  let s := 6*q+2*v+i-2
  have right : Covers s (4*(v:ℤ)+12*q) := by
    have si : s+2 = 6*q+2*v+i := by unfold s; omega
    interval_cases i
    · rw [show 4*(v:ℤ)+12*q = 2*(s:ℤ)+4 by unfold s; omega]
      exact Seven8.labels s (by unfold s; omega) (by unfold s; omega)
    · rw [show 4*(v:ℤ)+12*q = 2*(s:ℤ)+2 by unfold s; omega]
      exact Seven6.labels s (by unfold s; omega) (by unfold s; omega)
    · rw [show 4*(v:ℤ)+12*q = 2*(s:ℤ)+0 by unfold s; omega]
      exact Seven4.labels s (by unfold s; omega) (by unfold s; omega)
    · rw [show 4*(v:ℤ)+12*q = 2*(s:ℤ)+(-2) by unfold s; omega]
      exact Seven2.labels s (by unfold s; omega) (by unfold s; omega)
    · rw [show 4*(v:ℤ)+12*q = 2*(s:ℤ)+(-4) by unfold s; omega]
      exact Seven0.labels s (by unfold s; omega) (by unfold s; omega)
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+s = 7*q+2*v+i-2 by unfold s; omega] at h

/-- Two full fourteen-digit steps fill the gaps in the five-digit step of seven. -/
theorem packet {q m v : ℕ} (base : Covers q (4*(v:ℤ))) (hq : 6 ≤ q)
    (l : 3*(m:ℤ)-2 ≤ 4*v) (u : 4*(v:ℤ) ≤ 3*m) (d : ℕ) (hd : d < 175) :
    Covers (175*q+50*v+6*m+d-50) (4*(v:ℤ)) := by
  let i := min 4 (d/25)
  let j := min 13 ((d-25*i)/5)
  let z := d-25*i-5*j
  have h : 25*i+5*j+z=d ∧ z ≤ 13 := by unfold z j i; omega
  have next := seven base hq i (by unfold i; omega)
  have more := strongFive next (by omega) l u j (by unfold j; omega)
  have last := strongFive more (by omega) l u z h.2
  rwa [show 5*(5*(7*q+2*v+i-2)+m+j)+m+z = 175*q+50*v+6*m+d-50 by omega] at last

theorem packetWindow (m v : ℕ) (ht : 54 ≤ 4*v)
    (l : 3*m ≤ 4*v+2) (u : 4*v ≤ 3*m)
    (p : ℕ) (hp : Factor p) (h q : ℕ)
    (lo : (20*v+11)*(175^h*p) ≤ 12*q+4*v+14)
    (hi : 12*q+4*v < (20*v+148)*(175^h*p)+8) :
    6 ≤ q ∧ Covers q (4*(v:ℤ)) := by
  induction h generalizing q with
  | zero =>
    simp only [pow_zero,one_mul] at lo hi
    have e : 5*(4*(v:ℤ)).toNat = 20*v := by omega
    exact wideWindow m _ (by omega) (by omega) (by omega) p hp q (by rw [e]; omega) (by rw [e]; omega)
  | succ h ih =>
    rw [show (20*v+11)*(175^(h+1)*p) = 175*((20*v+11)*(175^h*p)) by ring] at lo
    rw [show (20*v+148)*(175^(h+1)*p) = 175*((20*v+148)*(175^h*p)) by ring] at hi
    have pos : 0 < 175^h*p := Nat.mul_pos (Nat.pow_pos (by decide)) hp.pos
    have enough := Nat.le_mul_of_pos_right (20*v+11) pos
    let x := q+50-50*v-6*m
    obtain ⟨size,base⟩ := ih (x/175) (by unfold x; omega) (by unfold x; omega)
    have r := packet base size (m := m) (by omega) (by omega) (x%175) (by omega)
    rw [show 175*(x/175)+50*v+6*m+x%175-50=q by unfold x; omega] at r
    exact ⟨by unfold x at size; omega,r⟩

/-- A product of the three factors, with any number of packets of 175. -/
def Triple (P : ℕ) : Prop := ∃ h p, Factor p ∧ P = 175^h*p

lemma Triple.pos {P} (a : Triple P) : 0 < P := by
  obtain ⟨h,p,f,rfl⟩ := a
  exact Nat.mul_pos (Nat.pow_pos (by decide)) f.pos

theorem tripleBlock (k P : ℕ) (fp : Triple P) (hk : 6*P ≤ k)
    (a : ℤ) (v : ℕ) (ht : endStart (k*2) a = 4*(v:ℤ))
    (l : tip (k*k) P ≤ 4*v+26) (u : 4*v ≤ tip (k*k) P) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have pos := fp.pos
  have size := room pos hk
  have sq := Nat.mul_le_mul hk hk
  have pp := Nat.mul_le_mul_left P (show 1 ≤ P by omega)
  obtain ⟨low,high⟩ := division pos (show 11*P ≤ 12*(k*k) by nlinarith)
  have d : 5*P-1+1 = 5*P := by omega
  have e := congrArg (fun x => x*(4*v)) d
  have left := Nat.mul_le_mul_left (5*P-1) u
  have right := Nat.mul_le_mul_left (5*P-1) (show tip (k*k) P+1 ≤ 4*v+27 by omega)
  have lo : (20*v+11)*P ≤ 12*(k*k)+4*v+14 := by nlinarith
  have hi : 12*(k*k)+4*v < (20*v+148)*P+8 := by nlinarith
  rw [folded,ht]
  apply assemble
  obtain ⟨h,p,hp,rfl⟩ := fp
  exact (packetWindow ((4*v+2)/3) v (by omega) (by omega) (by omega)
    p hp h (k*k) lo hi).2

private lemma noSeven {p} (f : Factor p) : Nat.Coprime 7 p := by
  induction f with
  | one => decide
  | five _ ih => exact (by decide : Nat.Coprime 7 5).mul_right ih
  | big _ ih => exact (by decide : Nat.Coprime 7 13).mul_right ih

private lemma differentH {i j p s : ℕ} (h : i < j) (f : Factor p) :
    175^i*p ≠ 175^j*s := by
  intro e
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ,Nat.mul_assoc,Nat.mul_assoc] at e
  have d := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 175)) e
  have div : 7 ∣ p := by rw [d]; exact ⟨25*175^n*s,by ring⟩
  have bad := (noSeven f).eq_one_of_dvd div
  omega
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

lemma tripleUnique {h i j g a b : ℕ}
    (e : 175^h*(13^i*5^j) = 175^g*(13^a*5^b)) :
    h = g ∧ i = a ∧ j = b := by
  have same : h = g := by
    rcases lt_trichotomy h g with l|l|l
    · exact False.elim (differentH l (factors _ _) e)
    · exact l
    · exact False.elim (differentH l (factors _ _) e.symm)
  subst g
  exact ⟨rfl,uniqueFactor (Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 175)) e)⟩

private def multiple (k p : ℕ) (d : Fin 6) : ℕ := tip (k*k) p / 4 - d.val

lemma packetCount {α : Type} (k : ℕ) (P : α → ℕ) (injP : Function.Injective P)
    (fp : ∀ i, Triple (P i)) (sz : ∀ i, 6*P i ≤ k) :
    ∃ t : α × Fin 6 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have size (i : α) : 80 ≤ tip (k*k) (P i) := by
    have ps := (fp i).pos
    have w := room ps (sz i)
    omega
  refine ⟨fun x => 4*(multiple k (P x.1) x.2 : ℤ), ?_, ?_⟩
  · rintro ⟨i,d⟩ ⟨j,e⟩ eq
    change 4*(multiple k (P i) d : ℤ) = 4*(multiple k (P j) e : ℤ) at eq
    unfold multiple at eq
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
    change 54 ≤ 4*(multiple k (P i) d : ℤ) ∧ _
    constructor
    · unfold multiple; omega
    intro a h
    exact tripleBlock k _ (fp i) (sz i) a (multiple k (P i) d) h
      (by unfold multiple; omega) (by unfold multiple; omega)

theorem triples (k H I J : ℕ) (hk : 6*(175^H*(13^I*5^J)) ≤ k) :
    ∃ t : (Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 6 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply packetCount k (fun x => 175^x.1.val*(13^x.2.1.val*5^x.2.2.val))
  · rintro ⟨h,i,j⟩ ⟨g,a,b⟩ eq
    obtain ⟨u,v,w⟩ := tripleUnique eq
    exact Prod.ext (Fin.ext u) (Prod.ext (Fin.ext v) (Fin.ext w))
  · exact fun x => ⟨_,_,factors _ _,rfl⟩
  · intro x
    exact le_trans (Nat.mul_le_mul_left 6 (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega))
      (Nat.pow_le_pow_right (by decide) (by omega))))) hk

theorem signedTriples (k H I J : ℕ) (hk : 6*(175^H*(13^I*5^J)) ≤ k) :
    ∃ a : ((Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 6) × Bool → ℤ, Function.Injective a ∧
      ∀ x, IsLeast (fixedSupport (k*2) (a x)) (6*k^2) := by
  obtain ⟨t,inj,good⟩ := triples k H I J hk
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
