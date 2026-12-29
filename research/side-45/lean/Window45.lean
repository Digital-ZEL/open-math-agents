import Band45At1525
import Band45At1526
import Band45At1527
import Band45At1528
import Band45At1529
import Band45At1530
import Band45At1531
import Band45At1532
import Band45At1533
import Band45At1534
import Band45At1535
import Band45At1536
import Band45At1537
import Band45At1538
import Band45At1539
import Band45At1540

namespace NumberCube

theorem window45 (a : ℤ) (lo : 1525 ≤ endStart 45 a) (hi : endStart 45 a ≤ 1540) :
    IsLeast (fixedSupport 45 a)
      (if endStart 45 a = 1525 then 3038 else if endStart 45 a = 1540 then 3040 else 3039) := by
  have base : IsLeast (fixedSupport 45 a) (correctedFloor 45 a) := by
    have h : endStart 45 a ∈ ([1525, 1526, 1527, 1528, 1529, 1530, 1531, 1532, 1533, 1534, 1535, 1536, 1537, 1538, 1539, 1540] : List ℤ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have reflected : IsLeast (fixedSupport 45 (endStart 45 a)) (correctedFloor 45 (endStart 45 a)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h1525 | h1526 | h1527 | h1528 | h1529 | h1530 | h1531 | h1532 | h1533 | h1534 | h1535 | h1536 | h1537 | h1538 | h1539 | h1540
      · rw [h1525]
        exact Band45At1525.sharp
      · rw [h1526]
        exact Band45At1526.sharp
      · rw [h1527]
        exact Band45At1527.sharp
      · rw [h1528]
        exact Band45At1528.sharp
      · rw [h1529]
        exact Band45At1529.sharp
      · rw [h1530]
        exact Band45At1530.sharp
      · rw [h1531]
        exact Band45At1531.sharp
      · rw [h1532]
        exact Band45At1532.sharp
      · rw [h1533]
        exact Band45At1533.sharp
      · rw [h1534]
        exact Band45At1534.sharp
      · rw [h1535]
        exact Band45At1535.sharp
      · rw [h1536]
        exact Band45At1536.sharp
      · rw [h1537]
        exact Band45At1537.sharp
      · rw [h1538]
        exact Band45At1538.sharp
      · rw [h1539]
        exact Band45At1539.sharp
      · rw [h1540]
        exact Band45At1540.sharp
    rw [folded 45 a]
    have e : endStart 45 (endStart 45 a) = endStart 45 a := by
      unfold endStart
      omega
    unfold correctedFloor allowance at reflected ⊢
    rw [e] at reflected
    exact reflected
  have val : correctedFloor 45 a =
      (if endStart 45 a = 1525 then 3038 else if endStart 45 a = 1540 then 3040 else 3039) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side45_start1526 : IsLeast (fixedSupport 45 1526) 3039 :=
  window45 1526 (by decide) (by decide)

end NumberCube
