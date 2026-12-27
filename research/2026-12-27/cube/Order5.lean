import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal5

def entries (i : ℕ) : ℕ :=
  (if i < 62 then
  (if i < 31 then
  (if i < 15 then
  (if i < 7 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  0 else 6)) else 0) else (if i < 11 then
  (if i < 9 then
  (if i < 8 then
  0 else 18) else 0) else (if i < 13 then
  (if i < 12 then
  65 else 0) else (if i < 14 then
  9 else 0)))) else (if i < 23 then
  (if i < 19 then
  (if i < 17 then
  (if i < 16 then
  25 else 0) else 0) else (if i < 21 then
  (if i < 20 then
  15 else 0) else (if i < 22 then
  0 else 44))) else (if i < 27 then
  (if i < 25 then
  0 else (if i < 26 then
  0 else 20)) else (if i < 29 then
  0 else (if i < 30 then
  10 else 14))))) else (if i < 46 then
  (if i < 38 then
  (if i < 34 then
  (if i < 32 then
  0 else (if i < 33 then
  0 else 53)) else (if i < 36 then
  (if i < 35 then
  0 else 48) else (if i < 37 then
  0 else 11))) else (if i < 42 then
  (if i < 40 then
  0 else (if i < 41 then
  0 else 17)) else (if i < 44 then
  (if i < 43 then
  32 else 0) else 0))) else (if i < 54 then
  (if i < 50 then
  (if i < 48 then
  0 else (if i < 49 then
  0 else 42)) else (if i < 52 then
  0 else (if i < 53 then
  35 else 0))) else (if i < 58 then
  (if i < 56 then
  0 else (if i < 57 then
  0 else 19)) else (if i < 60 then
  0 else (if i < 61 then
  0 else 1)))))) else (if i < 93 then
  (if i < 77 then
  (if i < 69 then
  (if i < 65 then
  0 else (if i < 67 then
  (if i < 66 then
  3 else 0) else (if i < 68 then
  0 else 55))) else (if i < 73 then
  (if i < 71 then
  0 else (if i < 72 then
  60 else 0)) else (if i < 75 then
  (if i < 74 then
  0 else 4) else 0))) else (if i < 85 then
  (if i < 81 then
  (if i < 79 then
  (if i < 78 then
  0 else 39) else 0) else (if i < 83 then
  (if i < 82 then
  24 else 0) else (if i < 84 then
  0 else 5))) else (if i < 89 then
  0 else (if i < 91 then
  (if i < 90 then
  68 else 0) else 0)))) else (if i < 109 then
  (if i < 101 then
  (if i < 97 then
  (if i < 95 then
  (if i < 94 then
  8 else 0) else (if i < 96 then
  56 else 0)) else (if i < 99 then
  (if i < 98 then
  13 else 0) else 0)) else (if i < 105 then
  (if i < 103 then
  0 else (if i < 104 then
  12 else 0)) else (if i < 107 then
  (if i < 106 then
  0 else 7) else (if i < 108 then
  26 else 0)))) else (if i < 117 then
  (if i < 113 then
  0 else (if i < 115 then
  (if i < 114 then
  0 else 2) else 0)) else (if i < 121 then
  (if i < 119 then
  0 else (if i < 120 then
  21 else 16)) else (if i < 123 then
  0 else (if i < 124 then
  22 else 0)))))))

def witness : Box 5 := fun x y z => entries ((x.val*5+y.val)*5+z.val)

def lines (i : ℕ) : Line 5 :=
  (if i < 37 then
  (if i < 18 then
  (if i < 9 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (2,2,2)) else (if i < 3 then
  (2,4,2) else (1,2,0))) else (if i < 6 then
  (if i < 5 then
  (1,2,4) else (0,1,4)) else (if i < 7 then
  (2,0,0) else (if i < 8 then
  (1,4,1) else (2,3,3))))) else (if i < 13 then
  (if i < 11 then
  (if i < 10 then
  (0,2,3) else (0,0,4)) else (if i < 12 then
  (0,2,2) else (2,4,0))) else (if i < 15 then
  (if i < 14 then
  (1,3,2) else (0,1,0)) else (if i < 16 then
  (1,0,4) else (if i < 17 then
  (1,4,0) else (0,3,1)))))) else (if i < 27 then
  (if i < 22 then
  (if i < 20 then
  (if i < 19 then
  (2,0,1) else (2,2,1)) else (if i < 21 then
  (0,0,1) else (2,4,3))) else (if i < 24 then
  (if i < 23 then
  (0,4,3) else (1,4,4)) else (if i < 25 then
  (1,3,1) else (if i < 26 then
  (1,0,0) else (1,4,2))))) else (if i < 32 then
  (if i < 29 then
  (if i < 28 then
  (1,0,3) else (0,3,0)) else (if i < 30 then
  (2,3,1) else (if i < 31 then
  (2,1,0) else (0,1,1)))) else (if i < 34 then
  (if i < 33 then
  (0,3,2) else (2,4,1)) else (if i < 35 then
  (1,4,3) else (if i < 36 then
  (2,2,0) else (0,3,4))))))) else (if i < 56 then
  (if i < 46 then
  (if i < 41 then
  (if i < 39 then
  (if i < 38 then
  (1,1,1) else (2,4,4)) else (if i < 40 then
  (2,3,0) else (2,0,3))) else (if i < 43 then
  (if i < 42 then
  (0,0,2) else (2,1,4)) else (if i < 44 then
  (1,1,2) else (if i < 45 then
  (2,0,4) else (0,1,2))))) else (if i < 51 then
  (if i < 48 then
  (if i < 47 then
  (0,4,4) else (1,3,3)) else (if i < 49 then
  (0,2,0) else (if i < 50 then
  (2,1,3) else (1,0,2)))) else (if i < 53 then
  (if i < 52 then
  (0,0,3) else (1,1,4)) else (if i < 54 then
  (1,1,3) else (if i < 55 then
  (1,2,2) else (1,2,3)))))) else (if i < 65 then
  (if i < 60 then
  (if i < 58 then
  (if i < 57 then
  (1,3,0) else (0,4,2)) else (if i < 59 then
  (2,2,3) else (2,1,2))) else (if i < 62 then
  (if i < 61 then
  (0,4,1) else (1,2,1)) else (if i < 63 then
  (1,1,0) else (if i < 64 then
  (0,3,3) else (2,2,4))))) else (if i < 70 then
  (if i < 67 then
  (if i < 66 then
  (1,0,1) else (0,2,1)) else (if i < 68 then
  (2,1,1) else (if i < 69 then
  (2,3,2) else (2,3,4)))) else (if i < 72 then
  (if i < 71 then
  (0,2,4) else (0,1,3)) else (if i < 73 then
  (0,4,0) else (if i < 74 then
  (1,3,4) else (2,0,2))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 37 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*5^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 5, Exact C ∧ support C = 37) ∧
    (∀ C : Box 5, Exact C → 37 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal5
