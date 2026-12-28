import Band33Part1
import Band33Part2
import Band33Part3
import Band33Part4

namespace NumberCube

theorem window33 (a : ℤ) (lo : 823 ≤ endStart 33 a) (hi : endStart 33 a ≤ 838) :
    IsLeast (fixedSupport 33 a)
      (if endStart 33 a = 823 then 1634 else if endStart 33 a = 838 then 1636 else 1635) := by
  have base : IsLeast (fixedSupport 33 a) (correctedFloor 33 a) := by
    by_cases h1 : endStart 33 a ≤ 826
    · apply Band33Part1.sharp
      simp only [Band33Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 33 a ≤ 830
    · apply Band33Part2.sharp
      simp only [Band33Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 33 a ≤ 834
    · apply Band33Part3.sharp
      simp only [Band33Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band33Part4.sharp
    simp only [Band33Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 33 a =
      (if endStart 33 a = 823 then 1634 else if endStart 33 a = 838 then 1636 else 1635) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side33_start824 : IsLeast (fixedSupport 33 824) 1635 :=
  window33 824 (by decide) (by decide)

end NumberCube
