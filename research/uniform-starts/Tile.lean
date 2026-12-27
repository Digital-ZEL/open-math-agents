import Prescribed

namespace NumberCube.Frame

/-- Lines through the shared hole are excluded from this piece. -/
def Active (n h : ℕ) (l : Line n) : Prop :=
  l.2.1.val < n-h ∨ l.2.2.val < n-h

/-- An incomplete cube with a terminal hole in each coordinate set.
The prescribed interval may begin at any integer. -/
def Tile (n h s : ℕ) : Prop := ∀ a : ℤ, ∃ C : Free.Array3 ℤ n,
  (∀ x y z, C x y z ≠ 0 → (x.val < n-h ∨ y.val < n-h) ∧
    (x.val < n-h ∨ z.val < n-h) ∧ (y.val < n-h ∨ z.val < n-h)) ∧
  (∀ t : ℤ, a ≤ t → t < a + 3*((n*n-h*h:ℕ):ℤ) →
    ∃ l : Line n, Active n h l ∧ Free.line C l = t) ∧
  Free.support C ≤ s ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k)

end NumberCube.Frame
