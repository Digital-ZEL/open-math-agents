import ThetaLabels

namespace NumberCube.Theta
open NumberCube.AffineCover
set_option maxHeartbeats 10000000
set_option maxRecDepth 4096

/-- A position is encoded as 25*x + 5*y + z. A line is encoded by its axis
    followed by the two retained coordinates in their original order. -/
def positions : List Nat := [43, 32, 48, 49, 39, 37, 93, 92, 77, 76, 81, 84, 9, 7, 41, 116, 119, 104, 54, 53, 58, 108, 113, 13, 11, 21, 71, 72, 122, 120, 95, 85, 60, 65, 15, 0, 25, 30]
def pick : List Nat := [23, 24, 14, 12, 43, 17, 2, 1, 6, 44, 29, 27, 31, 46, 19, 70, 39, 3, 61, 71, 72, 28, 11, 54, 36, 37, 47, 45, 69, 67, 62, 63, 53, 50, 55, 5, 59, 34, 57, 32, 68, 42, 65, 41, 66, 9, 51, 7, 16, 73, 49, 4, 60, 38, 8, 48, 13, 52, 26, 21, 64, 22, 74, 20, 40, 10, 35, 15, 25, 0, 30, 56, 33, 18, 58]

def lineAt (p d : Nat) : Nat :=
  if d = 0 then p%25 else if d = 1 then 25 + 5*(p/25) + p%5 else 50 + p/5

def incident (l : Nat) :=
  (List.range 38).filter (fun i => lineAt (positions.getD i 125) (l/25) == l)

def terms (k : Nat) : List Nat :=
  if k < 36 then [k+2]
  else if k < 72 then
    let i := k-34
    [i, if i = 5 ∨ i = 13 ∨ i = 37 then 1 else i+1]
  else [0, if k = 72 then 2 else if k = 73 then 6 else 14]

def incidence (k : Nat) : Bool :=
  let l := pick.getD k 75
  decide (l < 75 ∧ (incident l = terms k ∨ incident l = (terms k).reverse))

theorem embedded : positions.length = 38 ∧ positions.Nodup ∧
    (∀ p ∈ positions, p < 125) ∧ ∀ k : Fin 75, incidence k.val = true := by
  decide +kernel

def sumOn (d : Seed) (u v : Int) (is' : List Nat) : Int :=
  (is'.map (fun i => (vertex d i).val u v)).sum

private theorem sum_terms (d : Seed) (u v : Int) (k : Nat) :
    sumOn d u v (terms k) = (fixed d k).val u v := by
  unfold terms fixed
  split
  · simp [sumOn]
  · split <;> simp [sumOn]

def Placed (q t : Int) : Prop :=
  ∃ (d : Seed) (u v : Int), 0 ≤ u ∧ 0 ≤ v ∧ u+v = q ∧
    ∀ z : Int, t ≤ z → z < t+75+12*q →
      (∃ l, l < 75 ∧ z = sumOn d u v (incident l)) ∨
      ∃ b k i, k < 12 ∧ 0 ≤ i ∧ i < count b u v ∧
        z = (moving d b k).start.val u v + (moving d b k).step*i

/-- The actual 5-cube and q companion hexagons, without a choice of outer embedding. -/
theorem placed (q t : Int) (hq : 0 ≤ q) (ht : 1 ≤ t) (h : t ≤ 3*q+25) :
    Placed q t := by
  obtain ⟨d,u,v,hu,hv,he,hits⟩ := coverage q t hq ht h
  refine ⟨d,u,v,hu,hv,he,?_⟩
  intro z lo hi
  rcases hits z lo hi with ⟨k,hk,hz⟩|other
  · have hp := embedded.2.2.2 ⟨k,hk⟩
    simp only [incidence,decide_eq_true_eq] at hp
    refine Or.inl ⟨_,hp.1,?_⟩
    change z = (fixed d k).val u v at hz
    rw [hz,← sum_terms]
    rcases hp.2 with h'|h'
    · rw [h']
    · rw [h']
      simp [sumOn,List.map_reverse]
  · exact Or.inr other

end NumberCube.Theta
