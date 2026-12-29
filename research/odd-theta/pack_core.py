"""Produce the finite geometry theorem and transfer abstract mark coverage."""
from pathlib import Path
from theta import data
from audit import lines

def generate():
    pts = data()["points"]
    ids = [(x*5+y)*5+z for x,y,z in pts]
    table = {}
    for i,p in enumerate(pts):
        for d,x,y in lines(p):
            table.setdefault(25*d+5*x+y,[]).append(i)
    order = [(i,) for i in range(2,38)]
    order += [(i,1 if i in (5,13,37) else i+1)for i in range(2,38)]
    order += [(0,i)for i in (2,6,14)]
    inv = {tuple(row):k for k,row in table.items()}
    picks = [inv[tuple(sorted(k))] for k in order]
    require = sorted(picks)==list(range(75)) and len(set(ids))==38 and max(ids)<125
    if not require:
        raise ValueError("theta placement")
    return """import ThetaLabels

namespace NumberCube.Theta
open NumberCube.AffineCover
set_option maxHeartbeats 10000000
set_option maxRecDepth 4096

/-- A position is encoded as 25*x + 5*y + z. A line is encoded by its axis
    followed by the two retained coordinates in their original order. -/
def positions : List Nat := """+str(ids)+"""
def pick : List Nat := """+str(picks)+"""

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
"""

if __name__=="__main__":
    (Path(__file__).resolve().parent/"lean"/"ThetaCore.lean").write_text(generate())
