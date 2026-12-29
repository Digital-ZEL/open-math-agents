import HalfFifteen
namespace NumberCube.Half.Growth

inductive Factor : ℕ → Prop where
  | one : Factor 1
  | five {p} : Factor p → Factor (5*p)
  | big {p} : Factor p → Factor (65*p)

lemma Factor.pos {p} (h : Factor p) : 0 < p := by induction h <;> omega

lemma Factor.times {p q} (a : Factor p) (b : Factor q) : Factor (p*q) := by
  induction a with
  | one => simpa using b
  | five _ ih => rw [Nat.mul_assoc]; exact .five ih
  | big _ ih => rw [Nat.mul_assoc]; exact .big ih

private lemma norm (i D : ℕ) (hd : 0 < D) (hi : 65^i ≤ D) :
    ∃ j : ℕ, D ≤ 65^i * 5^j ∧ 65^i * 5^j < 5*D := by
  have h : ∃ j : ℕ, D ≤ 65^i * 5^j := by
    refine ⟨D, ?_⟩
    have e : D < 5^D := lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_left (by decide) _)
    exact le_trans e.le (Nat.le_mul_of_pos_left _ (Nat.pow_pos (by decide)))
  refine ⟨Nat.find h, Nat.find_spec h, ?_⟩
  cases e : Nat.find h with
  | zero => simp; omega
  | succ a =>
    have b : ¬ D ≤ 65^i * 5^a := Nat.find_min h (by omega)
    rw [Nat.pow_succ,← Nat.mul_assoc]
    omega

private lemma unequal {i j : ℕ} (h : i < j) (a b : ℕ) :
    65^i * 5^a ≠ 65^j * 5^b := by
  intro e
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ, Nat.mul_assoc, Nat.mul_assoc] at e
  have d := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 65)) e
  have div : 13 ∣ 5^a := by rw [d]; exact ⟨5*65^n*5^b,by ring⟩
  have bad := ((by decide : Nat.Coprime 13 5).pow_right a).eq_one_of_dvd div
  omega

theorem close (L : ℕ) (hl : 0 < L) :
    ∃ a b, Factor a ∧ Factor b ∧ a < b ∧ L*b ≤ (L+1)*a := by
  let D := 65^(5*L)
  have hd : 0 < D := Nat.pow_pos (by decide)
  have e (i : Fin (5*L+1)) := norm i.val D hd
      (Nat.pow_le_pow_right (by decide) (by omega))
  choose j hj using e
  let v := fun i : Fin (5*L+1) => 65^i.val*5^(j i)
  have facts (i : Fin (5*L+1)) : D ≤ v i ∧ v i < 5*D := hj i
  have fac (i : Fin (5*L+1)) : Factor (v i) := by
    have f (n : ℕ) : Factor (65^n) := by
      induction n with
      | zero => exact .one
      | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .big ih
    have g (n : ℕ) : Factor (5^n) := by
      induction n with
      | zero => exact .one
      | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .five ih
    exact (f _).times (g _)
  let bin : Fin (5*L+1) → Fin (5*L) := fun i => ⟨L*v i / D, by
    apply (Nat.div_lt_iff_lt_mul hd).mpr
    have h := Nat.mul_lt_mul_of_pos_left (facts i).2 hl
    rw [show 5*L*D = L*(5*D) by ring]; exact h⟩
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
    have same : L*v y / D = L*v x / D := congrArg Fin.val he.symm
    have top := Nat.lt_mul_div_succ (L*v y) hd
    rw [same,Nat.mul_add,Nat.mul_one] at top
    have h := Nat.mul_div_le (L*v x) D
    have h' := (facts x).1
    rw [Nat.add_mul,Nat.one_mul]
    omega
  rcases lt_or_gt_of_ne diff with h|h
  · exact ⟨_,_,fac i,fac k,h,near i k eq⟩
  · exact ⟨_,_,fac k,fac i,h,near k i eq.symm⟩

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

theorem dense (L : ℕ) (hl : 0 < L) :
    ∃ N, ∀ x : ℕ, N ≤ x → ∃ p, Factor p ∧ L*p ≤ x ∧ x < (L+1)*p := by
  obtain ⟨a,b,fa,fb,h,gap⟩ := close L hl
  let n := 4*a
  let N := L*a^n
  have hp : 0 < N := Nat.mul_pos hl (Nat.pow_pos fa.pos)
  have stretch' := Nat.mul_le_mul_left L (stretch a b fa.pos h)
  have large : 5*N ≤ (L+1)*b^n := by
    calc
      _ = L*(5*a^n) := by unfold N; ring
      _ ≤ L*b^n := stretch'
      _ ≤ _ := Nat.mul_le_mul_right _ (by omega)
  refine ⟨N, ?_⟩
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

end NumberCube.Half.Growth
