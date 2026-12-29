import UniformStarts

namespace NumberCube.OddUpper

/-- The two constructions agree at the switch in all three odd residue
    classes. The extra odd cycle needs nine fewer vertices at the same j. -/
theorem oddJunction (f h : ℤ) (hf : 8 ≤ f) (hh : h=1 ∨ h=3 ∨ h=5) :
    let J := (h+2)*f+h/2
    let top := (if h=3 then 0 else 6) + 18*(3*f*(f-1)+f-1)
    (3*(6*f+h)^2-27) = 2*top+36*J ∧ 3*f ≤ J ∧ J ≤ 7*f+2 ∧ 3000 ≤ top := by
  rcases hh with rfl|rfl|rfl <;> dsimp only <;> refine ⟨?_, ?_, ?_, ?_⟩
  all_goals norm_num <;> first | ring1 | omega | nlinarith

end NumberCube.OddUpper
