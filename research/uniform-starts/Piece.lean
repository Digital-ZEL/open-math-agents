import Tile
namespace NumberCube.Frame

/-- A piece in the full coordinate set occupies only lines of P,
and realizes every integer of an interval of length 3w. -/
def Piece {n : ℕ} (P : Line n → Prop) (w s : ℕ) : Prop :=
  ∀ a : ℤ, ∃ C : Free.Array3 ℤ n,
    (∀ x y z, C x y z ≠ 0 → P (0,y,z) ∧ P (1,x,z) ∧ P (2,x,y)) ∧
    (∀ t : ℤ, a ≤ t → t < a + 3*(w:ℤ) → ∃ l : Line n, P l ∧ Free.line C l = t) ∧
    Free.support C ≤ s ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k)

def sendLine {m n : ℕ} (f g h : Fin m → Fin n) (l : Line m) : Line n :=
  if l.1 = 0 then (0, g l.2.1, h l.2.2)
  else if l.1 = 1 then (1, f l.2.1, h l.2.2)
  else (2, f l.2.1, g l.2.2)

end NumberCube.Frame
