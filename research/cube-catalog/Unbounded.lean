import Direct13

namespace NumberCube.Half.OddProducts

/-- Each new factor is odd and coprime to the product so far. -/
def basis : ℕ → ℕ
  | 0 => 1
  | l+1 => basis l * (2*basis l+1)

lemma positive (l : ℕ) : 0 < basis l := by
  induction l with
  | zero => decide
  | succ l ih => rw [basis]; exact Nat.mul_pos ih (by omega)

lemma odd (l : ℕ) : basis l % 2 = 1 := by
  induction l with
  | zero => decide
  | succ l ih =>
    rw [basis,Nat.mul_mod,ih,show (2*basis l+1)%2 = 1 by omega]

lemma grows {l : ℕ} (h : 1 ≤ l) : 3 ≤ basis l := by
  cases l with
  | zero => omega
  | succ l =>
    rw [basis]
    have p := positive l
    have q := Nat.le_mul_of_pos_left (2*basis l+1) p
    omega

private lemma separate {b x y a j d : ℕ} (p : 0 < b) (div : x ∣ b^d)
    (lt : a < j) : (2*b+1)^a*x ≠ (2*b+1)^j*y := by
  intro e
  have cop : Nat.Coprime (2*b+1) b := by
    rw [show 2*b+1 = b+(b+1) by omega,Nat.coprime_self_add_left,
        Nat.coprime_self_add_left]
    simp
  have small := Nat.Coprime.of_dvd_right div (cop.pow_right d)
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ j by omega)
  rw [hn,Nat.pow_add,Nat.pow_succ,Nat.mul_assoc,Nat.mul_assoc] at e
  have eq := Nat.mul_left_cancel (Nat.pow_pos (by omega : 0 < 2*b+1)) e
  have dv : (2*b+1) ∣ x := by rw [eq]; exact ⟨(2*b+1)^n*y,by ring⟩
  have bad := small.eq_one_of_dvd dv
  omega

theorem widths (l d : ℕ) :
    ∃ f : Fin ((d+1)^l) → ℕ, Function.Injective f ∧ ∀ i, f i ∣ (basis l)^d := by
  induction l with
  | zero =>
    refine ⟨fun _ => 1,?_,fun _ => one_dvd _⟩
    intro i j _
    exact Fin.ext (by have a := i.isLt; have b := j.isLt; simp at a b; omega)
  | succ l ih =>
    obtain ⟨f,inj,dv⟩ := ih
    rw [Nat.pow_succ,basis,Nat.mul_pow]
    let g : Fin ((d+1)^l) × Fin (d+1) → ℕ :=
      fun p => (2*basis l+1)^p.2.val*f p.1
    have gi : Function.Injective g := by
      rintro ⟨x,a⟩ ⟨y,j⟩ h
      change (2*basis l+1)^a.val*f x = (2*basis l+1)^j.val*f y at h
      have eq : a = j := by
        rcases lt_trichotomy a.val j.val with z|z|z
        · exact False.elim (separate (positive l) (dv x) z h)
        · exact Fin.ext z
        · exact False.elim (separate (positive l) (dv y) z h.symm)
      subst j
      have same := Nat.mul_left_cancel (Nat.pow_pos (by omega : 0 < 2*basis l+1)) h
      exact Prod.ext (inj same) rfl
    refine ⟨g ∘ finProdFinEquiv.symm,gi.comp finProdFinEquiv.symm.injective,?_⟩
    intro i
    simp only [Function.comp_apply,g]
    rw [Nat.mul_comm]
    exact Nat.mul_dvd_mul (dv _) (Nat.pow_dvd_pow _ (by omega))

private lemma facts {N w : ℕ} (p : 0 < N) (o : N%2=1) (hw : w ∣ N) :
    w%2=1 ∧ w ≤ N ∧ ∃ r : ℕ, 6 ≤ r ∧ (3*N)*(3*N) = r*w := by
  have small := Nat.le_of_dvd p hw
  obtain ⟨a,h⟩ := hw
  have pos : 0 < a := by by_contra! e; simp [show a=0 by omega] at h; omega
  have oddw : w%2=1 := by
    rw [h,Nat.mul_mod] at o
    by_contra! hn
    rw [show w%2=0 by omega] at o
    simp at o
  refine ⟨oddw,small,9*N*a,?_,?_⟩
  · have size := Nat.mul_pos p pos
    nlinarith
  · rw [h]; ring

/-- For each fixed exponent l ≥ 1, an explicit infinite sequence of even
    sides has at least (d+1)^l positive optimal starts near the top. -/
theorem many (l d : ℕ) (hl : 1 ≤ l) :
    3 ≤ basis l ∧
    ∃ t : Fin ((d+1)^l) → ℤ, Function.Injective t ∧
      ∀ i, 3*((↑(3*(basis l)^d:ℕ)):ℤ)^2 - ((↑((basis l)^d):ℤ)-1)/2 ≤ t i ∧
        t i ≤ 3*((↑(3*(basis l)^d:ℕ)):ℤ)^2 ∧
        IsLeast (fixedSupport ((3*(basis l)^d)*2) (t i)) (6*(3*(basis l)^d)^2) := by
  let N := (basis l)^d
  have p : 0 < N := Nat.pow_pos (positive l)
  have o : N%2=1 := by unfold N; rw [Nat.pow_mod,odd,one_pow]; decide
  obtain ⟨f,inj,dv⟩ := widths l d
  let C : ℤ := 3*((↑(3*N:ℕ)):ℤ)^2
  refine ⟨grows hl,fun i => C-((f i:ℤ)-1)/2,?_,?_⟩
  · intro i j eq
    have u := (facts p o (dv i)).1
    have v := (facts p o (dv j)).1
    change C-((f i:ℤ)-1)/2 = C-((f j:ℤ)-1)/2 at eq
    apply inj
    omega
  intro i
  obtain ⟨oddw,small,r,size,e⟩ := facts p o (dv i)
  change C-((N:ℤ)-1)/2 ≤ C-((f i:ℤ)-1)/2 ∧ C-((f i:ℤ)-1)/2 ≤ C ∧ _
  refine ⟨by omega,by omega,?_⟩
  let h := f i/2
  have w : 2*h+1=f i := by unfold h; omega
  apply scaled_minimum15 (3*N) r h _ (3*r) size (by rw [w]; exact e) (by omega) (by omega)
  have hc : C = 3*(r:ℤ)*(f i) := by
    unfold C
    rw [pow_two,← Nat.cast_mul,e]
    push_cast
    ring
  have cpos : (f i:ℤ) ≤ C := by
    rw [hc]
    have a := mul_le_mul_of_nonneg_right (show (1:ℤ) ≤ 3*r by omega) (show 0 ≤ (f i:ℤ) by omega)
    linarith
  unfold endStart
  rw [max_eq_left (by nlinarith [sq_nonneg (↑(3*N*2:ℕ):ℤ),
    show 1 ≤ C-((f i:ℤ)-1)/2 by omega])]
  change C-((f i:ℤ)-1)/2 = _
  rw [hc,show ((f i:ℤ)-1)/2 = (h:ℤ) by omega,← w]
  push_cast
  ring

end NumberCube.Half.OddProducts
