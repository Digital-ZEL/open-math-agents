import Order17
import Order19
import Distinct

namespace NumberCube
/-- A nonnegative consecutive witness beats or matches every signed
competitor with distinct line sums at these two orders. -/
theorem middle :
    ((∃ C : Box 17, Exact C ∧ support C = 433) ∧
     (∀ C : Free.Array3 ℤ 17, Free.Distinct C → 433 ≤ Free.support C)) ∧
    ((∃ C : Box 19, Exact C ∧ support C = 541) ∧
     (∀ C : Free.Array3 ℤ 19, Free.Distinct C → 541 ≤ Free.support C)) :=
  ⟨⟨Optimal17.minimum.1, Free.min_support 17⟩,
   ⟨Optimal19.minimum.1, Free.min_support 19⟩⟩
end NumberCube
