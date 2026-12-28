import SixNine

namespace NumberCube.EvenSix
open SixNine

/- Each row is one six-cycle. For remainder r the fixed rows use
   30 - 6r labels. The variable rows add another 6m labels. -/
private theorem hit (m a b x : ℤ) (hb : b = 1 ∨ b = -1 ∨ b = 2 ∨ b = -2) :
    (∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x = a+b*i) ↔
    (if b = 1 then a ≤ x ∧ x < a+m else
     if b = -1 then a-m < x ∧ x ≤ a else
     if b = 2 then a ≤ x ∧ x < a+2*m ∧ (x-a)%2 = 0 else
       a-2*m < x ∧ x ≤ a ∧ (a-x)%2 = 0) := by
  rcases hb with rfl|rfl|rfl|rfl
  all_goals norm_num
  all_goals constructor
  all_goals try (rintro ⟨i,hi,hx⟩; omega)
  · intro h; exact ⟨x-a,by omega⟩
  · intro h; exact ⟨a-x,by omega⟩
  · intro h; exact ⟨(x-a)/2,by omega⟩
  · intro h; exact ⟨(a-x)/2,by omega⟩

set_option maxHeartbeats 40000000

def row0 (m i : ℤ) : List ℤ :=
  [2 + i, 5*m+30 + i, 4*m+6 - 2*i, 4*m+24 + i, m+7 + i, 4*m+13 - 2*i]

def has0 (f : List ℤ → List ℤ) (m x : ℤ) : Prop :=
  x ∈ (f [2*m+13, m+2, 2*m+11, m+3, 2*m+9, 2*m+7] ++
       f [4*m+8, 4*m+23, 4*m+10, 5*m+28, 1, 5*m+29] ++
       f [4*m+12, 4*m+20, 4*m+14, 4*m+21, 4*m+15, 5*m+27] ++
       f [0, 5*m+24, 4*m+16, 5*m+25, 4*m+18, 5*m+26] ++
       f [m+4, 4*m+17, m+5, 4*m+22, m+6, 4*m+19]) ∨
    ∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x ∈ f (row0 m i)

private theorem v0 (m x : ℤ) (hm : 0 ≤ m) :
    has0 id m x ↔ 0 ≤ x ∧ x < 6*m+30 := by
  simp [has0, row0, and_or_left, exists_or]
  have h0 := hit m (2) (1) x (by decide)
  have h1 := hit m (5*m+30) (1) x (by decide)
  have h2 := hit m (4*m+6) (-2) x (by decide)
  have h3 := hit m (4*m+24) (1) x (by decide)
  have h4 := hit m (m+7) (1) x (by decide)
  have h5 := hit m (4*m+13) (-2) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0, h1, h2, h3, h4, h5]
  omega

private theorem e0 (m x : ℤ) (hm : 0 ≤ m) :
    has0 edges m x ↔ 3*m+12 ≤ x ∧ x < 9*m+45 ∧ (x < 4*m+17 ∨ 4*m+19 < x) := by
  simp [has0, row0, edges, List.zipWith, and_or_left, exists_or]
  have h0 := hit m (5*m+32) (2) x (by decide)
  have h1 := hit m (9*m+36) (-1) x (by decide)
  have h2 := hit m (8*m+30) (-1) x (by decide)
  have h3 := hit m (5*m+31) (2) x (by decide)
  have h4 := hit m (5*m+20) (-1) x (by decide)
  have h5 := hit m (4*m+15) (-1) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0, h1, h2, h3, h4, h5]
  omega

def row1 (m i : ℤ) : List ℤ :=
  [1 + i, 5*m+24 + i, 4*m+4 - 2*i, 4*m+20 + i, m+6 + i, 4*m+5 - 2*i]

def has1 (f : List ℤ → List ℤ) (m x : ℤ) : Prop :=
  x ∈ (f [4*m+6, 4*m+19, 4*m+7, m+5, 4*m+8, 5*m+23] ++
       f [4*m+9, 4*m+18, 4*m+10, 0, 4*m+11, 5*m+21] ++
       f [5*m+22, 4*m+12, m+2, 4*m+16, m+1, 4*m+14] ++
       f [m+3, 4*m+13, 5*m+20, 4*m+15, m+4, 4*m+17]) ∨
    ∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x ∈ f (row1 m i)

private theorem v1 (m x : ℤ) (hm : 0 ≤ m) :
    has1 id m x ↔ 0 ≤ x ∧ x < 6*m+24 := by
  simp [has1, row1, and_or_left, exists_or]
  have h0 := hit m (1) (1) x (by decide)
  have h1 := hit m (5*m+24) (1) x (by decide)
  have h2 := hit m (4*m+4) (-2) x (by decide)
  have h3 := hit m (4*m+20) (1) x (by decide)
  have h4 := hit m (m+6) (1) x (by decide)
  have h5 := hit m (4*m+5) (-2) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0, h1, h2, h3, h4, h5]
  omega

private theorem e1 (m x : ℤ) (hm : 0 ≤ m) :
    has1 edges m x ↔ 3*m+7 ≤ x ∧ x < 9*m+37 ∧ (x < 4*m+7 ∨ 4*m+9 < x) ∧ (x < 5*m+22 ∨ 5*m+24 < x) := by
  simp [has1, row1, edges, List.zipWith, and_or_left, exists_or]
  have h0 := hit m (5*m+25) (2) x (by decide)
  have h1 := hit m (9*m+28) (-1) x (by decide)
  have h2 := hit m (8*m+24) (-1) x (by decide)
  have h3 := hit m (5*m+26) (2) x (by decide)
  have h4 := hit m (5*m+11) (-1) x (by decide)
  have h5 := hit m (4*m+6) (-1) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0, h1, h2, h3, h4, h5]
  omega

def row2 (m i : ℤ) : List ℤ :=
  [0 + i, 5*m+16 + i, 4*m+12 - 2*i, 4*m+13 + i, m+4 + i, 4*m+11 - 2*i]

def has2 (f : List ℤ → List ℤ) (m x : ℤ) : Prop :=
  x ∈ (f [2*m+12, 5*m+13, 2*m+11, 2*m+4, m+3, 6*m+16] ++
       f [6*m+17, 2*m+9, m, 2*m+5, m+1, 2*m+10] ++
       f [m+2, 2*m+6, 5*m+14, 2*m+7, 5*m+15, 2*m+8]) ∨
    ∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x ∈ f (row2 m i)

private theorem v2 (m x : ℤ) (hm : 0 ≤ m) :
    has2 id m x ↔ 0 ≤ x ∧ x < 6*m+18 := by
  simp [has2, row2, and_or_left, exists_or]
  have h0 := hit m (0) (1) x (by decide)
  have h1 := hit m (5*m+16) (1) x (by decide)
  have h2 := hit m (4*m+12) (-2) x (by decide)
  have h3 := hit m (4*m+13) (1) x (by decide)
  have h4 := hit m (m+4) (1) x (by decide)
  have h5 := hit m (4*m+11) (-2) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h1, h2, h3, h4, h5]
  omega

private theorem e2 (m x : ℤ) (hm : 0 ≤ m) :
    has2 edges m x ↔ 3*m+5 ≤ x ∧ x < 9*m+29 ∧ (x < 4*m+12 ∨ 4*m+14 < x) ∧ (x < 7*m+16 ∨ 7*m+18 < x) := by
  simp [has2, row2, edges, List.zipWith, and_or_left, exists_or]
  have h0 := hit m (5*m+16) (2) x (by decide)
  have h1 := hit m (9*m+28) (-1) x (by decide)
  have h2 := hit m (8*m+25) (-1) x (by decide)
  have h3 := hit m (5*m+17) (2) x (by decide)
  have h4 := hit m (5*m+15) (-1) x (by decide)
  have h5 := hit m (4*m+11) (-1) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0, h1, h2, h3, h4, h5]
  omega

/-- Singleton and edge sets in all three residue classes. -/
theorem label_sets (m x : ℤ) (hm : 0 ≤ m) :
    (has0 id m x ↔ 0 ≤ x ∧ x < 6*m+30) ∧
    (has0 edges m x ↔ 3*m+12 ≤ x ∧ x < 9*m+45 ∧ (x < 4*m+17 ∨ 4*m+19 < x)) ∧
    (has1 id m x ↔ 0 ≤ x ∧ x < 6*m+24) ∧
    (has1 edges m x ↔ 3*m+7 ≤ x ∧ x < 9*m+37 ∧ (x < 4*m+7 ∨ 4*m+9 < x) ∧ (x < 5*m+22 ∨ 5*m+24 < x)) ∧
    (has2 id m x ↔ 0 ≤ x ∧ x < 6*m+18) ∧
    (has2 edges m x ↔ 3*m+5 ≤ x ∧ x < 9*m+29 ∧ (x < 4*m+12 ∨ 4*m+14 < x) ∧ (x < 7*m+16 ∨ 7*m+18 < x)) :=
  ⟨v0 m x hm, e0 m x hm, v1 m x hm, e1 m x hm, v2 m x hm, e2 m x hm⟩

end NumberCube.EvenSix
