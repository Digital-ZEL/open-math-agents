import Span6
import Span7
import Span8
import Span9
import Odd

namespace NumberCube
theorem seven_all (a : ℤ) : IsLeast (fixedSupport 7 a) (Span7.cost a) := by
  obtain ⟨up,low⟩ := Span7.complete a
  refine ⟨up,fun s hs => ?_⟩
  have lb := low s hs
  unfold Span7.cost
  split
  · rename_i eq
    have h : s ≠ 74 := by
      rintro rfl
      rw [folded,eq] at hs
      exact OddEdge.exclusion 7 69 44 (by decide) (by decide) (by decide) hs
    norm_num [Span7.base,eq] at lb
    omega
  exact lb

theorem nine_all (a : ℤ) : IsLeast (fixedSupport 9 a) (Span9.cost a) := by
  obtain ⟨up,low⟩ := Span9.complete a
  refine ⟨up,fun s hs => ?_⟩
  have lb := low s hs
  unfold Span9.cost
  split
  · rename_i eq
    have h : s ≠ 122 := by
      rintro rfl
      rw [folded,eq] at hs
      exact OddEdge.exclusion 9 117 68 (by decide) (by decide) (by decide) hs
    norm_num [Span9.base,eq] at lb
    omega
  exact lb

/-- Exact support for every prescribed integer start at sides six through nine. -/
theorem orders (a : ℤ) :
    IsLeast (fixedSupport 6 a) (max 54 (60 - allowance 6 a)) ∧
    IsLeast (fixedSupport 7 a) (Span7.cost a) ∧
    IsLeast (fixedSupport 8 a) (max 96 (107 - allowance 8 a)) ∧
    IsLeast (fixedSupport 9 a) (Span9.cost a) :=
  ⟨Span6.complete a,seven_all a,Span8.complete a,nine_all a⟩
end NumberCube
