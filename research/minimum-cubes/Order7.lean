import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal7

def entries (i : ℕ) : ℕ :=
  (if i < 171 then
  (if i < 85 then
  (if i < 42 then
  (if i < 21 then
  (if i < 10 then
  (if i < 5 then
  (if i < 2 then
  (if i < 1 then
  0 else 28) else (if i < 3 then
  0 else (if i < 4 then
  25 else 0))) else (if i < 7 then
  0 else (if i < 8 then
  27 else (if i < 9 then
  0 else 81)))) else (if i < 15 then
  0 else (if i < 18 then
  (if i < 16 then
  0 else (if i < 17 then
  17 else 0)) else 0))) else (if i < 31 then
  (if i < 26 then
  (if i < 23 then
  0 else (if i < 24 then
  0 else (if i < 25 then
  68 else 0))) else 0) else (if i < 36 then
  (if i < 33 then
  0 else (if i < 34 then
  87 else 0)) else (if i < 39 then
  0 else (if i < 40 then
  0 else (if i < 41 then
  30 else 0)))))) else (if i < 63 then
  (if i < 52 then
  (if i < 47 then
  (if i < 44 then
  0 else (if i < 45 then
  0 else (if i < 46 then
  0 else 52))) else (if i < 49 then
  (if i < 48 then
  0 else 9) else (if i < 50 then
  0 else (if i < 51 then
  88 else 0)))) else (if i < 57 then
  0 else (if i < 60 then
  0 else (if i < 61 then
  0 else (if i < 62 then
  73 else 31))))) else (if i < 74 then
  (if i < 68 then
  (if i < 65 then
  0 else (if i < 66 then
  46 else 0)) else (if i < 71 then
  0 else (if i < 72 then
  0 else (if i < 73 then
  0 else 23)))) else (if i < 79 then
  (if i < 76 then
  0 else (if i < 77 then
  0 else (if i < 78 then
  0 else 22))) else (if i < 82 then
  0 else (if i < 83 then
  0 else (if i < 84 then
  0 else 107))))))) else (if i < 128 then
  (if i < 106 then
  (if i < 95 then
  (if i < 90 then
  (if i < 87 then
  (if i < 86 then
  0 else 19) else 0) else (if i < 92 then
  0 else (if i < 93 then
  0 else (if i < 94 then
  0 else 83)))) else (if i < 100 then
  (if i < 97 then
  (if i < 96 then
  20 else 0) else 0) else (if i < 103 then
  0 else (if i < 104 then
  0 else (if i < 105 then
  118 else 0))))) else (if i < 117 then
  (if i < 111 then
  (if i < 108 then
  0 else (if i < 109 then
  0 else (if i < 110 then
  0 else 26))) else (if i < 114 then
  (if i < 112 then
  0 else (if i < 113 then
  12 else 0)) else (if i < 115 then
  0 else (if i < 116 then
  85 else 0)))) else (if i < 122 then
  0 else (if i < 125 then
  (if i < 123 then
  0 else (if i < 124 then
  127 else 0)) else (if i < 126 then
  18 else 0))))) else (if i < 149 then
  (if i < 138 then
  (if i < 133 then
  (if i < 130 then
  0 else (if i < 131 then
  4 else 0)) else (if i < 135 then
  (if i < 134 then
  0 else 51) else (if i < 136 then
  0 else (if i < 137 then
  29 else 0)))) else (if i < 143 then
  (if i < 140 then
  0 else (if i < 141 then
  0 else (if i < 142 then
  0 else 16))) else (if i < 146 then
  (if i < 144 then
  0 else (if i < 145 then
  0 else 48)) else 0))) else (if i < 160 then
  (if i < 154 then
  (if i < 151 then
  (if i < 150 then
  11 else 0) else (if i < 152 then
  79 else 0)) else (if i < 157 then
  0 else (if i < 158 then
  45 else (if i < 159 then
  32 else 0)))) else (if i < 165 then
  (if i < 162 then
  (if i < 161 then
  0 else 55) else 0) else (if i < 168 then
  0 else (if i < 169 then
  34 else 0))))))) else (if i < 257 then
  (if i < 214 then
  (if i < 192 then
  (if i < 181 then
  (if i < 176 then
  0 else (if i < 178 then
  (if i < 177 then
  0 else 132) else 0)) else (if i < 186 then
  (if i < 183 then
  (if i < 182 then
  6 else 0) else (if i < 184 then
  7 else 0)) else (if i < 189 then
  (if i < 187 then
  0 else (if i < 188 then
  112 else 0)) else 0))) else (if i < 203 then
  (if i < 197 then
  (if i < 194 then
  0 else (if i < 195 then
  0 else (if i < 196 then
  60 else 0))) else (if i < 200 then
  0 else (if i < 201 then
  0 else (if i < 202 then
  101 else 0)))) else (if i < 208 then
  (if i < 205 then
  (if i < 204 then
  0 else 128) else (if i < 206 then
  0 else (if i < 207 then
  2 else 0))) else 0))) else (if i < 235 then
  (if i < 224 then
  (if i < 219 then
  (if i < 216 then
  (if i < 215 then
  0 else 24) else (if i < 217 then
  78 else (if i < 218 then
  0 else 13))) else (if i < 221 then
  (if i < 220 then
  120 else 0) else 0)) else (if i < 229 then
  (if i < 226 then
  (if i < 225 then
  10 else 0) else (if i < 227 then
  0 else (if i < 228 then
  0 else 82))) else 0)) else (if i < 246 then
  (if i < 240 then
  (if i < 237 then
  0 else (if i < 238 then
  37 else (if i < 239 then
  44 else 0))) else 0) else (if i < 251 then
  (if i < 248 then
  0 else (if i < 249 then
  0 else (if i < 250 then
  0 else 36))) else (if i < 254 then
  (if i < 252 then
  0 else (if i < 253 then
  94 else 0)) else 0))))) else (if i < 300 then
  (if i < 278 then
  (if i < 267 then
  (if i < 262 then
  0 else (if i < 264 then
  (if i < 263 then
  0 else 70) else 0)) else (if i < 272 then
  (if i < 269 then
  (if i < 268 then
  0 else 3) else (if i < 270 then
  0 else (if i < 271 then
  0 else 40))) else (if i < 275 then
  (if i < 273 then
  0 else (if i < 274 then
  0 else 124)) else (if i < 276 then
  0 else (if i < 277 then
  5 else 0))))) else (if i < 289 then
  (if i < 283 then
  0 else (if i < 286 then
  (if i < 284 then
  0 else (if i < 285 then
  1 else 0)) else (if i < 287 then
  38 else (if i < 288 then
  15 else 0)))) else 0)) else (if i < 321 then
  (if i < 310 then
  (if i < 305 then
  (if i < 302 then
  (if i < 301 then
  21 else 0) else 0) else (if i < 307 then
  0 else (if i < 308 then
  113 else (if i < 309 then
  0 else 42)))) else (if i < 315 then
  (if i < 312 then
  0 else (if i < 313 then
  14 else 0)) else (if i < 318 then
  (if i < 316 then
  62 else 0) else 0))) else (if i < 332 then
  (if i < 326 then
  (if i < 323 then
  0 else (if i < 324 then
  0 else (if i < 325 then
  0 else 100))) else (if i < 329 then
  (if i < 327 then
  0 else (if i < 328 then
  35 else 0)) else (if i < 330 then
  33 else 0))) else (if i < 337 then
  0 else (if i < 340 then
  (if i < 338 then
  8 else (if i < 339 then
  41 else 0)) else 0)))))))

def witness : Box 7 := fun x y z => entries ((x.val*7+y.val)*7+z.val)

def lines (i : ℕ) : Line 7 :=
  (if i < 73 then
  (if i < 36 then
  (if i < 18 then
  (if i < 9 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (0,5,4)) else (if i < 3 then
  (1,4,3) else (1,5,2))) else (if i < 6 then
  (if i < 5 then
  (2,2,4) else (1,5,3)) else (if i < 7 then
  (0,4,6) else (if i < 8 then
  (1,3,1) else (0,6,1))))) else (if i < 13 then
  (if i < 11 then
  (if i < 10 then
  (1,0,6) else (0,4,0)) else (if i < 12 then
  (0,0,2) else (1,2,0))) else (if i < 15 then
  (if i < 14 then
  (0,3,1) else (1,6,4)) else (if i < 16 then
  (2,5,6) else (if i < 17 then
  (1,2,2) else (2,0,2)))))) else (if i < 27 then
  (if i < 22 then
  (if i < 20 then
  (if i < 19 then
  (0,3,6) else (0,5,2)) else (if i < 21 then
  (1,1,4) else (2,6,0))) else (if i < 24 then
  (if i < 23 then
  (2,1,4) else (2,1,3)) else (if i < 25 then
  (0,2,5) else (if i < 26 then
  (0,0,3) else (2,2,1))))) else (if i < 31 then
  (if i < 29 then
  (if i < 28 then
  (1,0,0) else (1,0,1)) else (if i < 30 then
  (0,5,3) else (2,0,5))) else (if i < 33 then
  (if i < 32 then
  (1,1,6) else (0,1,4)) else (if i < 34 then
  (2,6,5) else (if i < 35 then
  (2,3,3) else (1,6,5))))))) else (if i < 54 then
  (if i < 45 then
  (if i < 40 then
  (if i < 38 then
  (if i < 37 then
  (2,5,0) else (2,4,5)) else (if i < 39 then
  (1,5,6) else (2,5,5))) else (if i < 42 then
  (if i < 41 then
  (0,3,5) else (1,6,2)) else (if i < 43 then
  (0,2,1) else (if i < 44 then
  (2,5,3) else (2,4,6))))) else (if i < 49 then
  (if i < 47 then
  (if i < 46 then
  (1,3,3) else (2,1,2)) else (if i < 48 then
  (0,1,3) else (0,6,5))) else (if i < 51 then
  (if i < 50 then
  (2,6,6) else (1,6,1)) else (if i < 52 then
  (1,2,1) else (if i < 53 then
  (1,0,4) else (2,0,0)))))) else (if i < 63 then
  (if i < 58 then
  (if i < 56 then
  (if i < 55 then
  (1,4,0) else (2,3,2)) else (if i < 57 then
  (2,6,2) else (0,6,2))) else (if i < 60 then
  (if i < 59 then
  (0,5,1) else (0,6,0)) else (if i < 61 then
  (2,3,6) else (if i < 62 then
  (2,0,6) else (2,6,3))))) else (if i < 68 then
  (if i < 65 then
  (if i < 64 then
  (0,2,2) else (2,2,6)) else (if i < 66 then
  (1,1,2) else (if i < 67 then
  (1,3,6) else (0,2,0)))) else (if i < 70 then
  (if i < 69 then
  (2,0,3) else (0,6,6)) else (if i < 71 then
  (2,5,2) else (if i < 72 then
  (1,5,4) else (0,6,4)))))))) else (if i < 110 then
  (if i < 91 then
  (if i < 82 then
  (if i < 77 then
  (if i < 75 then
  (if i < 74 then
  (1,1,5) else (1,2,5)) else (if i < 76 then
  (0,5,6) else (1,5,5))) else (if i < 79 then
  (if i < 78 then
  (2,3,1) else (0,2,6)) else (if i < 80 then
  (0,0,4) else (if i < 81 then
  (2,2,5) else (0,1,2))))) else (if i < 86 then
  (if i < 84 then
  (if i < 83 then
  (1,4,4) else (0,6,3)) else (if i < 85 then
  (0,2,4) else (0,2,3))) else (if i < 88 then
  (if i < 87 then
  (0,4,4) else (2,0,4)) else (if i < 89 then
  (2,1,0) else (if i < 90 then
  (1,3,0) else (2,3,0)))))) else (if i < 100 then
  (if i < 95 then
  (if i < 93 then
  (if i < 92 then
  (0,3,3) else (2,4,4)) else (if i < 94 then
  (1,0,3) else (2,5,1))) else (if i < 97 then
  (if i < 96 then
  (1,6,0) else (0,3,0)) else (if i < 98 then
  (2,2,2) else (if i < 99 then
  (1,0,2) else (0,1,5))))) else (if i < 105 then
  (if i < 102 then
  (if i < 101 then
  (1,6,3) else (2,4,0)) else (if i < 103 then
  (2,4,2) else (if i < 104 then
  (2,1,6) else (2,1,1)))) else (if i < 107 then
  (if i < 106 then
  (0,4,3) else (1,1,3)) else (if i < 108 then
  (1,1,0) else (if i < 109 then
  (2,0,1) else (1,5,0))))))) else (if i < 128 then
  (if i < 119 then
  (if i < 114 then
  (if i < 112 then
  (if i < 111 then
  (1,1,1) else (1,3,4)) else (if i < 113 then
  (1,3,5) else (2,6,1))) else (if i < 116 then
  (if i < 115 then
  (1,2,3) else (1,4,6)) else (if i < 117 then
  (0,0,1) else (if i < 118 then
  (1,0,5) else (2,2,0))))) else (if i < 123 then
  (if i < 121 then
  (if i < 120 then
  (2,3,5) else (1,4,2)) else (if i < 122 then
  (0,1,0) else (0,4,5))) else (if i < 125 then
  (if i < 124 then
  (0,3,2) else (1,5,1)) else (if i < 126 then
  (1,4,5) else (if i < 127 then
  (2,1,5) else (0,3,4)))))) else (if i < 137 then
  (if i < 132 then
  (if i < 130 then
  (if i < 129 then
  (0,1,1) else (2,5,4)) else (if i < 131 then
  (2,4,1) else (1,2,4))) else (if i < 134 then
  (if i < 133 then
  (0,4,2) else (2,4,3)) else (if i < 135 then
  (1,6,6) else (if i < 136 then
  (2,6,4) else (1,2,6))))) else (if i < 142 then
  (if i < 139 then
  (if i < 138 then
  (0,0,5) else (2,3,4)) else (if i < 140 then
  (0,0,6) else (if i < 141 then
  (0,5,0) else (1,4,1)))) else (if i < 144 then
  (if i < 143 then
  (0,5,5) else (1,3,2)) else (if i < 145 then
  (0,1,6) else (if i < 146 then
  (2,2,3) else (0,4,1)))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 73 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*7^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 7, Exact C ∧ support C = 73) ∧
    (∀ C : Box 7, Exact C → 73 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal7
