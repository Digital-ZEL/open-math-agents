import Std

namespace Minimum
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

/- The graph reductions and enumeration are external. These lemmas check
   consequences of the numerical hypotheses used in the proof. -/
theorem noThird (t x y z : Nat) (ht : 4 ≤ t)
    (hx : t ≤ x+1) (hy : t ≤ y+1) (hz : t ≤ z+1)
    (budget : x+y+z ≤ 2*t) : False := by omega

theorem noFive (t w : Nat) (ht : 6 ≤ t) (low : 5*(t-1) ≤ w)
    (budget : w ≤ 4*t) : False := by omega

theorem marked (t r k : Nat) (large : 4 ≤ t) (lo : t ≤ k+1)
    (order : k ≤ r) (budget : r+k ≤ 2*t) :
    (r=t+1 ∧ k=t-1) ∨ (r=t ∧ k=t) ∨ (r=t ∧ k=t-1) ∨
    (r=t-1 ∧ k=t-1) := by omega

theorem omitted (t x y z : Nat) (hx : t ≤ x+1) (hy : t ≤ y+1)
    (split : x+y+z=2*t) : z ≤ 2 := by omega

theorem isolatedEdge (u v z : Nat) (hu : u=1) (hv : v ≤ 4)
    (miss : 9 ≤ u+v+z) (edge : z ≤ 2) : False := by omega

theorem isolatedCount (t f : Nat) (s : t ≤ 9+1) (size : f ≤ 2*t)
    (union : 9+5+8 ≤ f) : False := by omega

theorem twelve (b c x y z : Nat) (budget : c+2*b ≤ 96)
    (pair : 16 ≤ b+x+y+1) (nonedge : 16 ≤ b+2*z)
    (total : x+y+14*z ≤ c) : 6 ≤ b := by omega

theorem cross (s m u v : Nat) (sum : s+u+v=m) (six : 16 ≤ s)
    (ordered : s ≤ 6*u ∧ u ≤ v) : 22 ≤ m := by omega

theorem double17 (a b : Nat) (d : a+b=7) (cap : a ≤ 3)
    (freq : b ≤ 4) : a=3 ∧ b=4 := by omega

#print axioms noThird
#print axioms noFive
#print axioms marked
#print axioms omitted
#print axioms isolatedEdge
#print axioms isolatedCount
#print axioms twelve
#print axioms cross
#print axioms double17

/- Enumerate triples (f,b,a) from the cut inequalities, with t fixed. -/
def floors : List Nat := [0,0,0,0,0,0,0,0,0,0,0,1,6,10,16,19,22,25,31]

def scan (t : Nat) : List (Nat × Nat × Nat) :=
  ((List.range (min (2*t) 18)).map (· + 1)).flatMap fun f =>
    let p := 28-f
    (List.range (f*f/4+1)).filterMap fun b =>
      let c := 9*f-2*t-2*b
      let a := 126-t-b-c
      let q := 2*a/p
      let r := 2*a%p
      if (floors[f]?.getD 0 ≤ b) ∧ (2*t+2*b ≤ 9*f) ∧ (p ≤ 2*a) ∧
         (p*(t-1)+2*(2*t-f)+2*b ≤ 16*t) ∧
         ((p-r)*q*q+r*(q+1)^2 ≤ a*(20-f))
      then some (f,b,a) else none

theorem scan4 : scan 4 = [(8,0,58),(8,1,59),(8,2,60)] := by decide +kernel
theorem scan5 : scan 5 = [(9,0,50),(9,1,51),(10,0,41),(10,1,42),(10,2,43),(10,3,44),(10,4,45)] := by decide +kernel
theorem scan6 : scan 6 = [(10,0,42),(10,1,43),(11,1,34),(11,2,35),(11,3,36),(11,4,37),(12,6,30),(12,7,31),(12,8,32)] := by decide +kernel
theorem scan7 : scan 7 = [(11,1,35),(11,2,36),(12,6,31)] := by decide +kernel
theorem scan8 : scan 8 = [(16,22,12)] := by decide +kernel
theorem scan9 : scan 9 = [(17,25,7),(18,32,5)] := by decide +kernel
theorem scan10 : scan 10 = [(18,31,5)] := by decide +kernel
theorem scan11 : scan 11 = [] := by decide +kernel
#print axioms scan4
#print axioms scan5
#print axioms scan6
#print axioms scan7
#print axioms scan8
#print axioms scan9
#print axioms scan10
#print axioms scan11

def labels := List.range 28
def weight (m : Nat) : Nat := (labels.filter fun i => m.testBit i).length

def graphOK (g : List Nat) (e : Nat) : Bool :=
  g.length == 28 && (g.map weight).sum == 2*e && (g.map weight).contains 9 &&
  labels.all fun i =>
    let a := g[i]?.getD 0
    a < 2^28 && weight a ≤ 9 && !(a.testBit i) &&
    labels.all fun j =>
      let b := g[j]?.getD 0
      i == j || ((a.testBit j == b.testBit i) && (a.testBit j == ((a &&& b) == 0)))

def cost (g : List Nat) (h : Nat) : Nat :=
  ((labels.filter fun i => h.testBit i).map fun i =>
    ((labels.filter fun j => decide (i < j) && h.testBit j && (g[i]?.getD 0).testBit j).length)).sum

def halfOK (g : List Nat) (h : Nat) : Bool :=
  h < 2^28 && weight h == 14 && cost g h ≤ 15

theorem certify (g : List Nat) (e h : Nat) (ok : graphOK g e && halfOK g h) :
    graphOK g e = true ∧ ∃ s, s < 2^28 ∧ weight s = 14 ∧ cost g s ≤ 15 := by
  simp only [halfOK, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  exact ⟨ok.1, h, ok.2.1.1, ok.2.1.2, ok.2.2⟩
#print axioms certify
end Minimum
