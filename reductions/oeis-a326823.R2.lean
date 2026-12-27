import OMAStatements.S_oeis_a326823

-- A326823 (Sudharsan Rajendiran). Ascending square bands, descending starts inside each.
-- Odd upper-square descent and the predecessor filter also appear in PR 279899
-- by MacChan1203 (crediting PianothShaveck for the former).
-- H1 moves to a larger start in this band or an easy start in the adjacent band.
-- H2 is still open. Only odd starts with two successive odd roots and no
-- smaller one-step predecessor need the escape certificate.
namespace OMA.R_oeis_a326823_R2
open OMA.S_oeis_a326823 Function

def H1 : Prop := ∀ x q : ℕ, Nat.sqrt x = q → x % 2 = 1 → q % 2 = 1 →
    Nat.sqrt (f x) % 2 = 0 → ∃ i : ℕ, x < f^[i] x ∧ f^[i] x < (q+2)^2

def H2 : Prop := ∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
    Nat.sqrt (f x)%2 = 1 →
    (∀ m : ℕ, 0 < m → m < x → f m ≠ x) →
    ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
      (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)

lemma splitGap (d : ℕ) (h : 0 < d) :
    ∃ v u : ℕ, u % 2 = 1 ∧ d = 2^v * u := by
  induction d using Nat.strong_induction_on with
  | h d ih =>
    by_cases p : d % 2 = 1
    · exact ⟨0,d,p,by simp⟩
    obtain ⟨v,u,hu,e⟩ := ih (d/2) (by omega) (by omega)
    refine ⟨v+1,u,hu,?_⟩
    rw [pow_succ, Nat.mul_right_comm]
    omega

lemma parity {a : ℕ} (h : a % 2 = 0) : (a+1)^2 % 2 = 1 := by
  rw [Nat.pow_mod, show (a+1)%2 = 1 by omega]

-- Exactly v pairs of steps halve the gap down to its odd part.
lemma unwind (q : ℕ) (hq : q % 2 = 0) (v u x : ℕ)
    (hu : u % 2 = 1) (hx : q^2 ≤ x) (e : x + 2^v*u = (q+1)^2) :
    f^[2*v] x = (q+1)^2 - u ∧
    (∀ j, j ≤ 2*v → x ≤ f^[j] x) := by
  have hb := parity hq
  induction v generalizing x with
  | zero =>
    simp only [pow_zero, one_mul] at e
    simp only [Nat.mul_zero, iterate_zero_apply, Nat.le_zero, forall_eq, le_refl, and_true]
    omega
  | succ v ih =>
    rw [pow_succ, Nat.mul_right_comm] at e
    have hu' : 0 < 2^v*u := Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
    have hxy : x < (q+1)^2 := by omega
    have hs : Nat.sqrt x = q := (Nat.eq_sqrt'.mpr ⟨hx,hxy⟩).symm
    have hf : f x = x + (q+1)^2 := by
      rw [f,if_neg (by omega),hs]
    let y := (x + (q+1)^2)/2
    have hy : x ≤ y := by dsimp [y]; omega
    have ey : y + 2^v*u = (q+1)^2 := by dsimp [y]; omega
    have hff : f (f x) = y := by
      rw [hf,f,if_pos (by omega)]
    obtain ⟨eq,h⟩ := ih y (hx.trans hy) ey
    constructor
    · rw [show 2*(v+1) = (2*v).succ.succ by omega, iterate_succ_apply, iterate_succ_apply, hff]
      exact eq
    · intro j hj
      match j with
      | 0 => exact le_rfl
      | 1 => simp [hf]
      | j+2 =>
        rw [iterate_succ_apply, iterate_succ_apply, hff]
        exact hy.trans (h j (by omega))

/-- Exact first descent for an odd start whose integer square root is even. -/
theorem first_drop (x : ℕ) (ho : x % 2 = 1) (hq : Nat.sqrt x % 2 = 0)
    (v u : ℕ) (hu : u % 2 = 1)
    (e : x + 2^v*u = (Nat.sqrt x+1)^2) :
    f^[2*v+1] x = ((Nat.sqrt x+1)^2-u)/2 ∧
    0 < f^[2*v+1] x ∧ f^[2*v+1] x < x ∧
    ∀ j, j < 2*v+1 → x ≤ f^[j] x := by
  let q := Nat.sqrt x
  have hl : q^2 ≤ x := Nat.sqrt_le' x
  have hp : 0 < q := Nat.sqrt_pos.mpr (by omega)
  change q % 2 = 0 at hq
  have hb := parity hq
  have hq2 : q^2 % 2 = 0 := by rw [Nat.pow_mod,hq]
  have hxl : q^2 + 1 ≤ x := by omega
  have hs : 2 ≤ q := by omega
  have h4 : 4 ≤ x := by nlinarith
  have hupper : (q+1)^2 < 2*x := by nlinarith [Nat.mul_le_mul_left q hs]
  obtain ⟨eq,h⟩ := unwind q hq v u x hu hl e
  have h0 := h (2*v) le_rfl
  rw [eq] at h0
  rw [iterate_succ_apply',eq,f,if_pos (by omega)]
  refine ⟨rfl, ?_, ?_, fun j hj => h j (by omega)⟩ <;> omega

lemma before {x : ℕ} (i : ℕ) (h : (∃ j : ℕ, f^[j] (f^[i] x) = 1 ∨ f^[j] (f^[i] x) = 11)) : (∃ j : ℕ, f^[j] x = 1 ∨ f^[j] x = 11) := by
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

lemma base (x : ℕ) (hx : 0 < x) (hb : x < 25) : (∃ j : ℕ, f^[j] x = 1 ∨ f^[j] x = 11) := by
  have h : ∀ a : Fin 25, 0 < a.val → ∃ i : Fin 40,
      f^[i.val] a.val = 1 ∨ f^[i.val] a.val = 11 := by decide +kernel
  obtain ⟨i,hi⟩ := h ⟨x,hb⟩ hx
  exact ⟨_,hi⟩

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a326823.main := by
  intro rebound step
  suffices bands : ∀ q : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q → (∃ j : ℕ, f^[j] x = 1 ∨ f^[j] x = 11) from
    fun x hx => bands _ x hx rfl
  intro q
  induction q using Nat.strong_induction_on with
  | h q lower =>
    by_cases small : q < 5
    · intro x hx e
      exact base x hx (Nat.sqrt_lt'.mp (show Nat.sqrt x < 5 by omega))
    have hq : 5 ≤ q := by omega
    have back (w : ℕ) (hw : 0 < w) (ht : w < q^2) : (∃ j : ℕ, f^[j] w = 1 ∨ f^[j] w = 11) :=
      lower _ (Nat.sqrt_lt'.mpr ht) w hw rfl
    have free (w : ℕ) (hw : 0 < w) (ht : w < (q+2)^2)
        (he : w%2 = 0 ∨ Nat.sqrt w%2 = 0) : (∃ j : ℕ, f^[j] w = 1 ∨ f^[j] w = 11) := by
      obtain ⟨i,h0,hl⟩ := rescue q hq w hw ht he
      exact before i (back _ h0 hl)
    suffices rev : ∀ d : ℕ, ∀ x : ℕ, 0 < x → Nat.sqrt x = q →
        (q+1)^2 - x = d → (∃ j : ℕ, f^[j] x = 1 ∨ f^[j] x = 11) from fun x hx e => rev _ x hx e rfl
    intro d
    induction d using Nat.strong_induction_on with
    | h d later =>
      intro x hx e ed
      have hu : x < (q+1)^2 := Nat.sqrt_lt'.mp (by omega)
      by_cases simple : x%2 = 0 ∨ Nat.sqrt x%2 = 0
      · exact free x hx (Nat.sqrt_lt'.mp (by omega)) simple
      have odd : x%2 = 1 := by omega
      have oq : q%2 = 1 := by omega
      have advance (w : ℕ) (hl : x < w) (ht : w < (q+2)^2) : (∃ j : ℕ, f^[j] w = 1 ∨ f^[j] w = 11) := by
        have h1 := Nat.sqrt_le_sqrt hl.le
        have h2 := Nat.sqrt_lt'.mpr ht
        by_cases same : Nat.sqrt w = q
        · exact later ((q+1)^2 - w) (by omega) w (by omega) same rfl
        · exact free w (by omega) ht (Or.inr (by omega))
      by_cases hr : Nat.sqrt (f x)%2 = 0
      · obtain ⟨i,hl,ht⟩ := rebound x q e odd oq hr
        exact before i (advance _ hl ht)
      by_cases pred : ∀ m : ℕ, 0 < m → m < x → f m ≠ x
      · obtain ⟨i,hi⟩ := step x (by omega) odd (by omega) (by omega) pred
        rw [e] at hi
        apply before i
        rcases hi with ⟨h0,ht⟩|⟨hl,ht⟩
        · exact back _ h0 ht
        · exact advance _ hl ht
      push Not at pred
      obtain ⟨m,hm,hmx,hf⟩ := pred
      have h2 : 2*m < x := by
        have hu' : m < (Nat.sqrt m+1)^2 := Nat.lt_succ_sqrt' m
        rw [f] at hf
        split at hf <;> omega
      have hmax : (q+1)^2 < 2*q^2 := by nlinarith [Nat.mul_le_mul_left q hq]
      obtain ⟨i,hi⟩ := back m hm (by omega)
      cases i with
      | zero =>
        rw [iterate_zero_apply] at hi
        have h1 : f 1 = 5 := by decide +kernel
        have h11 : f 11 = 27 := by decide +kernel
        rcases hi with rfl|rfl
        · rw [h1] at hf
          have : Nat.sqrt 5 = 2 := by decide +kernel
          subst x
          omega
        · rw [h11] at hf
          subst x
          exact ⟨16, by decide +kernel⟩
      | succ i =>
        rw [iterate_succ_apply,hf] at hi
        exact ⟨i,hi⟩

end OMA.R_oeis_a326823_R2
