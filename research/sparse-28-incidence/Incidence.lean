import Std

/- Arithmetic consequences of the edge counts in the note. The graph lemmas,
   catalogue generation and the enumeration of masks are external. -/
namespace Incidence

theorem sixteen (a : Nat) (cap : a ≤ 5) (degree : 54 ≤ 16*a)
    (fours : a = 4 → 54 < 16*3+6)
    (neighbors : a = 5 → 27 ≥ 16+3*4) : False := by omega

theorem twoFives (f : Nat) (sum : 74 ≤ 4*18+f)
    (independent : 3 ≤ f → 37 ≥ 28+2*5) : f = 2 := by omega

def columnCap : Nat → Nat
  | 1 => 1 | 2 => 6 | 3 => 11 | 4 => 16 | 5 => 19
  | 6 => 22 | 7 => 23 | 8 => 24 | _ => 0

theorem covered (s : Nat) (pos : 1 ≤ s) (upper : s ≤ 8) :
    columnCap s < 4 * min s 6 + 1 := by
  have check : ∀ i : Fin 9, 1 ≤ i.val → columnCap i.val < 4 * min i.val 6 + 1 := by
    decide +kernel
  exact check ⟨s, by omega⟩ pos

theorem denseCore (h t : Nat) (cap : 86 ≤ 4*19+h) (sum : 45+t ≤ 56)
    (six : h = 10 → 126*t ≥ 7*210) : 11 ≤ h := by omega

theorem outside (sum : Nat) (count : 86 = 11*5+sum) : 3*8 < sum := by omega

theorem largeLight (w hits : Nat) (floor : 60 ≤ w)
    (budget : 3*hits + 2*w ≤ 9*22) : hits ≤ 26 := by omega

theorem nineLight (long short : Nat) (owners : long+short=9)
    (cost : 61 ≤ 8*long+5*short) : 2*long+4*short < 25 := by omega

theorem triple (cross inner center : Nat) (boundary : cross ≤ 12)
    (mantel : inner ≤ 36) (degree : center ≤ 5) :
    11*cross + inner + 11*center < 4*66 := by omega

theorem intervals (x y : Nat) (left : 2*x+49 ≤ 152) (right : 2*y+62 ≤ 162) :
    x ≤ 51 ∧ y ≤ 50 := by omega

theorem independentNine (p m w : Nat) (count : p ≤ 9) (lower : 45 ≤ m)
    (light : 62 ≤ w) (cap : 2*m+w+1 ≤ 8*18+p) :
    p = 9 ∧ m = 45 ∧ w = 62 ∧ 2*m+w+1 = 8*18+p := by omega

theorem componentBound (p f d : Nat) (pos : 0 < f)
    (cross : p*f ≤ (2*d-2)*f) : p ≤ 2*d-2 := by
  exact Nat.le_of_mul_le_mul_right cross pos

theorem smallComponent (s e D C : Nat) (size : s ≤ 3)
    (edges : 4*e ≤ 10*s) (loss : 18 ≤ 2*D+s)
    (count : C+D = 19+e) (fees : 22 ≤ C) : False := by omega

theorem largeComponent (s e : Nat) (size : 4 ≤ s ∧ s ≤ 5)
    (edges : 4*e ≤ (10+s)*s) (four : s = 4 → 16 ≤ e)
    (five : s = 5 → 19 ≤ e) : False := by
  have cases : s = 4 ∨ s = 5 := by omega
  rcases cases with h | h <;> subst s <;> omega

#print axioms sixteen
#print axioms twoFives
#print axioms covered
#print axioms denseCore
#print axioms outside
#print axioms largeLight
#print axioms nineLight
#print axioms triple
#print axioms intervals
#print axioms independentNine
#print axioms componentBound
#print axioms smallComponent
#print axioms largeComponent
end Incidence
