import HalfFifteen
import Band48At1710
import Band48At1711
import Band48At1712
import Band48At1713
import Band48At1729
import Band48At1730
import Band48At1731
import Band48At1732
import Band48At1733
import Band48At1734
import Band48At1735
import Band48At1736
import Band48At1737
import Band48At1738
import Band48At1739
import Band48At1740
import Band48At1741
import Band48At1742
import Band48At1743
import Band48At1744
import Band48At1745
import Band48At1746
import Band48At1747
import Band48At1748
import Band48At1749
import Band48At1750
import Band48At1751
import Band48At1752
import Band48At1753
import Band48At1754
import Band48At1755
import Band48At1756

namespace NumberCube

/-- The last nineteen low starts, two complete higher bands and the next jump. -/
theorem window48 (a : ℤ) (lo : 1710 ≤ endStart 48 a) (hi : endStart 48 a ≤ 1756) :
    IsLeast (fixedSupport 48 a)
      (if endStart 48 a ≤ 1728 then 3456 else if endStart 48 a ≤ 1742 then 3457
       else if endStart 48 a ≤ 1755 then 3458 else 3459) := by
  by_cases mid : 1714 ≤ endStart 48 a ∧ endStart 48 a ≤ 1728
  · rw [if_pos mid.2]
    exact Half.minimum15 24 a (by decide) (by norm_num; exact mid.1) (by norm_num; exact mid.2)
  have h : endStart 48 a ∈ ([1710, 1711, 1712, 1713, 1729, 1730, 1731, 1732, 1733, 1734, 1735, 1736, 1737, 1738, 1739, 1740, 1741, 1742, 1743, 1744, 1745, 1746, 1747, 1748, 1749, 1750, 1751, 1752, 1753, 1754, 1755, 1756] : List ℤ) := by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    omega
  rw [folded 48 a]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h1710 | h1711 | h1712 | h1713 | h1729 | h1730 | h1731 | h1732 | h1733 | h1734 | h1735 | h1736 | h1737 | h1738 | h1739 | h1740 | h1741 | h1742 | h1743 | h1744 | h1745 | h1746 | h1747 | h1748 | h1749 | h1750 | h1751 | h1752 | h1753 | h1754 | h1755 | h1756
  · rw [h1710]
    exact Band48At1710.sharp
  · rw [h1711]
    exact Band48At1711.sharp
  · rw [h1712]
    exact Band48At1712.sharp
  · rw [h1713]
    exact Band48At1713.sharp
  · rw [h1729]
    exact Band48At1729.sharp
  · rw [h1730]
    exact Band48At1730.sharp
  · rw [h1731]
    exact Band48At1731.sharp
  · rw [h1732]
    exact Band48At1732.sharp
  · rw [h1733]
    exact Band48At1733.sharp
  · rw [h1734]
    exact Band48At1734.sharp
  · rw [h1735]
    exact Band48At1735.sharp
  · rw [h1736]
    exact Band48At1736.sharp
  · rw [h1737]
    exact Band48At1737.sharp
  · rw [h1738]
    exact Band48At1738.sharp
  · rw [h1739]
    exact Band48At1739.sharp
  · rw [h1740]
    exact Band48At1740.sharp
  · rw [h1741]
    exact Band48At1741.sharp
  · rw [h1742]
    exact Band48At1742.sharp
  · rw [h1743]
    exact Band48At1743.sharp
  · rw [h1744]
    exact Band48At1744.sharp
  · rw [h1745]
    exact Band48At1745.sharp
  · rw [h1746]
    exact Band48At1746.sharp
  · rw [h1747]
    exact Band48At1747.sharp
  · rw [h1748]
    exact Band48At1748.sharp
  · rw [h1749]
    exact Band48At1749.sharp
  · rw [h1750]
    exact Band48At1750.sharp
  · rw [h1751]
    exact Band48At1751.sharp
  · rw [h1752]
    exact Band48At1752.sharp
  · rw [h1753]
    exact Band48At1753.sharp
  · rw [h1754]
    exact Band48At1754.sharp
  · rw [h1755]
    exact Band48At1755.sharp
  · rw [h1756]
    exact Band48At1756.sharp

theorem side48_start1710 : IsLeast (fixedSupport 48 1710) 3456 :=
  window48 1710 (by decide) (by decide)

end NumberCube
