import SharpEven
import Case3
import Case5
import Case7
import Case9
import Case11
import Case13
import Case15
import Case17
import Case19
import Case21
import Case23
import Case25
import Case27
import Case29
import Case31
import Case33
import Case35
import Case37
import Case39
import Case41
import Case43
import Case45
import Mathlib.Tactic.IntervalCases

namespace NumberCube

/-- Consecutive sums attain the minimum through order 46 and at every even order. -/
theorem sharp_finite (n : ℕ) (lo : 2 ≤ n) (hi : n ≤ 46 ∨ n % 2 = 0) :
    (∃ C : Box n, Exact C ∧ support C = (if n = 3 then 14 else (6*n^2+1)/4)) ∧
    (∀ C : Free.Array3 ℤ n, Free.Distinct C →
      (if n = 3 then 14 else (6*n^2+1)/4) ≤ Free.support C) := by
  refine ⟨?_, Free.min_support n⟩
  by_cases he : n % 2 = 0
  · obtain ⟨m,rfl⟩ : ∃ m, n = m*2 := ⟨n/2,by omega⟩
    rw [if_neg (by omega), show 6*(m*2)^2 = 24*m^2 by ring]
    rw [show (24*m^2+1)/4 = 6*m^2 by omega]
    exact (Affine.optimum m (by omega)).1
  have hu : n ≤ 46 := hi.resolve_right he
  interval_cases n <;> try omega
  · exact ⟨_,Sparse.verified3⟩
  · exact ⟨_,Sparse.verified5⟩
  · exact ⟨_,Sparse.verified7⟩
  · exact ⟨_,Sparse.verified9⟩
  · exact ⟨_,Sparse.verified11⟩
  · exact ⟨_,Sparse.verified13⟩
  · exact ⟨_,Sparse.verified15⟩
  · exact ⟨_,Sparse.verified17⟩
  · exact ⟨_,Sparse.verified19⟩
  · exact ⟨_,Sparse.verified21⟩
  · exact ⟨_,Sparse.verified23⟩
  · exact ⟨_,Sparse.verified25⟩
  · exact ⟨_,Sparse.verified27⟩
  · exact ⟨_,Sparse.verified29⟩
  · exact ⟨_,Sparse.verified31⟩
  · exact ⟨_,Sparse.verified33⟩
  · exact ⟨_,Sparse.verified35⟩
  · exact ⟨_,Sparse.verified37⟩
  · exact ⟨_,Sparse.verified39⟩
  · exact ⟨_,Sparse.verified41⟩
  · exact ⟨_,Sparse.verified43⟩
  · exact ⟨_,Sparse.verified45⟩
end NumberCube
