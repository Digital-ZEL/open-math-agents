import Mathlib
namespace SparseHalf
/-- Normalized star weights, including a dispersed neighborhood. -/
theorem starBudget (s e p x y z gain : ℝ)
    (nn : 0 ≤ z) (ny : 0 ≤ y) (total : x+y+z = 1) (product : p=x*y)
    (edges : 4*e ≤ 1) (mass : s ≤ 1 - 4*e + 2*p)
    (base : 52*gain ≥ 285*p)
    (strategy : 13*gain ≥ 72*p ∨
       (s ≤ x^2 + 7/10*y^2 + z^2 ∧ e ≤ p + z*y + z^2/2)) :
    3*s + 13*e - gain ≤ 3 + 19/52 := by
  have delta : (x-y)^2 + 4*p = (1-z)^2 := by rw [show 1-z=x+y by linarith, product]; ring
  have pp : p ≤ 1/4 := by
    by_cases h : x < 0
    · nlinarith [mul_nonpos_of_nonpos_of_nonneg h.le ny]
    have hz : z ≤ 1 := by linarith
    nlinarith [sq_nonneg (x-y)]
  rcases strategy with good | ⟨diag,cross⟩
  · linarith
  by_cases h : p ≤ 22/100
  · linarith
  have hx : 0 ≤ x := by
    by_contra! neg
    nlinarith [mul_nonpos_of_nonpos_of_nonneg neg.le ny]
  have hz : z ≤ 62/1000 := by
    by_contra! big
    have h1 : z ≤ 1 := by linarith
    nlinarith [sq_nonneg (x-y), mul_nonneg (sub_nonneg.mpr big.le) (show 0 ≤ 2-62/1000-z by linarith)]
  have zsq : z^2 ≤ (62/1000:ℝ)^2 := by nlinarith only [nn,hz]
  have spread : 2*z*(y-x) + 2*z^2 + 1/100 ≤ 3/10*y^2 := by
    by_cases hy : y ≤ x
    · have yl : 32/100 ≤ y := by
        by_contra! low
        nlinarith [mul_nonneg nn ny, congrArg (fun v : ℝ => v*y) total,
          mul_nonneg (sub_nonneg.mpr low.le) (show 0 ≤ 1-32/100-y by linarith)]
      nlinarith only [yl,zsq,mul_nonpos_of_nonneg_of_nonpos nn (sub_nonpos.mpr hy)]
    · have yl : 46/100 ≤ y := by linarith
      have diff : y-x ≤ 35/100 := by
        by_contra! big
        nlinarith only [delta,h,nn,hz,big]
      nlinarith only [yl, hz, zsq, mul_le_mul_of_nonneg_left diff nn]
  have improved : s ≤ 1 - 4*e + 2*p - 1/100 := by
    nlinarith only [spread, diag, cross, product, congrArg (fun v : ℝ => v^2) total]
  linarith
end SparseHalf
