import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal8

def entries (i : ℕ) : ℕ :=
  (if i < 256 then
  (if i < 128 then
  (if i < 64 then
  (if i < 32 then
  (if i < 16 then
  (if i < 8 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  0 else 85) else 0) else 0) else (if i < 12 then
  (if i < 10 then
  (if i < 9 then
  0 else 39) else 0) else 0)) else (if i < 24 then
  (if i < 20 then
  (if i < 18 then
  0 else (if i < 19 then
  0 else 32)) else 0) else (if i < 28 then
  (if i < 26 then
  0 else (if i < 27 then
  17 else 116)) else 0))) else (if i < 48 then
  (if i < 40 then
  (if i < 36 then
  0 else (if i < 38 then
  (if i < 37 then
  0 else 44) else 0)) else (if i < 44 then
  0 else (if i < 46 then
  (if i < 45 then
  38 else 77) else 0))) else (if i < 56 then
  (if i < 52 then
  0 else (if i < 54 then
  0 else (if i < 55 then
  0 else 19))) else (if i < 60 then
  0 else (if i < 62 then
  0 else (if i < 63 then
  11 else 73)))))) else (if i < 96 then
  (if i < 80 then
  (if i < 72 then
  (if i < 68 then
  (if i < 66 then
  (if i < 65 then
  55 else 91) else 0) else 0) else (if i < 76 then
  (if i < 74 then
  (if i < 73 then
  64 else 39) else 0) else 0)) else (if i < 88 then
  (if i < 84 then
  (if i < 82 then
  0 else (if i < 83 then
  27 else 67)) else 0) else (if i < 92 then
  (if i < 90 then
  0 else (if i < 91 then
  164 else 0)) else 0))) else (if i < 112 then
  (if i < 104 then
  (if i < 100 then
  0 else (if i < 102 then
  (if i < 101 then
  31 else 51) else 0)) else (if i < 108 then
  0 else (if i < 110 then
  (if i < 109 then
  66 else 0) else 0))) else (if i < 120 then
  (if i < 116 then
  0 else (if i < 118 then
  0 else (if i < 119 then
  8 else 165))) else (if i < 124 then
  0 else (if i < 126 then
  0 else (if i < 127 then
  178 else 0))))))) else (if i < 192 then
  (if i < 160 then
  (if i < 144 then
  (if i < 136 then
  (if i < 132 then
  (if i < 130 then
  0 else (if i < 131 then
  0 else 37)) else 0) else (if i < 140 then
  (if i < 138 then
  0 else (if i < 139 then
  10 else 126)) else 0)) else (if i < 152 then
  (if i < 148 then
  0 else (if i < 150 then
  (if i < 149 then
  0 else 1) else 0)) else (if i < 156 then
  0 else (if i < 158 then
  (if i < 157 then
  2 else 169) else 0)))) else (if i < 176 then
  (if i < 168 then
  (if i < 164 then
  0 else (if i < 166 then
  0 else (if i < 167 then
  0 else 26))) else (if i < 172 then
  0 else (if i < 174 then
  0 else (if i < 175 then
  12 else 154)))) else (if i < 184 then
  (if i < 180 then
  (if i < 178 then
  (if i < 177 then
  0 else 41) else 0) else 0) else (if i < 188 then
  (if i < 186 then
  (if i < 185 then
  9 else 50) else 0) else 0)))) else (if i < 224 then
  (if i < 208 then
  (if i < 200 then
  (if i < 196 then
  (if i < 194 then
  0 else (if i < 195 then
  16 else 49)) else 0) else (if i < 204 then
  (if i < 202 then
  0 else (if i < 203 then
  140 else 0)) else 0)) else (if i < 216 then
  (if i < 212 then
  0 else (if i < 214 then
  (if i < 213 then
  25 else 106) else 0)) else (if i < 220 then
  0 else (if i < 222 then
  (if i < 221 then
  158 else 0) else 0)))) else (if i < 240 then
  (if i < 232 then
  (if i < 228 then
  0 else (if i < 230 then
  0 else (if i < 231 then
  45 else 72))) else (if i < 236 then
  0 else (if i < 238 then
  0 else (if i < 239 then
  57 else 0)))) else (if i < 248 then
  (if i < 244 then
  (if i < 242 then
  (if i < 241 then
  36 else 52) else 0) else 0) else (if i < 252 then
  (if i < 250 then
  (if i < 249 then
  109 else 0) else 0) else 0)))))) else (if i < 384 then
  (if i < 320 then
  (if i < 288 then
  (if i < 272 then
  (if i < 264 then
  (if i < 260 then
  0 else (if i < 262 then
  (if i < 261 then
  0 else 7) else 0)) else (if i < 268 then
  0 else (if i < 270 then
  (if i < 269 then
  18 else 167) else 0))) else (if i < 280 then
  (if i < 276 then
  0 else (if i < 278 then
  0 else (if i < 279 then
  0 else 34))) else (if i < 284 then
  0 else (if i < 286 then
  0 else (if i < 287 then
  23 else 47))))) else (if i < 304 then
  (if i < 296 then
  (if i < 292 then
  (if i < 290 then
  (if i < 289 then
  0 else 3) else 0) else 0) else (if i < 300 then
  (if i < 298 then
  (if i < 297 then
  15 else 172) else 0) else 0)) else (if i < 312 then
  (if i < 308 then
  (if i < 306 then
  0 else (if i < 307 then
  0 else 13)) else 0) else (if i < 316 then
  (if i < 314 then
  0 else (if i < 315 then
  42 else 48)) else 0)))) else (if i < 352 then
  (if i < 336 then
  (if i < 328 then
  (if i < 324 then
  0 else (if i < 326 then
  (if i < 325 then
  46 else 76) else 0)) else (if i < 332 then
  0 else (if i < 334 then
  (if i < 333 then
  62 else 0) else 0))) else (if i < 344 then
  (if i < 340 then
  0 else (if i < 342 then
  0 else (if i < 343 then
  29 else 113))) else (if i < 348 then
  0 else (if i < 350 then
  0 else (if i < 351 then
  114 else 0))))) else (if i < 368 then
  (if i < 360 then
  (if i < 356 then
  (if i < 354 then
  (if i < 353 then
  40 else 60) else 0) else 0) else (if i < 364 then
  (if i < 362 then
  (if i < 361 then
  56 else 0) else 0) else 0)) else (if i < 376 then
  (if i < 372 then
  (if i < 370 then
  0 else (if i < 371 then
  43 else 112)) else 0) else (if i < 380 then
  (if i < 378 then
  0 else (if i < 379 then
  68 else 0)) else 0))))) else (if i < 448 then
  (if i < 416 then
  (if i < 400 then
  (if i < 392 then
  (if i < 388 then
  0 else (if i < 390 then
  0 else (if i < 391 then
  0 else 30))) else (if i < 396 then
  0 else (if i < 398 then
  0 else (if i < 399 then
  4 else 75)))) else (if i < 408 then
  (if i < 404 then
  (if i < 402 then
  (if i < 401 then
  0 else 35) else 0) else 0) else (if i < 412 then
  (if i < 410 then
  (if i < 409 then
  6 else 153) else 0) else 0))) else (if i < 432 then
  (if i < 424 then
  (if i < 420 then
  (if i < 418 then
  0 else (if i < 419 then
  0 else 21)) else 0) else (if i < 428 then
  (if i < 426 then
  0 else (if i < 427 then
  5 else 53)) else 0)) else (if i < 440 then
  (if i < 436 then
  0 else (if i < 438 then
  (if i < 437 then
  0 else 20) else 0)) else (if i < 444 then
  0 else (if i < 446 then
  (if i < 445 then
  22 else 157) else 0))))) else (if i < 480 then
  (if i < 464 then
  (if i < 456 then
  (if i < 452 then
  0 else (if i < 454 then
  0 else (if i < 455 then
  14 else 138))) else (if i < 460 then
  0 else (if i < 462 then
  0 else (if i < 463 then
  135 else 0)))) else (if i < 472 then
  (if i < 468 then
  (if i < 466 then
  (if i < 465 then
  33 else 54) else 0) else 0) else (if i < 476 then
  (if i < 474 then
  (if i < 473 then
  128 else 0) else 0) else 0))) else (if i < 496 then
  (if i < 488 then
  (if i < 484 then
  (if i < 482 then
  0 else (if i < 483 then
  24 else 120)) else 0) else (if i < 492 then
  (if i < 490 then
  0 else (if i < 491 then
  127 else 0)) else 0)) else (if i < 504 then
  (if i < 500 then
  0 else (if i < 502 then
  (if i < 501 then
  28 else 162) else 0)) else (if i < 508 then
  0 else (if i < 510 then
  (if i < 509 then
  101 else 0) else 0))))))))

def witness : Box 8 := fun x y z => entries ((x.val*8+y.val)*8+z.val)

def lines (i : ℕ) : Line 8 :=
  (if i < 96 then
  (if i < 48 then
  (if i < 24 then
  (if i < 12 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (2,2,2) else (1,2,4))) else (if i < 4 then
  (2,4,4) else (if i < 5 then
  (1,6,6) else (1,6,2)))) else (if i < 9 then
  (if i < 7 then
  (1,6,0) else (if i < 8 then
  (2,4,0) else (0,6,6))) else (if i < 10 then
  (1,2,0) else (if i < 11 then
  (1,2,2) else (1,0,6))))) else (if i < 18 then
  (if i < 15 then
  (if i < 13 then
  (1,2,6) else (if i < 14 then
  (2,4,6) else (0,0,6))) else (if i < 16 then
  (1,4,0) else (if i < 17 then
  (0,0,2) else (1,0,2)))) else (if i < 21 then
  (if i < 19 then
  (1,4,4) else (if i < 20 then
  (2,0,6) else (2,6,6))) else (if i < 22 then
  (2,6,4) else (if i < 23 then
  (1,6,4) else (1,4,6)))))) else (if i < 36 then
  (if i < 30 then
  (if i < 27 then
  (if i < 25 then
  (0,4,2) else (if i < 26 then
  (0,2,4) else (2,2,4))) else (if i < 28 then
  (0,2,2) else (if i < 29 then
  (0,6,4) else (0,2,6)))) else (if i < 33 then
  (if i < 31 then
  (2,6,0) else (if i < 32 then
  (0,4,4) else (2,0,2))) else (if i < 34 then
  (0,2,0) else (if i < 35 then
  (2,4,2) else (2,6,2))))) else (if i < 42 then
  (if i < 39 then
  (if i < 37 then
  (0,6,0) else (if i < 38 then
  (2,2,0) else (1,0,4))) else (if i < 40 then
  (2,0,1) else (if i < 41 then
  (0,4,0) else (2,2,6)))) else (if i < 45 then
  (if i < 43 then
  (1,4,2) else (if i < 44 then
  (0,6,2) else (2,0,4))) else (if i < 46 then
  (0,4,6) else (if i < 47 then
  (0,0,4) else (0,3,7))))))) else (if i < 72 then
  (if i < 60 then
  (if i < 54 then
  (if i < 51 then
  (if i < 49 then
  (0,7,3) else (if i < 50 then
  (1,3,3) else (0,7,1))) else (if i < 52 then
  (1,1,5) else (if i < 53 then
  (1,3,1) else (0,5,3)))) else (if i < 57 then
  (if i < 55 then
  (1,7,1) else (if i < 56 then
  (0,0,0) else (2,5,5))) else (if i < 58 then
  (2,3,5) else (if i < 59 then
  (2,6,5) else (2,2,7))))) else (if i < 66 then
  (if i < 63 then
  (if i < 61 then
  (1,5,1) else (if i < 62 then
  (1,4,3) else (2,5,1))) else (if i < 64 then
  (0,4,1) else (if i < 65 then
  (0,1,0) else (2,3,0)))) else (if i < 69 then
  (if i < 67 then
  (2,1,5) else (if i < 68 then
  (1,1,3) else (2,5,7))) else (if i < 70 then
  (0,5,6) else (if i < 71 then
  (2,4,3) else (0,5,0)))))) else (if i < 84 then
  (if i < 78 then
  (if i < 75 then
  (if i < 73 then
  (1,3,7) else (if i < 74 then
  (0,7,7) else (1,6,3))) else (if i < 76 then
  (0,1,7) else (if i < 77 then
  (1,5,5) else (0,5,5)))) else (if i < 81 then
  (if i < 79 then
  (0,1,1) else (if i < 80 then
  (2,6,1) else (0,1,4))) else (if i < 82 then
  (1,4,7) else (if i < 83 then
  (2,1,4) else (0,0,5))))) else (if i < 90 then
  (if i < 87 then
  (if i < 85 then
  (2,0,7) else (if i < 86 then
  (2,0,0) else (0,0,3))) else (if i < 88 then
  (2,7,2) else (if i < 89 then
  (2,3,6) else (0,2,1)))) else (if i < 93 then
  (if i < 91 then
  (2,4,7) else (if i < 92 then
  (1,2,1) else (1,0,7))) else (if i < 94 then
  (0,6,1) else (if i < 95 then
  (2,1,2) else (0,4,5)))))))) else (if i < 144 then
  (if i < 120 then
  (if i < 108 then
  (if i < 102 then
  (if i < 99 then
  (if i < 97 then
  (1,5,0) else (if i < 98 then
  (1,1,4) else (0,4,7))) else (if i < 100 then
  (0,2,3) else (if i < 101 then
  (2,5,4) else (2,7,7)))) else (if i < 105 then
  (if i < 103 then
  (1,3,6) else (if i < 104 then
  (2,1,1) else (0,5,4))) else (if i < 106 then
  (1,6,7) else (if i < 107 then
  (1,3,5) else (0,2,5))))) else (if i < 114 then
  (if i < 111 then
  (if i < 109 then
  (1,5,4) else (if i < 110 then
  (2,3,7) else (0,7,2))) else (if i < 112 then
  (1,5,2) else (if i < 113 then
  (1,5,3) else (1,5,7)))) else (if i < 117 then
  (if i < 115 then
  (2,5,3) else (if i < 116 then
  (2,0,5) else (0,3,3))) else (if i < 118 then
  (2,3,4) else (if i < 119 then
  (0,7,0) else (1,1,0)))))) else (if i < 132 then
  (if i < 126 then
  (if i < 123 then
  (if i < 121 then
  (1,7,3) else (if i < 122 then
  (1,0,5) else (2,5,0))) else (if i < 124 then
  (0,7,4) else (if i < 125 then
  (1,0,1) else (0,6,3)))) else (if i < 129 then
  (if i < 127 then
  (0,1,3) else (if i < 128 then
  (2,7,5) else (2,7,3))) else (if i < 130 then
  (1,7,4) else (if i < 131 then
  (1,1,1) else (2,3,2))))) else (if i < 138 then
  (if i < 135 then
  (if i < 133 then
  (0,5,2) else (if i < 134 then
  (2,0,3) else (0,3,0))) else (if i < 136 then
  (2,7,1) else (if i < 137 then
  (2,2,1) else (0,3,6)))) else (if i < 141 then
  (if i < 139 then
  (1,7,7) else (if i < 140 then
  (0,1,6) else (2,3,1))) else (if i < 142 then
  (0,4,3) else (if i < 143 then
  (2,5,2) else (1,5,6))))))) else (if i < 168 then
  (if i < 156 then
  (if i < 150 then
  (if i < 147 then
  (if i < 145 then
  (2,7,4) else (if i < 146 then
  (1,3,0) else (2,1,0))) else (if i < 148 then
  (0,2,7) else (if i < 149 then
  (1,0,3) else (1,7,6)))) else (if i < 153 then
  (if i < 151 then
  (0,1,2) else (if i < 152 then
  (1,7,2) else (2,7,0))) else (if i < 154 then
  (0,3,1) else (if i < 155 then
  (0,5,7) else (2,5,6))))) else (if i < 162 then
  (if i < 159 then
  (if i < 157 then
  (1,3,2) else (if i < 158 then
  (0,7,5) else (2,3,3))) else (if i < 160 then
  (2,6,3) else (if i < 161 then
  (0,3,4) else (1,7,0)))) else (if i < 165 then
  (if i < 163 then
  (1,7,5) else (if i < 164 then
  (1,2,3) else (2,1,3))) else (if i < 166 then
  (1,1,7) else (if i < 167 then
  (2,2,5) else (0,1,5)))))) else (if i < 180 then
  (if i < 174 then
  (if i < 171 then
  (if i < 169 then
  (0,0,7) else (if i < 170 then
  (0,3,5) else (1,2,5))) else (if i < 172 then
  (2,2,3) else (if i < 173 then
  (0,5,1) else (2,1,6)))) else (if i < 177 then
  (if i < 175 then
  (1,4,5) else (if i < 176 then
  (1,4,1) else (0,0,1))) else (if i < 178 then
  (1,6,5) else (if i < 179 then
  (2,1,7) else (2,6,7))))) else (if i < 186 then
  (if i < 183 then
  (if i < 181 then
  (1,2,7) else (if i < 182 then
  (0,3,2) else (0,6,5))) else (if i < 184 then
  (1,3,4) else (if i < 185 then
  (0,6,7) else (2,4,1)))) else (if i < 189 then
  (if i < 187 then
  (1,1,6) else (if i < 188 then
  (2,4,5) else (1,6,1))) else (if i < 190 then
  (0,7,6) else (if i < 191 then
  (2,7,6) else (1,1,2)))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 96 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*8^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 8, Exact C ∧ support C = 96) ∧
    (∀ C : Box 8, Exact C → 96 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal8
