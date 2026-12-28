import Shifted

namespace NumberCube.SixNine

/-- One nine-cycle and m six-cycles. The flag selects the labeling with a gap. -/
def nine (gap : Bool) (m : ℤ) : List ℤ :=
  if gap then [4*m+3,4*m+6,4*m+4,m,2*m+2,2*m+1,5*m+7,4*m+5,5*m+8]
  else [2*m+5,2*m+1,5*m+6,2*m+2,5*m+7,2*m+3,6*m+8,2*m+4,m]

def six (gap : Bool) (m i : ℤ) : List ℤ :=
  if gap then [i,5*m+9+i,4*m+1-2*i,4*m+7+i,m+1+i,4*m+2-2*i]
  else [i,5*m+8+i,4*m+4-2*i,4*m+6+i,m+1+i,4*m+5-2*i]

def edges (L : List ℤ) : List ℤ :=
  List.zipWith (· + ·) L (L.drop 1 ++ L.take 1)

def occurs (f : List ℤ → List ℤ) (gap : Bool) (m x : ℤ) : Prop :=
  x ∈ f (nine gap m) ∨ ∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x ∈ f (six gap m i)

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

set_option maxHeartbeats 10000000

private theorem v0 (m x : ℤ) (hm : 0 ≤ m) :
    occurs id false m x ↔ 0 ≤ x ∧ x < 6*m+9 := by
  simp [occurs, nine, six, and_or_left, exists_or]
  have h0 := hit m (0*m+0) (1) x (by decide)
  have h1 := hit m (5*m+8) (1) x (by decide)
  have h2 := hit m (4*m+4) (-2) x (by decide)
  have h3 := hit m (4*m+6) (1) x (by decide)
  have h4 := hit m (1*m+1) (1) x (by decide)
  have h5 := hit m (4*m+5) (-2) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h1,h2,h3,h4,h5]
  omega

private theorem v1 (m x : ℤ) (hm : 0 ≤ m) :
    occurs id true m x ↔ 0 ≤ x ∧ x < 6*m+9 := by
  simp [occurs, nine, six, and_or_left, exists_or]
  have h0 := hit m (0*m+0) (1) x (by decide)
  have h1 := hit m (5*m+9) (1) x (by decide)
  have h2 := hit m (4*m+1) (-2) x (by decide)
  have h3 := hit m (4*m+7) (1) x (by decide)
  have h4 := hit m (1*m+1) (1) x (by decide)
  have h5 := hit m (4*m+2) (-2) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h1,h2,h3,h4,h5]
  omega

private theorem e0 (m x : ℤ) (hm : 0 ≤ m) :
    occurs edges false m x ↔ 3*m+4 ≤ x ∧ x < 9*m+13 := by
  simp [occurs, nine, six, edges, List.zipWith, and_or_left, exists_or]
  have h0 := hit m (5*m+8) (2) x (by decide)
  have h1 := hit m (9*m+12) (-1) x (by decide)
  have h2 := hit m (8*m+10) (-1) x (by decide)
  have h3 := hit m (5*m+7) (2) x (by decide)
  have h4 := hit m (5*m+6) (-1) x (by decide)
  have h5 := hit m (4*m+5) (-1) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0,h1,h2,h3,h4,h5]
  omega

private theorem e1 (m x : ℤ) (hm : 0 ≤ m) :
    occurs edges true m x ↔ 3*m+2 ≤ x ∧ x < 9*m+14 ∧ (x < 5*m+5 ∨ 5*m+7 < x) := by
  simp [occurs, nine, six, edges, List.zipWith, and_or_left, exists_or]
  have h0 := hit m (5*m+9) (2) x (by decide)
  have h1 := hit m (9*m+10) (-1) x (by decide)
  have h2 := hit m (8*m+8) (-1) x (by decide)
  have h3 := hit m (5*m+8) (2) x (by decide)
  have h4 := hit m (5*m+3) (-1) x (by decide)
  have h5 := hit m (4*m+2) (-1) x (by decide)
  norm_num at h0 h1 h2 h3 h4 h5
  ring_nf at *
  rw [h0,h1,h2,h3,h4,h5]
  omega

/-- Both permutations and both adjacent-sum sets, for arbitrarily many six-cycles. -/
theorem label_sets (m x : ℤ) (hm : 0 ≤ m) :
    (occurs id false m x ↔ 0 ≤ x ∧ x < 6*m+9) ∧
    (occurs id true m x ↔ 0 ≤ x ∧ x < 6*m+9) ∧
    (occurs edges false m x ↔ 3*m+4 ≤ x ∧ x < 9*m+13) ∧
    (occurs edges true m x ↔ 3*m+2 ≤ x ∧ x < 9*m+14 ∧ (x < 5*m+5 ∨ 5*m+7 < x)) :=
  ⟨v0 m x hm, v1 m x hm, e0 m x hm, e1 m x hm⟩

end NumberCube.SixNine
