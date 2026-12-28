import Band34Part1
import Band34Part2
import Band34Part3
import Band34Part4

namespace NumberCube

theorem window34 (a : ℤ) (lo : 1097 ≤ endStart 34 a) (hi : endStart 34 a ≤ 1111) :
    IsLeast (fixedSupport 34 a)
      (if endStart 34 a = 1097 then 1751 else if endStart 34 a = 1111 then 1753 else 1752) := by
  have base : IsLeast (fixedSupport 34 a) (correctedFloor 34 a) := by
    by_cases h1 : endStart 34 a ≤ 1100
    · apply Band34Part1.sharp
      simp only [Band34Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 34 a ≤ 1104
    · apply Band34Part2.sharp
      simp only [Band34Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 34 a ≤ 1108
    · apply Band34Part3.sharp
      simp only [Band34Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band34Part4.sharp
    simp only [Band34Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 34 a =
      (if endStart 34 a = 1097 then 1751 else if endStart 34 a = 1111 then 1753 else 1752) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side34_start1100 : IsLeast (fixedSupport 34 1100) 1752 :=
  window34 1100 (by decide) (by decide)

end NumberCube
