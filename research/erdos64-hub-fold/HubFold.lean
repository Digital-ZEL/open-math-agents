import Std
namespace HubFold
def pairs4 : List (List Nat × List Nat) := [
  ([2, 3, 6, 7], [3, 4, 5, 6]),
  ([2, 5, 6, 7], [3, 4, 5, 6]),
  ([3, 4, 5, 6], [2, 3, 6, 7]),
  ([3, 4, 5, 6], [2, 5, 6, 7]),
  ([3, 4, 5, 6], [4, 5, 6, 7]),
  ([3, 4, 5, 6, 7, 8], [4, 5, 6, 7, 8, 9]),
  ([3, 4, 5, 6, 8, 9], [4, 5, 6, 7, 8]),
  ([4, 5, 6, 7], [3, 4, 5, 6]),
  ([4, 5, 6, 7, 8], [3, 4, 5, 6, 8, 9]),
  ([4, 5, 6, 7, 8, 9], [3, 4, 5, 6, 7, 8])
]

def pairs8 : List (List Nat × List Nat) := [
  ([2, 3, 7, 10, 11, 12, 13, 14], [2, 6, 7, 9, 10, 11, 12, 13]),
  ([2, 6, 7, 9, 10, 11, 12, 13], [2, 3, 7, 10, 11, 12, 13, 14]),
  ([2, 6, 7, 9, 10, 11, 12, 13], [3, 4, 5, 10, 11, 12, 13, 14]),
  ([2, 6, 7, 9, 10, 11, 12, 13], [3, 5, 8, 10, 11, 12, 13, 14]),
  ([2, 6, 7, 9, 10, 11, 12, 13], [3, 7, 8, 10, 11, 12, 13, 14]),
  ([3, 4, 5, 8, 11, 12, 14, 15], [5, 6, 8, 9, 10, 11, 12, 15]),
  ([3, 4, 5, 10, 11, 12, 13, 14], [2, 6, 7, 9, 10, 11, 12, 13]),
  ([3, 5, 8, 10, 11, 12, 13, 14], [2, 6, 7, 9, 10, 11, 12, 13]),
  ([3, 7, 8, 10, 11, 12, 13, 14], [2, 6, 7, 9, 10, 11, 12, 13]),
  ([4, 5, 6, 9, 10, 11, 12, 14, 15], [5, 6, 8, 9, 10, 11, 12, 15]),
  ([4, 5, 6, 9, 11, 12, 14, 15], [5, 6, 8, 9, 10, 11, 12, 15]),
  ([4, 5, 8, 9, 11, 12, 14, 15], [5, 6, 8, 9, 10, 11, 12, 15]),
  ([5, 6, 8, 9, 10, 11, 12, 15], [3, 4, 5, 8, 11, 12, 14, 15]),
  ([5, 6, 8, 9, 10, 11, 12, 15], [4, 5, 6, 9, 10, 11, 12, 14, 15]),
  ([5, 6, 8, 9, 10, 11, 12, 15], [4, 5, 6, 9, 11, 12, 14, 15]),
  ([5, 6, 8, 9, 10, 11, 12, 15], [4, 5, 8, 9, 11, 12, 14, 15])
]

def hit (A : List Nat) (m offset : Nat) : Bool :=
  A.any fun x => A.any fun y =>
    let t := (x+y+offset)%(6*m)
    t == 2*m || t == 4*m

def coverage (m : Nat) (s : List Nat × List Nat) : Bool :=
  (List.range (3*m)).all fun p =>
    hit s.1 m (2*p) || hit s.2 m (9*m-2*p)

-- Numerical endpoints after the monotonicity and differentiation steps.
-- First two expressions are cleared at q = 309/500. The list checks
-- (2000*c)^c <= (191*(c+2))^c * (c+1)^(c+1).
def cutNumbers : Bool :=
  (1000*(2*309^3 + 2*309^2*500 + 500^3) < 191*2*500^3 + 3000*309*500^2) &&
  (2000*309*(500^2 - 309^2) < 191*4*500^3) &&
  (2000^2 ≤ 2*(191*8)^2) &&
  ([1,3,4,5] : List Nat).all (fun c =>
    decide ((2000*c)^c ≤ (191*(c+2))^c * (c+1)^(c+1)))

-- Adding two changes of the same quotient parity gives a multiple of 2g.
theorem doubled (g a b x y : Int) (hx : x=a*g) (hy : y=b*g)
    (even : 2 ∣ a+b) : 2*g ∣ x+y := by
  obtain ⟨z,hz⟩ := even
  refine ⟨z,?_⟩
  rw [hx,hy,← Int.add_mul,hz,Int.mul_assoc,Int.mul_comm z g,← Int.mul_assoc]

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem cases4 : pairs4.length = 10 ∧ pairs4.all (coverage 4) = true := by decide +kernel
theorem cases8 : pairs8.length = 16 ∧ pairs8.all (coverage 8) = true := by decide +kernel

-- Count cycles in ascending order of candidate length.
-- If the smallest length is a, the next length is 2a.
def mass (a : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x*a + mass (2*a) xs

theorem packing (a B : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ B) :
    mass a xs + B*a ≤ B*a * 2^xs.length := by
  induction xs generalizing a with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx := Nat.mul_le_mul_right a (h x (by simp))
    have ht := ih (2*a) (by intro y hy; exact h y (by simp [hy]))
    rw [mass,List.length_cons,Nat.pow_succ, Nat.mul_comm (2^xs.length) 2, ← Nat.mul_assoc]
    all_goals
      rw [Nat.mul_comm 2 a, ← Nat.mul_assoc B a 2, Nat.mul_comm a 2] at ht
      omega

theorem certificate :
    (∀ (a B : Nat) (xs : List Nat), (∀ x ∈ xs, x ≤ B) →
      mass a xs + B*a ≤ B*a * 2^xs.length) ∧
    (∀ f t x : Nat, 1 ≤ t → f ≤ 4*(4*t+t) → x ≤ 5*f+4*t+1 → x ≤ 105*t) ∧
    (∀ T d z : Nat, 9*T ≤ d → d ≤ 10*T → z ≤ 2*T →
      5*T ≤ d-z ∧ d+z ≤ 12*T) ∧
    cutNumbers = true ∧
    (∀ g a b x y : Int, x=a*g → y=b*g → 2 ∣ a+b → 2*g ∣ x+y) ∧
    (∀ p g m : Nat, 500*(g-1) ≤ 191*p → 3*m ≤ g →
        1500*(m-3) ≤ 191*p ∧ (p ≤ 120 → g < 48)) ∧
    (∀ p l : Nat, p ≤ 120 → 46 ≤ l → ¬500*l ≤ 191*p) ∧
    (∀ j w : Nat, j ≤ w → w%6=0 → j%2=1 →
      (2*(j+1))%12=4 ∨ (2*(j+1))%12=8 ∨
      (2*(w-j+1))%12=4 ∨ (2*(w-j+1))%12=8) ∧
    (∀ a b : Nat, 1 ≤ a → a ≤ 2 → 1 ≤ b → b ≤ 3 → (a+3)%6 ≠ b%6) ∧
    (pairs4.length = 10 ∧ pairs4.all (coverage 4) = true) ∧
    (pairs8.length = 16 ∧ pairs8.all (coverage 8) = true) := by
  refine ⟨packing,by intros; omega,by intros; omega,by decide +kernel,doubled,?_,?_,?_,?_,cases4,cases8⟩
  · intro p g m cut mult; omega
  · intro p l hp hl; omega
  · intro j w h hw hj; omega
  · intro a b ha hb hc hd; omega
end HubFold
