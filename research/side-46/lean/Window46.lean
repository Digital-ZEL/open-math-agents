import HalfFifteen
import Band46At1572
import Band46At1588
import Band46At1589
import Band46At1590
import Band46At1591
import Band46At1592
import Band46At1593
import Band46At1594
import Band46At1595
import Band46At1596
import Band46At1597
import Band46At1598
import Band46At1599
import Band46At1600
import Band46At1601
import Band46At1602

namespace NumberCube

/-- Join the long cycle, the uniform fifteen-start theorem and the first two higher bands. -/
theorem window46 (a : ℤ) (lo : 1572 ≤ endStart 46 a) (hi : endStart 46 a ≤ 1602) :
    IsLeast (fixedSupport 46 a)
      (if endStart 46 a ≤ 1587 then 3174 else if endStart 46 a ≤ 1601 then 3175 else 3176) := by
  by_cases mid : 1573 ≤ endStart 46 a ∧ endStart 46 a ≤ 1587
  · rw [if_pos mid.2]
    exact Half.minimum15 23 a (by decide) (by norm_num; exact mid.1) (by norm_num; exact mid.2)
  have h : endStart 46 a ∈ ([1572, 1588, 1589, 1590, 1591, 1592, 1593, 1594, 1595, 1596, 1597, 1598, 1599, 1600, 1601, 1602] : List ℤ) := by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    omega
  rw [folded 46 a]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h1572 | h1588 | h1589 | h1590 | h1591 | h1592 | h1593 | h1594 | h1595 | h1596 | h1597 | h1598 | h1599 | h1600 | h1601 | h1602
  · rw [h1572]
    exact Band46At1572.sharp
  · rw [h1588]
    exact Band46At1588.sharp
  · rw [h1589]
    exact Band46At1589.sharp
  · rw [h1590]
    exact Band46At1590.sharp
  · rw [h1591]
    exact Band46At1591.sharp
  · rw [h1592]
    exact Band46At1592.sharp
  · rw [h1593]
    exact Band46At1593.sharp
  · rw [h1594]
    exact Band46At1594.sharp
  · rw [h1595]
    exact Band46At1595.sharp
  · rw [h1596]
    exact Band46At1596.sharp
  · rw [h1597]
    exact Band46At1597.sharp
  · rw [h1598]
    exact Band46At1598.sharp
  · rw [h1599]
    exact Band46At1599.sharp
  · rw [h1600]
    exact Band46At1600.sharp
  · rw [h1601]
    exact Band46At1601.sharp
  · rw [h1602]
    exact Band46At1602.sharp

theorem side46_start1572 : IsLeast (fixedSupport 46 1572) 3174 :=
  window46 1572 (by decide) (by decide)

end NumberCube
