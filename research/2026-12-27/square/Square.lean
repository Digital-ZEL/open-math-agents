import Mathlib.Data.Nat.Sqrt
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- OEIS A326823, proposed by Sudharsan Rajendiran.
The iterate is the unstopped map, as in the catalog statement. -/
namespace NextSquare
open Function

def f (k : ℕ) : ℕ :=
  if k % 2 = 0 then k / 2 else k + (Nat.sqrt k + 1) ^ 2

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

lemma even_root_drop (x : ℕ) (ho : x % 2 = 1) (hq : Nat.sqrt x % 2 = 0) :
    ∃ i : ℕ, 0 < f^[i] x ∧ f^[i] x < x := by
  have h : x < (Nat.sqrt x + 1)^2 := Nat.lt_succ_sqrt' x
  obtain ⟨v,u,hu,e⟩ := splitGap ((Nat.sqrt x+1)^2-x) (by omega)
  have hd := first_drop x ho hq v u hu (by omega)
  exact ⟨_,hd.2.1,hd.2.2.1⟩

end NextSquare
