import Band27Part1
import Band27Part2
import Band27Part3
import Band27Part4

namespace NumberCube

theorem window27 (a : ℤ) (lo : 553 ≤ endStart 27 a) (hi : endStart 27 a ≤ 568) :
    IsLeast (fixedSupport 27 a)
      (if endStart 27 a = 553 then 1094 else if endStart 27 a = 568 then 1096 else 1095) := by
  have base : IsLeast (fixedSupport 27 a) (correctedFloor 27 a) := by
    by_cases h1 : endStart 27 a ≤ 556
    · apply Band27Part1.sharp
      simp only [Band27Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 27 a ≤ 560
    · apply Band27Part2.sharp
      simp only [Band27Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 27 a ≤ 564
    · apply Band27Part3.sharp
      simp only [Band27Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band27Part4.sharp
    simp only [Band27Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 27 a =
      (if endStart 27 a = 553 then 1094 else if endStart 27 a = 568 then 1096 else 1095) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem start554 : IsLeast (fixedSupport 27 554) 1095 :=
  window27 554 (by decide) (by decide)

end NumberCube
