import Band43Part1
import Band43Part2
import Band43Part3
import Band43Part4
import Band43Part5
import Band43Part6
import Band43Part7
import Band43Part8

namespace NumberCube

theorem window43 (a : ℤ) (lo : 1393 ≤ endStart 43 a) (hi : endStart 43 a ≤ 1408) :
    IsLeast (fixedSupport 43 a)
      (if endStart 43 a = 1393 then 2774 else if endStart 43 a = 1408 then 2776 else 2775) := by
  have base : IsLeast (fixedSupport 43 a) (correctedFloor 43 a) := by
    by_cases h1 : endStart 43 a ≤ 1394
    · apply Band43Part1.sharp
      simp only [Band43Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 43 a ≤ 1396
    · apply Band43Part2.sharp
      simp only [Band43Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 43 a ≤ 1398
    · apply Band43Part3.sharp
      simp only [Band43Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 43 a ≤ 1400
    · apply Band43Part4.sharp
      simp only [Band43Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 43 a ≤ 1402
    · apply Band43Part5.sharp
      simp only [Band43Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h6 : endStart 43 a ≤ 1404
    · apply Band43Part6.sharp
      simp only [Band43Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h7 : endStart 43 a ≤ 1406
    · apply Band43Part7.sharp
      simp only [Band43Part7.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band43Part8.sharp
    simp only [Band43Part8.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 43 a =
      (if endStart 43 a = 1393 then 2774 else if endStart 43 a = 1408 then 2776 else 2775) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side43_start1394 : IsLeast (fixedSupport 43 1394) 2775 :=
  window43 1394 (by decide) (by decide)

end NumberCube
