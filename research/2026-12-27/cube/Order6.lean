import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal6

def entries (i : ℕ) : ℕ :=
  (if i < 108 then
  (if i < 54 then
  (if i < 27 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  34 else 0)) else 0) else (if i < 9 then
  (if i < 7 then
  0 else (if i < 8 then
  37 else 0)) else 0)) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  0 else (if i < 15 then
  0 else 16)) else 0) else (if i < 23 then
  (if i < 21 then
  3 else (if i < 22 then
  91 else 0)) else 0))) else (if i < 40 then
  (if i < 33 then
  (if i < 30 then
  (if i < 28 then
  0 else (if i < 29 then
  0 else 15)) else 0) else (if i < 36 then
  (if i < 34 then
  0 else (if i < 35 then
  12 else 83)) else (if i < 38 then
  (if i < 37 then
  40 else 26) else 0))) else (if i < 47 then
  (if i < 43 then
  (if i < 41 then
  0 else (if i < 42 then
  0 else 49)) else (if i < 45 then
  (if i < 44 then
  37 else 0) else 0)) else (if i < 50 then
  0 else (if i < 52 then
  (if i < 51 then
  5 else 72) else 0))))) else (if i < 81 then
  (if i < 67 then
  (if i < 60 then
  (if i < 57 then
  (if i < 55 then
  0 else (if i < 56 then
  0 else 59)) else 0) else (if i < 63 then
  0 else (if i < 65 then
  (if i < 64 then
  0 else 8) else (if i < 66 then
  27 else 0)))) else (if i < 74 then
  (if i < 70 then
  0 else (if i < 72 then
  (if i < 71 then
  67 else 0) else 0)) else (if i < 77 then
  (if i < 75 then
  0 else (if i < 76 then
  18 else 0)) else (if i < 79 then
  0 else (if i < 80 then
  0 else 1))))) else (if i < 94 then
  (if i < 87 then
  (if i < 84 then
  (if i < 82 then
  55 else 0) else 0) else (if i < 90 then
  (if i < 88 then
  0 else (if i < 89 then
  0 else 4)) else 0)) else (if i < 101 then
  (if i < 97 then
  (if i < 95 then
  9 else (if i < 96 then
  97 else 0)) else (if i < 99 then
  (if i < 98 then
  17 else 0) else 0)) else (if i < 104 then
  (if i < 102 then
  0 else (if i < 103 then
  2 else 85)) else 0))))) else (if i < 162 then
  (if i < 135 then
  (if i < 121 then
  (if i < 114 then
  (if i < 111 then
  (if i < 109 then
  0 else (if i < 110 then
  0 else 19)) else (if i < 112 then
  28 else 0)) else (if i < 117 then
  (if i < 115 then
  0 else (if i < 116 then
  0 else 81)) else 0)) else (if i < 128 then
  (if i < 124 then
  0 else (if i < 126 then
  (if i < 125 then
  21 else 57) else 0)) else (if i < 131 then
  (if i < 129 then
  0 else (if i < 130 then
  0 else 84)) else (if i < 133 then
  (if i < 132 then
  0 else 7) else (if i < 134 then
  51 else 0))))) else (if i < 148 then
  (if i < 141 then
  (if i < 138 then
  0 else (if i < 139 then
  31 else 0)) else 0) else (if i < 155 then
  (if i < 151 then
  (if i < 149 then
  0 else (if i < 150 then
  24 else 0)) else (if i < 153 then
  0 else (if i < 154 then
  0 else 23))) else (if i < 158 then
  (if i < 156 then
  29 else (if i < 157 then
  0 else 14)) else 0)))) else (if i < 189 then
  (if i < 175 then
  (if i < 168 then
  (if i < 165 then
  (if i < 163 then
  11 else (if i < 164 then
  25 else 0)) else 0) else (if i < 171 then
  0 else (if i < 173 then
  (if i < 172 then
  6 else 0) else 0))) else (if i < 182 then
  (if i < 178 then
  (if i < 176 then
  0 else (if i < 177 then
  10 else 44)) else 0) else (if i < 185 then
  (if i < 183 then
  0 else (if i < 184 then
  0 else 20)) else (if i < 187 then
  (if i < 186 then
  45 else 0) else 0)))) else (if i < 202 then
  (if i < 195 then
  (if i < 192 then
  (if i < 190 then
  0 else (if i < 191 then
  76 else 0)) else (if i < 193 then
  13 else (if i < 194 then
  90 else 0))) else (if i < 198 then
  0 else (if i < 200 then
  (if i < 199 then
  30 else 0) else 0))) else (if i < 209 then
  (if i < 205 then
  0 else (if i < 207 then
  (if i < 206 then
  0 else 22) else (if i < 208 then
  26 else 0))) else (if i < 212 then
  0 else (if i < 214 then
  (if i < 213 then
  70 else 0) else 0)))))))

def witness : Box 6 := fun x y z => entries ((x.val*6+y.val)*6+z.val)

def lines (i : ℕ) : Line 6 :=
  (if i < 54 then
  (if i < 27 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (1,2,2) else (1,2,0))) else (if i < 4 then
  (1,0,2) else (if i < 5 then
  (2,2,2) else (0,2,2)))) else (if i < 9 then
  (if i < 7 then
  (2,4,4) else (if i < 8 then
  (0,4,0) else (0,4,4))) else (if i < 11 then
  (if i < 10 then
  (1,2,4) else (1,4,2)) else (if i < 12 then
  (1,4,0) else (1,0,4))))) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  (0,2,0) else (if i < 15 then
  (2,4,2) else (2,0,4))) else (if i < 18 then
  (if i < 17 then
  (2,0,2) else (2,2,4)) else (if i < 19 then
  (2,2,0) else (0,0,2)))) else (if i < 23 then
  (if i < 21 then
  (0,0,4) else (if i < 22 then
  (0,2,4) else (0,4,2))) else (if i < 25 then
  (if i < 24 then
  (1,4,4) else (2,4,0)) else (if i < 26 then
  (0,3,1) else (1,5,3)))))) else (if i < 40 then
  (if i < 33 then
  (if i < 30 then
  (if i < 28 then
  (1,1,5) else (if i < 29 then
  (1,3,3) else (0,1,5))) else (if i < 31 then
  (2,5,3) else (if i < 32 then
  (2,3,5) else (0,4,3)))) else (if i < 36 then
  (if i < 34 then
  (0,5,0) else (if i < 35 then
  (2,0,0) else (2,1,4))) else (if i < 38 then
  (if i < 37 then
  (2,4,3) else (2,0,1)) else (if i < 39 then
  (1,3,0) else (1,4,1))))) else (if i < 47 then
  (if i < 43 then
  (if i < 41 then
  (0,0,0) else (if i < 42 then
  (0,3,0) else (0,4,5))) else (if i < 45 then
  (if i < 44 then
  (1,5,0) else (0,5,3)) else (if i < 46 then
  (1,5,5) else (0,0,3)))) else (if i < 50 then
  (if i < 48 then
  (2,3,0) else (if i < 49 then
  (2,5,4) else (0,1,0))) else (if i < 52 then
  (if i < 51 then
  (1,4,3) else (1,3,1)) else (if i < 53 then
  (2,4,1) else (1,4,5))))))) else (if i < 81 then
  (if i < 67 then
  (if i < 60 then
  (if i < 57 then
  (if i < 55 then
  (2,4,5) else (if i < 56 then
  (0,1,3) else (2,2,1))) else (if i < 58 then
  (1,3,5) else (if i < 59 then
  (2,3,4) else (2,1,3)))) else (if i < 63 then
  (if i < 61 then
  (0,0,1) else (if i < 62 then
  (0,2,5) else (0,3,2))) else (if i < 65 then
  (if i < 64 then
  (1,1,1) else (1,1,2)) else (if i < 66 then
  (2,5,0) else (2,1,0))))) else (if i < 74 then
  (if i < 70 then
  (if i < 68 then
  (2,1,5) else (if i < 69 then
  (0,4,1) else (0,0,5))) else (if i < 72 then
  (if i < 71 then
  (2,5,5) else (1,0,1)) else (if i < 73 then
  (1,1,3) else (1,2,3)))) else (if i < 77 then
  (if i < 75 then
  (0,1,1) else (if i < 76 then
  (1,1,4) else (2,5,1))) else (if i < 79 then
  (if i < 78 then
  (2,1,2) else (2,3,2)) else (if i < 80 then
  (0,5,4) else (0,5,2)))))) else (if i < 94 then
  (if i < 87 then
  (if i < 84 then
  (if i < 82 then
  (2,3,1) else (if i < 83 then
  (0,1,2) else (0,5,5))) else (if i < 85 then
  (2,3,3) else (if i < 86 then
  (0,5,1) else (2,1,1)))) else (if i < 90 then
  (if i < 88 then
  (2,2,5) else (if i < 89 then
  (0,2,3) else (1,1,0))) else (if i < 92 then
  (if i < 91 then
  (1,5,1) else (0,3,3)) else (if i < 93 then
  (1,5,2) else (0,3,4))))) else (if i < 101 then
  (if i < 97 then
  (if i < 95 then
  (2,0,3) else (if i < 96 then
  (2,0,5) else (1,5,4))) else (if i < 99 then
  (if i < 98 then
  (0,3,5) else (1,0,5)) else (if i < 100 then
  (0,1,4) else (1,3,2)))) else (if i < 104 then
  (if i < 102 then
  (1,2,5) else (if i < 103 then
  (1,2,1) else (2,5,2))) else (if i < 106 then
  (if i < 105 then
  (0,2,1) else (1,3,4)) else (if i < 107 then
  (2,2,3) else (1,0,3))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 54 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*6^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 6, Exact C ∧ support C = 54) ∧
    (∀ C : Box 6, Exact C → 54 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal6
