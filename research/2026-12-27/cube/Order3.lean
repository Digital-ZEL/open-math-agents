import Three

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal3

def entries (i : ℕ) : ℕ :=
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  0 else 2)) else (if i < 4 then
  0 else (if i < 5 then
  3 else 0))) else (if i < 9 then
  (if i < 7 then
  0 else (if i < 8 then
  1 else 6)) else (if i < 11 then
  (if i < 10 then
  1 else 9) else 0))) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  2 else (if i < 15 then
  12 else 15)) else 0) else (if i < 23 then
  (if i < 21 then
  18 else (if i < 22 then
  21 else 0)) else (if i < 25 then
  (if i < 24 then
  1 else 2) else (if i < 26 then
  24 else 0)))))

def witness : Box 3 := fun x y z => entries ((x.val*3+y.val)*3+z.val)

def lines (i : ℕ) : Line 3 :=
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (0,0,0) else (2,0,0))) else (if i < 4 then
  (2,0,1) else (if i < 5 then
  (1,0,1) else (0,1,1)))) else (if i < 9 then
  (if i < 7 then
  (0,2,2) else (if i < 8 then
  (2,0,2) else (1,0,2))) else (if i < 11 then
  (if i < 10 then
  (0,0,1) else (2,1,0)) else (if i < 12 then
  (1,1,1) else (1,1,2))))) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  (0,1,2) else (if i < 15 then
  (2,1,1) else (2,1,2))) else (if i < 18 then
  (if i < 17 then
  (1,1,0) else (0,2,0)) else (if i < 19 then
  (2,2,0) else (1,2,2)))) else (if i < 23 then
  (if i < 21 then
  (0,0,2) else (if i < 22 then
  (0,1,0) else (2,2,1))) else (if i < 25 then
  (if i < 24 then
  (1,2,0) else (1,2,1)) else (if i < 26 then
  (0,2,1) else (2,2,2))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 14 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*3^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 3, Exact C ∧ support C = 14) ∧
    (∀ C : Box 3, Exact C → 14 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  exact Three.three_lower C h

end NumberCube.Optimal3
