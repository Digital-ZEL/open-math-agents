import Band41Part1
import Band41Part2
import Band41Part3
import Band41Part4
import Band41Part5
import Band41Part6
import Band41Part7
import Band41Part8

namespace NumberCube

theorem window41 (a : ℤ) (lo : 1267 ≤ endStart 41 a) (hi : endStart 41 a ≤ 1282) :
    IsLeast (fixedSupport 41 a)
      (if endStart 41 a = 1267 then 2522 else if endStart 41 a = 1282 then 2524 else 2523) := by
  have base : IsLeast (fixedSupport 41 a) (correctedFloor 41 a) := by
    by_cases h1 : endStart 41 a ≤ 1268
    · apply Band41Part1.sharp
      simp only [Band41Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 41 a ≤ 1270
    · apply Band41Part2.sharp
      simp only [Band41Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 41 a ≤ 1272
    · apply Band41Part3.sharp
      simp only [Band41Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 41 a ≤ 1274
    · apply Band41Part4.sharp
      simp only [Band41Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 41 a ≤ 1276
    · apply Band41Part5.sharp
      simp only [Band41Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h6 : endStart 41 a ≤ 1278
    · apply Band41Part6.sharp
      simp only [Band41Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h7 : endStart 41 a ≤ 1280
    · apply Band41Part7.sharp
      simp only [Band41Part7.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band41Part8.sharp
    simp only [Band41Part8.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 41 a =
      (if endStart 41 a = 1267 then 2522 else if endStart 41 a = 1282 then 2524 else 2523) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side41_start1268 : IsLeast (fixedSupport 41 1268) 2523 :=
  window41 1268 (by decide) (by decide)

end NumberCube
