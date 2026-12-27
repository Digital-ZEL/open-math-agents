import Order13
import Order15
import Distinct

namespace NumberCube
def Attained (n s : ℕ) : Prop :=
  (∃ C : Box n, Exact C ∧ support C = s) ∧
    (∀ C : Free.Array3 ℤ n, Free.Distinct C → s ≤ Free.support C)

theorem further : Attained 13 253 ∧ Attained 15 337 :=
  ⟨⟨Optimal13.minimum.1, Free.min_support 13⟩,
   ⟨Optimal15.minimum.1, Free.min_support 15⟩⟩
end NumberCube
