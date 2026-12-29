import QuarterMinusFour
import QuarterNine
import SmallStart
import Growth65

namespace NumberCube.Half.Growth.Direct

/-- Fourteen consecutive choices. Thirteen suffice for digit expansion. -/
theorem thirteen {q : ℕ} {t : ℤ} (base : Covers q t) (hq : 4 ≤ q) (ht : 0 < t)
    (j : ℕ) (hj : j ≤ 13) : Covers (13*q+t.toNat+j-9) t := by
  let p := 12*q+t.toNat+j-9
  have right : Covers p (t+12*q) := by
    have e : t+12*(q:ℤ) = 1*(p:ℤ)+(9-j) := by unfold p; omega
    rw [e]
    by_cases low : j = 0
    · simpa [low] using coverQuarterNine p (by unfold p; omega)
    by_cases top : j = 13
    · simpa [top] using coverQuarterMinusFour p (by unfold p; omega)
    by_cases h : j ≤ 6
    · exact QuarterHigh.labels p _ (by unfold p; omega) (by omega) (by omega)
    · exact QuarterLow.labels p _ (by unfold p; omega) (by omega) (by omega)
  have a := Chains.joinCovers _ _ _ base right
  rwa [show q+p = 13*q+t.toNat+j-9 by unfold p; omega] at a

-- Adapt the density argument to independent multipliers 5 and 13.
inductive Factor : ℕ → Prop where
  | one : Factor 1
  | five {p} : Factor p → Factor (5*p)
  | big {p} : Factor p → Factor (13*p)

lemma Factor.pos {p} (h : Factor p) : 0 < p := by induction h <;> omega

lemma Factor.times {p q} (a : Factor p) (b : Factor q) : Factor (p*q) := by
  induction a with
  | one => simpa using b
  | five _ ih => rw [Nat.mul_assoc]; exact .five ih
  | big _ ih => rw [Nat.mul_assoc]; exact .big ih

private lemma norm (i D : ℕ) (hd : 0 < D) (hi : 13^i ≤ D) :
    ∃ j : ℕ, D ≤ 13^i * 5^j ∧ 13^i * 5^j < 5*D := by
  have h : ∃ j : ℕ, D ≤ 13^i * 5^j := by
    refine ⟨D, ?_⟩
    have e : D < 5^D := lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_left (by decide) _)
    exact le_trans e.le (Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide)))
  refine ⟨Nat.find h, Nat.find_spec h, ?_⟩
  cases e : Nat.find h with
  | zero => simp; omega
  | succ a =>
    have b : ¬ D ≤ 13^i * 5^a := Nat.find_min h (by omega)
    rw [Nat.pow_succ,← Nat.mul_assoc]
    omega

private lemma unequal {i j : ℕ} (h : i < j) (a b : ℕ) :
    13^i * 5^a ≠ 13^j * 5^b := by
  intro e
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ, Nat.mul_assoc, Nat.mul_assoc] at e
  have d := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 13)) e
  have div : 13 ∣ 5^a := by rw [d]; exact ⟨13^n*5^b,by ring⟩
  have bad := ((by decide : Nat.Coprime 13 5).pow_right a).eq_one_of_dvd div
  omega

theorem close (L : ℕ) (hl : 0 < L) :
    ∃ a b, Factor a ∧ Factor b ∧ a < b ∧ L*b ≤ (L+1)*a ∧ a ≤ 5*13^(4*L) := by
  let D := 13^(4*L)
  have hd : 0 < D := Nat.pow_pos (by decide)
  have e (i : Fin (4*L+1)) := norm i.val D hd
      (Nat.pow_le_pow_right (by decide) (by omega))
  choose j hj using e
  let v := fun i : Fin (4*L+1) => 13^i.val*5^(j i)
  have facts (i : Fin (4*L+1)) : D ≤ v i ∧ v i < 5*D := hj i
  have fac (i : Fin (4*L+1)) : Factor (v i) := by
    have f (n : ℕ) : Factor (13^n) := by
      induction n with
      | zero => exact .one
      | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .big ih
    have g (n : ℕ) : Factor (5^n) := by
      induction n with
      | zero => exact .one
      | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .five ih
    exact (f _).times (g _)
  let bin : Fin (4*L+1) → Fin (4*L) := fun i => ⟨(L*v i-L*D) / D, by
    apply (Nat.div_lt_iff_lt_mul hd).mpr
    have h := Nat.mul_lt_mul_of_pos_left (facts i).2 hl
    have hlower := Nat.mul_le_mul_left L (facts i).1
    rw [show 4*L*D = L*(5*D)-L*D by rw [show L*(5*D) = 4*L*D+L*D by ring]; omega]; omega⟩
  have no : ¬Function.Injective bin := by
    intro f
    have h := Fintype.card_le_of_injective bin f
    simp at h
  unfold Function.Injective at no
  push Not at no
  obtain ⟨i,k,eq,ne⟩ := no
  have diff : v i ≠ v k := by
    rcases lt_or_gt_of_ne (show i.val ≠ k.val from fun h => ne (Fin.ext h)) with h|h
    · exact unequal h _ _
    · exact Ne.symm (unequal h _ _)
  have near (x y) (he : bin x = bin y) : L*v y ≤ (L+1)*v x := by
    have same : (L*v y-L*D) / D = (L*v x-L*D) / D := congrArg Fin.val he.symm
    have top := Nat.lt_mul_div_succ (L*v y-L*D) hd
    rw [same,Nat.mul_add,Nat.mul_one] at top
    have h := Nat.mul_div_le (L*v x-L*D) D
    have h' := (facts x).1
    have h0 := Nat.mul_le_mul_left L h'
    rw [Nat.add_mul,Nat.one_mul]
    omega
  rcases lt_or_gt_of_ne diff with h|h
  · exact ⟨_,_,fac i,fac k,h,near i k eq,(facts i).2.le⟩
  · exact ⟨_,_,fac k,fac i,h,near k i eq.symm,(facts k).2.le⟩

private theorem stretch (a b : ℕ) (ha : 0 < a) (h : a < b) :
    5*a^(4*a) ≤ b^(4*a) := by
  have aux (n : ℕ) : (a+n)*a^n ≤ a*b^n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.pow_succ,Nat.pow_succ,← Nat.mul_assoc a (b^n)]
      calc
        _ = ((a+n+1)*a)*a^n := by ring
        _ ≤ ((a+n)*b)*a^n := by
          apply Nat.mul_le_mul_right
          have k := Nat.mul_le_mul_left (a+n) (show a+1 ≤ b by omega)
          rw [Nat.mul_add,Nat.mul_one] at k
          rw [Nat.add_mul (a+n) 1,Nat.one_mul]
          omega
        _ = (a+n)*a^n*b := by ring
        _ ≤ _ := Nat.mul_le_mul_right b ih
  apply Nat.le_of_mul_le_mul_left _ ha
  rw [← Nat.mul_assoc,show a*5 = a+4*a by omega]
  exact aux _

private theorem block (L a b : ℕ) (fa : Factor a) (fb : Factor b)
    (h : a < b) (gap : L*b ≤ (L+1)*a) (n c : ℕ) (hc : Factor c) (x : ℕ)
    (lo : L*c*a^n ≤ x) (hi : x < (L+1)*c*b^n) :
    ∃ p, Factor p ∧ L*p ≤ x ∧ x < (L+1)*p := by
  induction n generalizing c with
  | zero => exact ⟨c,hc,by simpa using lo,by simpa using hi⟩
  | succ n ih =>
    by_cases cut : x < (L+1)*(c*a)*b^n
    · apply ih (c*a) (hc.times fa) _ cut
      convert lo using 1
      rw [Nat.pow_succ]; ring
    · apply ih (c*b) (hc.times fb)
      · calc
          _ = L*b*(c*a^n) := by ring
          _ ≤ (L+1)*a*(c*a^n) := Nat.mul_le_mul_right _ gap
          _ ≤ (L+1)*a*(c*b^n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h.le n))
          _ = (L+1)*(c*a)*b^n := by ring
          _ ≤ x := Nat.le_of_not_gt cut
      · convert hi using 1
        rw [Nat.pow_succ]; ring


def ceilingFactor (L : ℕ) : ℕ := 5*13^(4*L)
def threshold (L : ℕ) : ℕ := L*(ceilingFactor L)^(4*ceilingFactor L)
def scale (T : ℕ) : ℕ := max 15 ((15*((T+2)/3)+26)/24)
def bound (T : ℕ) : ℕ := 24*threshold (scale T)

theorem dense (L : ℕ) (hl : 0 < L) (x : ℕ) (hx : threshold L ≤ x) :
    ∃ p, Factor p ∧ L*p ≤ x ∧ x < (L+1)*p := by
  obtain ⟨a,b,fa,fb,h,gap,cap⟩ := close L hl
  let n := 4*a
  let N := L*a^n
  have hp : 0 < N := Nat.mul_pos hl (Nat.pow_pos fa.pos)
  have stretch' := Nat.mul_le_mul_left L (stretch a b fa.pos h)
  have large : 5*N ≤ (L+1)*b^n := by
    calc
      _ = L*(5*a^n) := by unfold N; ring
      _ ≤ L*b^n := stretch'
      _ ≤ _ := Nat.mul_le_mul_right _ (by omega)
  have hn : N ≤ threshold L := by
    apply Nat.mul_le_mul_left
    exact le_trans (Nat.pow_le_pow_right fa.pos (Nat.mul_le_mul_left 4 cap))
      (Nat.pow_le_pow_left cap _)
  suffices all : ∀ y : ℕ, N ≤ y → ∃ p, Factor p ∧ L*p ≤ y ∧ y < (L+1)*p from
    all x (le_trans hn hx)
  clear hx x
  intro x
  induction x using Nat.strong_induction_on with
  | h x ih =>
    intro lo
    by_cases small : x < 5*N
    · exact block L a b fa fb h gap n 1 .one x (by simpa [N] using lo)
        (by simpa using lt_of_lt_of_le small large)
    obtain ⟨p,f,l,u⟩ := ih (x/5) (by omega) (by omega)
    refine ⟨5*p,.five f,?_,?_⟩
    · rw [show L*(5*p) = 5*(L*p) by ring]; omega
    · rw [show (L+1)*(5*p) = 5*((L+1)*p) by ring]; omega


-- X = 12*q+t. The rounding error in a five step lies in [0,56],
-- and in a thirteen step with j in [1,13] it lies in [-96,48].
private lemma window (m : ℕ) (t : ℤ) (ht : 7 ≤ t)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (W L : ℕ) (lower : 12*(max 6 m)+t.toNat+3 ≤ W*L)
    (upper : W*(L+1)+8 ≤ 12*(m+5)+t.toNat)
    (p : ℕ) (hp : Factor p) (q : ℕ)
    (lo : W*L*p ≤ 12*q+t.toNat+14) (hi : 12*q+t.toNat < W*(L+1)*p+8) :
    6 ≤ q ∧ Covers q t := by
  induction hp generalizing q with
  | one =>
    simp only [Nat.mul_one] at lo hi
    exact ⟨by omega,labelings15 q t (by omega) (by omega) (by omega)⟩
  | @five p f ih =>
    rw [show W*L*(5*p) = 5*(W*L*p) by ring] at lo
    rw [show W*(L+1)*(5*p) = 5*(W*(L+1)*p) by ring] at hi
    have size := Nat.le_mul_of_pos_right (W*L) f.pos
    let b := (q-m)/5
    obtain ⟨hb,base⟩ := ih b (by unfold b; omega) (by unfold b; omega)
    have next := Growth.five base (by omega) l u ((q-m)%5) (by omega)
    rw [show 5*b+m+(q-m)%5 = q by unfold b; omega] at next
    exact ⟨by unfold b at hb; omega,next⟩
  | @big p f ih =>
    rw [show W*L*(13*p) = 13*(W*L*p) by ring] at lo
    rw [show W*(L+1)*(13*p) = 13*(W*(L+1)*p) by ring] at hi
    have size := Nat.le_mul_of_pos_right (W*L) f.pos
    let x := q+8-t.toNat
    have lx : W*L*p ≤ 12*(x/13)+t.toNat+14 := by unfold x; omega
    have ux : 12*(x/13)+t.toNat < W*(L+1)*p+8 := by unfold x; omega
    obtain ⟨hb,base⟩ := ih (x/13) lx ux
    have next := thirteen base (by omega) (by omega) (x%13+1) (by omega)
    rw [show 13*(x/13)+t.toNat+(x%13+1)-9 = q by unfold x; omega] at next
    exact ⟨by unfold x at hb; omega,next⟩

lemma monoThreshold : Monotone threshold := by
  intro a b h
  have hf : ceilingFactor a ≤ ceilingFactor b :=
    Nat.mul_le_mul_left 5 (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left 4 h))
  have hp : 0 < ceilingFactor b := Nat.mul_pos (by decide) (Nat.pow_pos (by decide))
  exact Nat.mul_le_mul h (le_trans (Nat.pow_le_pow_left hf _)
    (Nat.pow_le_pow_right hp (Nat.mul_le_mul_left 4 hf)))

/-- One explicit bound works simultaneously for every positive start up
    to T and for the reflected intervals. The finite tables are unnecessary. -/
theorem uniform (T k : ℕ) (a t : ℤ) (positive : 0 < t) (limit : t ≤ T)
    (hk : 3 ≤ k) (large : bound T ≤ 12*(k*k)) (start : endStart (k*2) a = t) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases small : t ≤ 6
  · have size := Nat.mul_le_mul hk hk
    exact scaled_SmallStart k (k*k) 0 a t (by omega) (by simp) positive small (by simpa using start)
  let m := (t.toNat+2)/3

  have widths : ∃ W L : ℕ, 1 ≤ W ∧ W ≤ 24 ∧ 0 < L ∧ L ≤ scale T ∧
      12*(max 6 m)+t.toNat+3 ≤ W*L ∧ W*(L+1)+8 ≤ 12*(m+5)+t.toNat := by
    unfold scale
    by_cases h : m < 6
    · refine ⟨6,(72+t.toNat+8)/6,?_⟩
      unfold m at *
      omega
    · refine ⟨24,(12*m+t.toNat+26)/24,?_⟩
      unfold m at *
      omega
  obtain ⟨W,L,pw,bw,pl,bl,lower,upper⟩ := widths
  let X := 12*(k*k)+t.toNat
  have ok : threshold L ≤ X/W := by
    apply (Nat.le_div_iff_mul_le pw).mpr
    rw [Nat.mul_comm]
    exact le_trans (Nat.mul_le_mul bw (monoThreshold bl)) (le_trans large (by unfold X; omega))
  obtain ⟨p,hp,lo,hi⟩ := dense L pl (X/W) ok
  have low := (Nat.le_div_iff_mul_le pw).mp lo
  have high := (Nat.div_lt_iff_lt_mul pw).mp hi
  rw [show L*p*W = W*L*p by ring] at low
  rw [show (L+1)*p*W = W*(L+1)*p by ring] at high
  rw [folded,start]
  apply assemble
  exact (window m t (by omega) (by unfold m; omega) (by unfold m; omega)
    W L lower upper p hp (k*k) (by unfold X at low; omega) (by unfold X at high; omega)).2

end NumberCube.Half.Growth.Direct
