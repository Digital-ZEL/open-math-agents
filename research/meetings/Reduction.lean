import Square

/- Reduce convergence to the case of two consecutive odd integer square roots.
Order the bands by increasing integer square root, but search within a band
in descending order. A rise in the same band is therefore progress. -/
namespace NextSquare
open Function

def Ends (x : ℕ) : Prop := ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11

lemma before {x : ℕ} (i : ℕ) (h : Ends (f^[i] x)) : Ends x := by
  obtain ⟨j,hj⟩ := h
  exact ⟨j+i,by rwa [iterate_add_apply]⟩

-- Even numbers or even roots in this band or the next lead to a lower band.
lemma rescue (q : ℕ) (hq : 5 ≤ q) (x : ℕ)
    (hx : 0 < x) (hb : x < (q+2)^2)
    (he : x % 2 = 0 ∨ Nat.sqrt x % 2 = 0) :
    ∃ i : ℕ, 0 < f^[i] x ∧ f^[i] x < q^2 := by
  have hqq : (q+2)^2 < 2*q^2 := by nlinarith [Nat.mul_le_mul_left q hq]
  by_cases h : x % 2 = 0
  · refine ⟨1, ?_⟩
    simp only [iterate_one, f, if_pos h]
    omega
  have hq' := he.resolve_left h
  have hl : x < (Nat.sqrt x + 1)^2 := Nat.lt_succ_sqrt' x
  obtain ⟨v,u,hu,e⟩ := splitGap ((Nat.sqrt x+1)^2-x) (by omega)
  have hd := first_drop x (by omega) hq' v u hu (by omega)
  refine ⟨_,hd.2.1,?_⟩
  rw [hd.1]
  have ht : (Nat.sqrt x+1)^2 ≤ (q+2)^2 :=
    Nat.pow_le_pow_left (Nat.sqrt_lt'.mpr hb) 2
  omega

-- The first drop from y lands strictly above x, at most one band higher.
lemma rebound (x q : ℕ) (hqx : Nat.sqrt x = q) (ho : x % 2 = 1)
    (hq : q % 2 = 1) (hr : Nat.sqrt (f x) % 2 = 0) :
    ∃ i : ℕ, x < f^[i] x ∧ f^[i] x < (q+2)^2 := by
  let y := f x
  have hxl : x < (q+1)^2 := by rw [← hqx]; exact Nat.lt_succ_sqrt' x
  have hy : y = x+(q+1)^2 := by
    dsimp [y]; rw [f, if_neg (by omega), hqx]
  have hyOdd : y % 2 = 1 := by
    have hm : (q+1)^2 % 2 = 0 := by rw [Nat.pow_mod, show (q+1)%2 = 0 by omega]
    omega
  let r := Nat.sqrt y
  have hr1 : r^2 ≤ y := Nat.sqrt_le' y
  have hr2 : y < (r+1)^2 := Nat.lt_succ_sqrt' y
  have hr3 : r < 2*(q+1) := by
    by_contra! h
    have hh := Nat.pow_le_pow_left h 2
    nlinarith
  have hr4 : (r+1)^2 < 2*(q+2)^2 := by nlinarith
  obtain ⟨v,u,hu,e⟩ := splitGap ((r+1)^2-y) (by omega)
  obtain ⟨eq,h⟩ := unwind r hr v u y hu hr1 (by omega)
  have hh := h (2*v) le_rfl
  rw [eq] at hh
  have ht := (first_drop y hyOdd hr v u hu (by change y+_ = (r+1)^2; omega)).1
  change f^[2*v+1] y = ((r+1)^2-u)/2 at ht
  have pb : (r+1)^2%2 = 1 := parity hr
  refine ⟨(2*v+1)+1, ?_⟩
  rw [iterate_succ_apply, ← show y = f x from rfl, ht]
  omega

lemma base (x : ℕ) (hx : 0 < x) (hb : x < 25) : Ends x := by
  have h : ∀ a : Fin 25, 0 < a.val → ∃ i : Fin 40,
      f^[i.val] a.val = 1 ∨ f^[i.val] a.val = 11 := by decide +kernel
  obtain ⟨i,hi⟩ := h ⟨x,hb⟩ hx
  exact ⟨_,hi⟩

-- It suffices to escape below the current band, or to rise by less than two bands.
theorem finish
    (step : ∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
        (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)) :
    ∀ x : ℕ, 1 ≤ x → Ends x := by
  suffices bands : ∀ q : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q → Ends x from
    fun x hx => bands _ x hx rfl
  intro q
  induction q using Nat.strong_induction_on with
  | h q lower =>
    by_cases small : q < 5
    · intro x hx e
      exact base x hx (Nat.sqrt_lt'.mp (show Nat.sqrt x < 5 by omega))
    have hq : 5 ≤ q := by omega
    have back (w : ℕ) (hw : 0 < w) (ht : w < q^2) : Ends w :=
      lower _ (Nat.sqrt_lt'.mpr ht) w hw rfl
    have free (w : ℕ) (hw : 0 < w) (ht : w < (q+2)^2)
        (he : w%2 = 0 ∨ Nat.sqrt w%2 = 0) : Ends w := by
      obtain ⟨i,h0,hl⟩ := rescue q hq w hw ht he
      exact before i (back _ h0 hl)
    suffices rev : ∀ d : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q →
        (q+1)^2 - x = d → Ends x from fun x hx e => rev _ x hx e rfl
    intro d
    induction d using Nat.strong_induction_on with
    | h d later =>
      intro x hx e ed
      have hu : x < (q+1)^2 := Nat.sqrt_lt'.mp (by omega)
      by_cases simple : x%2 = 0 ∨ Nat.sqrt x%2 = 0
      · exact free x hx (Nat.sqrt_lt'.mp (by omega)) simple
      have odd : x%2 = 1 := by omega
      have oq : q%2 = 1 := by omega
      have advance (w : ℕ) (hl : x < w) (ht : w < (q+2)^2) : Ends w := by
        have h1 := Nat.sqrt_le_sqrt hl.le
        have h2 := Nat.sqrt_lt'.mpr ht
        by_cases same : Nat.sqrt w = q
        · exact later ((q+1)^2 - w) (by omega) w (by omega) same rfl
        · exact free w (by omega) ht (Or.inr (by omega))
      by_cases hr : Nat.sqrt (f x)%2 = 0
      · obtain ⟨i,hl,ht⟩ := rebound x q e odd oq hr
        exact before i (advance _ hl ht)
      obtain ⟨i,hi⟩ := step x (by omega) odd (by omega) (by omega)
      rw [e] at hi
      apply before i
      rcases hi with ⟨h0,ht⟩|⟨hl,ht⟩
      · exact back _ h0 ht
      · exact advance _ hl ht

theorem reduction :
    (∀ x : ℕ, 1 ≤ x → ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11) ↔
    (∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
        (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)) := by
  constructor
  · intro h x hq ho _ _
    have hl := Nat.pow_le_pow_left hq 2
    obtain ⟨i,hi⟩ := h x (by omega)
    exact ⟨i,Or.inl (by omega)⟩
  · exact finish

end NextSquare
