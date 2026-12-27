import Mathlib.Data.Fin.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod
namespace NumberCube.Geometry

abbrev Pt (A : Type) := A × A × A

def pr {A : Type} (d : Fin 3) (p : Pt A) : A × A :=
  if d.val = 0 then (p.2.1,p.2.2) else if d.val = 1 then (p.1,p.2.2) else (p.1,p.2.1)

def onLine {A I : Type} (v : I → Pt A) (d : Fin 3) (i j : I) : Prop :=
  ∀ t, pr d (v t) = pr d (v i) ↔ t = i ∨ t = j

def IsRing {A I : Type} (v : I → Pt A) (next : I → I) : Prop :=
  ∀ i, (∃ d, onLine v d i i) ∧ (∃ d, onLine v d i (next i))

def cycleStep (b i : ℕ) : ℕ :=
  if i < 22 then (i+1)%22
  else if i < 37 then 22+(i-22+1)%15
  else if i < 37+12*b then 37+(i-37)/4*4+(i-37+1)%4
  else 37+12*b+(i-(37+12*b))/6*6+(i-(37+12*b)+1)%6

def nextCenter (b : ℕ) (i : Fin (37+12*b+6*(b*(b+3)))) : Fin (37+12*b+6*(b*(b+3))) :=
  ⟨cycleStep b i.val,by unfold cycleStep; split_ifs <;> omega⟩

def nextHex (q : ℕ) (i : Fin (6*q)) : Fin (6*q) :=
  ⟨i.val/6*6+(i.val+1)%6,by omega⟩

end NumberCube.Geometry
