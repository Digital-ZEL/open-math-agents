import Band39Part1
import Band39Part2
import Band39Part3
import Band39Part4
import Band39Part5
import Band39Part6
import Band39Part7
import Band39Part8

namespace NumberCube

theorem window39 (a : ℤ) (lo : 1147 ≤ endStart 39 a) (hi : endStart 39 a ≤ 1162) :
    IsLeast (fixedSupport 39 a)
      (if endStart 39 a = 1147 then 2282 else if endStart 39 a = 1162 then 2284 else 2283) := by
  have base : IsLeast (fixedSupport 39 a) (correctedFloor 39 a) := by
    by_cases h1 : endStart 39 a ≤ 1148
    · apply Band39Part1.sharp
      simp only [Band39Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 39 a ≤ 1150
    · apply Band39Part2.sharp
      simp only [Band39Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 39 a ≤ 1152
    · apply Band39Part3.sharp
      simp only [Band39Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 39 a ≤ 1154
    · apply Band39Part4.sharp
      simp only [Band39Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 39 a ≤ 1156
    · apply Band39Part5.sharp
      simp only [Band39Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h6 : endStart 39 a ≤ 1158
    · apply Band39Part6.sharp
      simp only [Band39Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h7 : endStart 39 a ≤ 1160
    · apply Band39Part7.sharp
      simp only [Band39Part7.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band39Part8.sharp
    simp only [Band39Part8.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 39 a =
      (if endStart 39 a = 1147 then 2282 else if endStart 39 a = 1162 then 2284 else 2283) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side39_start1148 : IsLeast (fixedSupport 39 1148) 2283 :=
  window39 1148 (by decide) (by decide)

end NumberCube
