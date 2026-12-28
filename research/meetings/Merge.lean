import Landing

/- A326823. The unstopped map cycles through each terminal, so a successful
   orbit stays successful. Compare bounded prefixes in the square-band order. -/
namespace NextSquare
open Function

def earlier (x y : ℕ) : Prop :=
  (0 < y ∧ y < (Nat.sqrt x)^2) ∨ (x < y ∧ y < (Nat.sqrt x + 2)^2)

def meets (d x : ℕ) : Prop :=
  ∃ y i j : ℕ, earlier x y ∧ i ≤ d ∧ j ≤ d ∧ f^[i] x = f^[j] y

lemma onward {y : ℕ} (h : Ends y) (j : ℕ) : Ends (f^[j] y) := by
  induction j with
  | zero => exact h
  | succ j ih =>
    rw [iterate_succ_apply']
    obtain ⟨k,hk⟩ := ih
    cases k with
    | zero =>
      rw [iterate_zero_apply] at hk
      rcases hk with one | eleven
      · rw [one]; exact ⟨7, by decide +kernel⟩
      · rw [eleven]; exact ⟨16, by decide +kernel⟩
    | succ k =>
      rw [iterate_succ_apply] at hk
      exact ⟨k,hk⟩

/-- Only interrupted sources without an earlier orbit meeting in the selected
    prefix need an escape certificate. Each start can use a different budget. -/
theorem reduced_unmerged (budget : ℕ → ℕ) (pos : ∀ x, 1 ≤ budget x) :
    (∀ x : ℕ, 1 ≤ x → ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11) ↔
    (∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      (∀ m : ℕ, 0 < m → m < x → f m ≠ x) → Interrupted x →
      ¬ meets (budget x) x → ∃ i : ℕ, earlier x (f^[i] x)) := by
  constructor
  · intro done x hq ho _ _ _ _ _
    have hl := Nat.pow_le_pow_left hq 2
    obtain ⟨i,hi⟩ := done x (by omega)
    exact ⟨i,Or.inl (by omega)⟩
  intro step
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
      by_cases joint : meets (budget x) x
      · obtain ⟨y,i,j,hy,_,_,eq⟩ := joint
        unfold earlier at hy
        rw [e] at hy
        have ok : Ends y := by
          rcases hy with ⟨h0,ht⟩|⟨hl,ht⟩
          · exact back _ h0 ht
          · exact advance _ hl ht
        exact before i (eq.symm ▸ onward ok j : Ends (f^[i] x))
      have pred : ∀ m, 0 < m → m < x → f m ≠ x := by
        intro m hm hmx hf
        have h2 : 2*m < x := by
          have hu' : m < (Nat.sqrt m+1)^2 := Nat.lt_succ_sqrt' m
          rw [f] at hf
          split at hf <;> omega
        have hmax : (q+1)^2 < 2*q^2 := by nlinarith [Nat.mul_le_mul_left q hq]
        apply joint
        refine ⟨m,0,1,Or.inl ⟨hm,?_⟩,Nat.zero_le _,pos x,?_⟩
        · rw [e]; omega
        · exact hf.symm
      rcases split_run x ⟨odd,by omega⟩ (by omega) with hi | ⟨i,hi⟩
      · obtain ⟨i,hi'⟩ := step x (by omega) odd (by omega) (by omega) pred hi joint
        unfold earlier at hi'
        rw [e] at hi'
        apply before i
        rcases hi' with ⟨h0,ht⟩|⟨hl,ht⟩
        · exact back _ h0 ht
        · exact advance _ hl ht
      · rw [e] at hi
        exact before i (advance _ hi.1 hi.2)

end NextSquare
