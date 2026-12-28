import Band40Part1
import Band40Part2
import Band40Part3
import Band40Part4
import Band40Part5
import Band40Part6
import Band40Part7
import Band40Part8

namespace NumberCube

theorem window40 (a : ℤ) (lo : 1214 ≤ endStart 40 a) (hi : endStart 40 a ≤ 1228) :
    IsLeast (fixedSupport 40 a)
      (if endStart 40 a = 1214 then 2401 else if endStart 40 a = 1228 then 2403 else 2402) := by
  have base : IsLeast (fixedSupport 40 a) (correctedFloor 40 a) := by
    by_cases h1 : endStart 40 a ≤ 1215
    · apply Band40Part1.sharp
      simp only [Band40Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 40 a ≤ 1217
    · apply Band40Part2.sharp
      simp only [Band40Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 40 a ≤ 1219
    · apply Band40Part3.sharp
      simp only [Band40Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 40 a ≤ 1221
    · apply Band40Part4.sharp
      simp only [Band40Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 40 a ≤ 1223
    · apply Band40Part5.sharp
      simp only [Band40Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h6 : endStart 40 a ≤ 1225
    · apply Band40Part6.sharp
      simp only [Band40Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h7 : endStart 40 a ≤ 1227
    · apply Band40Part7.sharp
      simp only [Band40Part7.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band40Part8.sharp
    simp only [Band40Part8.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 40 a =
      (if endStart 40 a = 1214 then 2401 else if endStart 40 a = 1228 then 2403 else 2402) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side40_start1215 : IsLeast (fixedSupport 40 1215) 2402 :=
  window40 1215 (by decide) (by decide)

end NumberCube
