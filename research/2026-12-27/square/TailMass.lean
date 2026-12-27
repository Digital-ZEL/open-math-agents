import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- The analytic tail in the density note. Only this series and its
normalization are formalized here. The passage from natural density to
these areas is a separate mathematical argument in DENSITY.md. -/
namespace NextSquare.Areas
open Filter Topology Finset

noncomputable def b (j : ℕ) : ℝ := 3 / ((-2 : ℝ)^j - 1)
noncomputable def F (t : ℝ) : ℝ := t + 1 / (t + 2) - 1 / 2
noncomputable def r : ℝ := -1/2

noncomputable def term (n : ℕ) : ℝ := r^(n+4) * (F (b (n+4)) - F (b (n+3)))
noncomputable def error (n : ℕ) : ℝ := r^(n+4) * (b (n+4) - b (n+3))

lemma large (j : ℕ) (hj : 3 ≤ j) : 8 ≤ |(-2:ℝ)^j| := by
  rw [abs_pow]
  calc
    8 = |(-2:ℝ)|^3 := by norm_num
    _ ≤ _ := pow_le_pow_right₀ (by norm_num) hj

lemma small (j : ℕ) (hj : 3 ≤ j) : |b j| ≤ 1 := by
  have h := abs_sub_abs_le_abs_sub ((-2:ℝ)^j) 1
  rw [abs_one] at h
  have p := large j hj
  rw [b,abs_div,div_le_iff₀ (by linarith),one_mul]
  norm_num
  linarith

lemma eval (j : ℕ) (hj : 3 ≤ j) : F (b j) = b j - r * b (j+1) := by
  have h := large j hj
  have a : (-2:ℝ)^j - 1 ≠ 0 := by
    intro e
    rw [sub_eq_zero.mp e,abs_one] at h
    norm_num at h
  have c : 2 * (-2:ℝ)^j + 1 ≠ 0 := by
    intro e
    rw [show (-2:ℝ)^j = -1/2 by linarith] at h
    norm_num at h
  let m := (-2:ℝ)^j
  have hm : 3/(m-1)+2 = (2*m+1)/(m-1) := by
    change m-1 ≠ 0 at a
    field_simp
    ring
  unfold F b r
  rw [pow_succ]
  change m-1 ≠ 0 at a
  change 2*m+1 ≠ 0 at c
  rw [hm, show m * -2 - 1 = -(2*m+1) by ring,div_neg,div_div_eq_mul_div]
  field_simp
  ring

lemma step (n : ℕ) : term n = error n - error (n+1) := by
  unfold term error
  rw [eval (n+4) (by omega),eval (n+3) (by omega)]
  rw [show n+1+4 = n+4+1 by omega, pow_succ r (n+4)]
  ring

lemma partial_sum (N : ℕ) : ∑ n ∈ range N, term n = 1/30 - error N := by
  simp_rw [step]
  rw [sum_range_sub']
  have : error 0 = 1/30 := by norm_num [error,b,r]
  rw [this]

lemma tendsto_error : Tendsto error atTop (𝓝 0) := by
  have bound : ∀ n : ℕ, |error n| ≤ (1/2:ℝ)^n * 2 := by
    intro n
    have h : |b (n+4) - b (n+3)| ≤ 2 := by
      have he := abs_sub_le (b (n+4)) 0 (b (n+3))
      simp only [sub_zero,zero_sub,abs_neg] at he
      linarith [small (n+4) (by omega),small (n+3) (by omega)]
    rw [error,abs_mul,abs_pow,pow_add,show |r| = 1/2 by norm_num [r]]
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (by linarith) (pow_nonneg (by norm_num) _)
  have tend : Tendsto (fun n : ℕ => (1/2:ℝ)^n * 2) atTop (𝓝 0) := by
    have h := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1/2:ℝ)) (by norm_num) (by norm_num)
    simpa only [zero_mul] using h.mul_const 2
  have negt : Tendsto (fun n : ℕ => -((1/2:ℝ)^n * 2)) atTop (𝓝 0) := by
    simpa only [neg_zero] using tend.neg
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le negt tend
    (fun n => (abs_le.mp (bound n)).1) (fun n => (abs_le.mp (bound n)).2)

theorem tail_mass : Tendsto (fun N => ∑ n ∈ range N, term n) atTop (𝓝 (1/30)) := by
  simp_rw [partial_sum]
  have hl := (tendsto_const_nhds (x := (1/30:ℝ)) (f := atTop (α := ℕ))).sub tendsto_error
  simpa only [sub_zero] using hl

/-- Normalized mass after subtracting the completed landings.
The input areas are calculated geometrically in the accompanying note. -/
theorem residual_mass (a : ℝ) (ha : 0 < a) :
    Tendsto (fun N : ℕ =>
      ((a + 1/2)/2 + (a - 1/6)/4 + (2*a - 29/15)/8 +
        ∑ n ∈ range N, term n)/(16*a)) atTop (𝓝 (1/16)) := by
  have h := ((tendsto_const_nhds (x := (a + 1/2)/2 + (a - 1/6)/4 + (2*a - 29/15)/8)
    (f := atTop (α := ℕ))).add tail_mass).div_const (16*a)
  have he : ((a + 1/2)/2 + (a - 1/6)/4 + (2*a - 29/15)/8 + 1/30)/(16*a) = 1/16 := by
    field_simp
    ring
  rwa [he] at h

end NextSquare.Areas
