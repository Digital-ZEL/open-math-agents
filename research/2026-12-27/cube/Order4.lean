import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal4

def entries (i : ℕ) : ℕ :=
  (if i < 32 then
  (if i < 16 then
  (if i < 8 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  0 else 18) else 0) else (if i < 6 then
  (if i < 5 then
  0 else 21) else 0)) else (if i < 12 then
  (if i < 10 then
  0 else (if i < 11 then
  0 else 7)) else (if i < 14 then
  0 else (if i < 15 then
  3 else 16)))) else (if i < 24 then
  (if i < 20 then
  (if i < 18 then
  (if i < 17 then
  22 else 20) else 0) else (if i < 22 then
  (if i < 21 then
  5 else 8) else 0)) else (if i < 28 then
  (if i < 26 then
  0 else (if i < 27 then
  10 else 34)) else (if i < 30 then
  0 else (if i < 31 then
  33 else 0))))) else (if i < 48 then
  (if i < 40 then
  (if i < 36 then
  (if i < 34 then
  0 else (if i < 35 then
  0 else 8)) else (if i < 38 then
  0 else (if i < 39 then
  2 else 12))) else (if i < 44 then
  (if i < 42 then
  (if i < 41 then
  0 else 6) else 0) else (if i < 46 then
  (if i < 45 then
  9 else 31) else 0))) else (if i < 56 then
  (if i < 52 then
  (if i < 50 then
  0 else (if i < 51 then
  1 else 24)) else (if i < 54 then
  0 else (if i < 55 then
  45 else 0))) else (if i < 60 then
  (if i < 58 then
  (if i < 57 then
  4 else 11) else 0) else (if i < 62 then
  (if i < 61 then
  26 else 0) else 0)))))

def witness : Box 4 := fun x y z => entries ((x.val*4+y.val)*4+z.val)

def lines (i : ℕ) : Line 4 :=
  (if i < 24 then
  (if i < 12 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (0,0,2) else (1,2,2))) else (if i < 4 then
  (1,0,2) else (if i < 5 then
  (0,2,0) else (0,1,0)))) else (if i < 9 then
  (if i < 7 then
  (2,2,2) else (if i < 8 then
  (2,0,2) else (2,2,0))) else (if i < 10 then
  (1,2,0) else (if i < 11 then
  (0,2,2) else (1,3,1))))) else (if i < 18 then
  (if i < 15 then
  (if i < 13 then
  (0,1,3) else (if i < 14 then
  (2,1,1) else (2,2,1))) else (if i < 16 then
  (2,3,2) else (if i < 17 then
  (0,3,3) else (0,2,1)))) else (if i < 21 then
  (if i < 19 then
  (2,0,0) else (if i < 20 then
  (2,0,3) else (1,2,3))) else (if i < 22 then
  (2,0,1) else (if i < 23 then
  (0,0,0) else (1,0,3)))))) else (if i < 36 then
  (if i < 30 then
  (if i < 27 then
  (if i < 25 then
  (1,3,3) else (if i < 26 then
  (2,3,0) else (2,3,3))) else (if i < 28 then
  (1,1,0) else (if i < 29 then
  (1,1,1) else (0,1,1)))) else (if i < 33 then
  (if i < 31 then
  (1,3,0) else (if i < 32 then
  (0,3,1) else (0,0,3))) else (if i < 34 then
  (2,1,3) else (if i < 35 then
  (1,1,3) else (0,3,0))))) else (if i < 42 then
  (if i < 39 then
  (if i < 37 then
  (0,3,2) else (if i < 38 then
  (1,2,1) else (0,0,1))) else (if i < 40 then
  (1,0,1) else (if i < 41 then
  (2,2,3) else (0,2,3)))) else (if i < 45 then
  (if i < 43 then
  (2,1,0) else (if i < 44 then
  (1,1,2) else (2,1,2))) else (if i < 46 then
  (2,3,1) else (if i < 47 then
  (1,3,2) else (0,1,2)))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 24 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*4^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 4, Exact C ∧ support C = 24) ∧
    (∀ C : Box 4, Exact C → 24 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal4
