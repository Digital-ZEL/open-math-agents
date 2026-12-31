import Std

namespace Incidences

/- The rows outside a seed of size k pay their weight and their links to the seed.
   The upper bound on total cost uses the degree cap nine. -/
theorem four (W p total : Nat) (small : W ≤ 63)
    (capacity : total + 2*p ≤ W + 36) (extend : 14*16 ≤ 14*p + total) :
    11 ≤ p := by omega

theorem three (W p total : Nat) (small : W ≤ 63)
    (capacity : total + 2*p ≤ W + 27) (extend : 15*11 ≤ 15*p + total) :
    6 ≤ p := by omega

theorem twoOnes (W a b c total : Nat) (small : W ≤ 63) (rows : a+b+c=16)
    (capacity : total ≤ W + 14) (cost : 4*a+5*b+6*c ≤ total) :
    3 ≤ a ∧ (a ≤ 4 → 11 ≤ b) := by omega

theorem scarceFives (u v b : Nat) (contacts : b ≤ u+v)
    (first : u+4+1 ≤ 9) (second : v+4+1 ≤ 9) (many : 11 ≤ b) : False := by omega

theorem tripleMiss (hits misses count earlier capacity : Nat)
    (clique : earlier + misses ≤ 2) (split : count=hits+misses)
    (limited : hits ≤ capacity) : count+earlier ≤ capacity+2 := by omega

theorem rankSeven (sum common removedMax : Nat)
    (floor : 16+7+common+removedMax ≤ sum+1) :
    common + removedMax + 22 ≤ sum := by omega

/- Eight independent rows share a column. Drop two more columns whose
   overlaps with the first are h and j, the two largest. -/
theorem twoOmissions (sum h j : Nat)
    (pairs : sum ≤ 8+h+7*j) (test : 16+8+h+j ≤ sum) (top : j ≤ h) :
    sum ≤ 8+h+7*min h (sum-24-h) := by omega

theorem threeHits (h j : Nat) (pairs : 30 ≤ 8+h+7*j)
    (test : 16+8+h+j ≤ 30) : h ≤ 3 := by omega

/- An exact balancing inequality. For any integer x ≥ 0 the convex
   function choose(x,2) lies above its secant through q and q+1. -/
theorem secant (x q : Int) : 0 ≤ (x-q)*(x-q-1) := by
  by_cases h : x ≤ q
  · rw [← Int.neg_mul_neg (x-q) (x-q-1)]
    exact Int.mul_nonneg (by omega) (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem balance (xs : List Int) (q : Int) :
    0 ≤ (xs.map fun x => (x-q)*(x-q-1)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Int.add_nonneg (secant x q) ih

theorem extendiblePair (u v left right slots : Nat)
    (first : u ≤ left) (second : v ≤ right) (disjoint : left+right ≤ slots) :
    u+v ≤ slots := by omega

theorem sixLight (e h p : Nat) (sum : 96 ≤ 6*e+h)
    (room : h+2*p+14 ≤ 54) (least : 7 ≤ p) : 12 ≤ e := by omega

theorem sevenLight (e h p : Nat) (sum : 336 ≤ 21*e+6*h+p)
    (room : h+2*p+18 ≤ 63) (least : 8 ≤ p) : 8 ≤ e := by omega

theorem forbidden (W : Nat) (incidence : 62 ≤ W)
    (first : W ≠ 62) (second : W ≠ 63) : 64 ≤ W := by omega

theorem endpoints (E m W s : Nat) (decompose : E=9+m+W)
    (shortfall : W+s=72) (degree : 2*m+W ≤ 162) (improved : 64 ≤ W) :
    m+73 ≤ E ∧ s ≤ 8 ∧ m ≤ 49 := by omega

theorem fullNeighbor (sizes : List Nat) (len : sizes.length=9)
    (total : 64 ≤ sizes.sum) : ∃ d ∈ sizes, 8 ≤ d := by
  apply Classical.byContradiction
  intro h
  have small : ∀ d ∈ sizes, d ≤ 7 := by
    intro d mem
    have hn : ¬ 8 ≤ d := fun big => h ⟨d, mem, big⟩
    omega
  have aux : ∀ xs : List Nat, (∀ d ∈ xs, d ≤ 7) → xs.sum ≤ 7*xs.length := by
    intro xs
    induction xs with
    | nil => simp
    | cons a xs ih =>
      intro bounds
      have ha := bounds a (by simp)
      have tail := ih (fun d hd => bounds d (by simp [hd]))
      simp only [List.sum_cons, List.length_cons]
      omega
  have result := aux sizes small
  omega

theorem incidenceFloor (W D excess : Nat) (budget : D ≤ 12)
    (sum : W+D=72+excess) (a : W ≠ 60) (b : W ≠ 61) (c : W ≠ 62) (d : W ≠ 63) :
    64 ≤ W := by omega

theorem finalCeiling (E m W s : Nat) (decomp : E=9+m+W)
    (upper : E ≤ 122) (incidence : 64 ≤ W)
    (shortfall : s+W=72) (ten : E=121 → s≤7) (eight : E=122 → s≤5) :
    m ≤ 47 := by omega

theorem seven (r k : Nat) (order : k ≤ r) (budget : r ≤ 5) (total : r+k ≤ 8)
    (a : ¬ (r=5 ∧ k=3)) (b : ¬ (r=4 ∧ k=4)) (c : ¬ (r=5 ∧ k=2)) :
    r+k ≤ 7 ∧ (r+k=7 → r=4 ∧ k=3) := by omega

theorem fiveSupport (x y z u h s a : Nat)
    (ones : 2*x+2*y+u+h+2*a=16)
    (extra : x+2*y+u+z+2*(h+s+a)=14) :
    x=2+h+2*s+z := by omega

theorem starCount (x h s z : Nat)
    (count : x=2+h+2*s+z) (bound : x ≤ 5+s) (edges : h+s=3) :
    z=0 ∧ x=5+s := by omega

theorem threeCheapest (a b c d e : Nat)
    (triple : 10 ≤ a+b+c) (h : a≤b) (i : b≤c) (j : c≤d) (k : d≤e) :
    18 ≤ a+b+c+d+e ∧ 14 ≤ a+b+c+d ∧
    (a+b+c+d+e = 18 → a ≤ 2 → a = 2 ∧ b = 4 ∧ c = 4 ∧ d = 4 ∧ e = 4) := by omega

theorem noFive (a b c : Nat) (independent : 10 ≤ a+b+c)
    (x : a+5≤8) (y : b+5≤8) (z : c+5≤8) : False := by omega

theorem noTwoTwos (neighbors : Nat) (capacity : neighbors ≤ 6+6)
    (cover : 13 ≤ neighbors) : False := by omega

theorem smallTypes (a b c : Nat) (count : a+b+c=15)
    (sum : 2*a+3*b+4*c=56) (twos : a≠2) :
    (a=1 ∧ b=2 ∧ c=12) ∨ (a=0 ∧ b=4 ∧ c=11) := by omega

theorem pairCount (k n : Nat) (bounds : 4*k ≤ n ∧ n ≤ 8*k)
    (size : n=11 ∨ n=12) : k=2 ∨ k=3 := by omega

end Incidences

#print axioms Incidences.four
#print axioms Incidences.three
#print axioms Incidences.twoOnes
#print axioms Incidences.scarceFives
#print axioms Incidences.tripleMiss
#print axioms Incidences.rankSeven
#print axioms Incidences.twoOmissions
#print axioms Incidences.threeHits
#print axioms Incidences.secant
#print axioms Incidences.balance
#print axioms Incidences.extendiblePair
#print axioms Incidences.sixLight
#print axioms Incidences.sevenLight
#print axioms Incidences.forbidden
#print axioms Incidences.endpoints
#print axioms Incidences.fullNeighbor
#print axioms Incidences.incidenceFloor
#print axioms Incidences.finalCeiling
#print axioms Incidences.seven
#print axioms Incidences.fiveSupport
#print axioms Incidences.starCount
#print axioms Incidences.threeCheapest
#print axioms Incidences.noFive
#print axioms Incidences.noTwoTwos
#print axioms Incidences.smallTypes
#print axioms Incidences.pairCount
