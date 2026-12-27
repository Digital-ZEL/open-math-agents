import Order2
import Order3
import Order4
import Order5
import Order6
import Order7
import Order8
import Order9
import Order10
import Order12

/- Exact minima for the listed orders only. -/
namespace NumberCube

def OptimalSize (n s : ℕ) : Prop :=
  (∃ C : Box n, Exact C ∧ support C = s) ∧
  (∀ C : Box n, Exact C → s ≤ support C)

theorem minima :
    OptimalSize 2 6 ∧
    OptimalSize 3 14 ∧
    OptimalSize 4 24 ∧
    OptimalSize 5 37 ∧
    OptimalSize 6 54 ∧
    OptimalSize 7 73 ∧
    OptimalSize 8 96 ∧
    OptimalSize 9 121 ∧
    OptimalSize 10 150 ∧
    OptimalSize 12 216 :=
  ⟨Optimal2.minimum,
    Optimal3.minimum,
    Optimal4.minimum,
    Optimal5.minimum,
    Optimal6.minimum,
    Optimal7.minimum,
    Optimal8.minimum,
    Optimal9.minimum,
    Optimal10.minimum,
    Optimal12.minimum⟩

end NumberCube
