import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal2

def entries (i : ℕ) : ℕ :=
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  0 else 4) else (if i < 3 then
  0 else 6)) else (if i < 6 then
  (if i < 5 then
  1 else 4) else (if i < 7 then
  2 else 5)))

def witness : Box 2 := fun x y z => entries ((x.val*2+y.val)*2+z.val)

def lines (i : ℕ) : Line 2 :=
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (0,0,0) else (0,1,0))) else (if i < 4 then
  (1,1,0) else (if i < 5 then
  (2,0,0) else (2,1,0)))) else (if i < 9 then
  (if i < 7 then
  (2,0,1) else (if i < 8 then
  (2,1,1) else (0,0,1))) else (if i < 10 then
  (1,1,1) else (if i < 11 then
  (1,0,1) else (0,1,1)))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 6 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*2^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 2, Exact C ∧ support C = 6) ∧
    (∀ C : Box 2, Exact C → 6 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal2
