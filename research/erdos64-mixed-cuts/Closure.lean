import Std
namespace Closure

def rows : List (List Nat × Nat × Nat) := [([1], 6, 9), ([2, 3], 7, 10), ([4, 5, 6, 7], 9, 12), ([5, 6, 7, 8, 9], 10, 13), ([3, 4, 5, 6, 9, 10, 11], 8, 11), ([6, 7, 8, 9, 10, 11], 11, 14), ([3, 4, 5, 7, 8, 10, 11, 12], 8, 11), ([4, 5, 7, 8, 11, 12, 13], 9, 12), ([7, 8, 9, 10, 11, 12, 13], 12, 15), ([2, 5, 6, 7, 9, 10, 12, 13, 14], 7, 10), ([3, 4, 5, 10, 11, 12, 13, 14], 8, 11), ([3, 4, 9, 10, 11, 12, 13, 14], 8, 11), ([4, 5, 6, 9, 10, 11, 12, 13, 14], 9, 12), ([8, 9, 10, 11, 12, 13, 14], 13, 16), ([2, 6, 7, 9, 10, 13, 14, 15], 7, 10), ([4, 5, 6, 10, 11, 12, 13, 14, 15], 9, 12), ([2, 5, 6, 7, 10, 11, 12, 13, 14, 15], 7, 10), ([2, 9, 10, 11, 12, 13, 14, 15], 7, 10), ([4, 5, 11, 12, 13, 14, 15, 16], 9, 12), ([9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21], 14, 17), ([10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22], 15, 18), ([11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29], 16, 19), ([12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30], 17, 20)]

def special : List Nat := [3,4,9,10,11,12,13,14]
def add (X Y : List Nat) := X.flatMap fun x => Y.map fun y => x+y
def covers (X : List Nat) (a b : Nat) :=
  (List.range (b+1-a)).all (fun d => X.contains (a+d))
def hits (X : List Nat) := [4,8,16,32,64].any fun k => X.contains k

def test (X : List Nat) (l : Nat) :=
  hits (add X [3,4,5,6]) && hits (add X [4,5,6,7,8]) &&
  4 ≤ l && covers (add X [5,6,7,8,9,10]) l (2*l-2)

def valid (r : List Nat × Nat × Nat) :=
  let (X,l,m) := r
  let Y := add X special
  test X l && test Y m && hits Y

theorem dyadic (n : Nat) (big : 4 ≤ n) : ∃ k : Nat, 2 ≤ k ∧ n ≤ 2^k ∧ 2^k ≤ 2*n-2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases z : n = 3
    · exact ⟨2, by decide, by omega, by omega⟩
    obtain ⟨k,h,a,b⟩ := ih (by omega)
    by_cases e : 2^k = n
    · exact ⟨k+1, by omega, by rw [Nat.pow_succ]; omega, by rw [Nat.pow_succ]; omega⟩
    exact ⟨k, h, by omega, by omega⟩

theorem extend (l t : Nat) (big : 4 ≤ l) :
    ∃ k x y : Nat, 2 ≤ k ∧ l ≤ x ∧ x ≤ 2*l-2 ∧ t ≤ y ∧ y ≤ 2*t ∧ x+y = 2^k := by
  obtain ⟨k,h,a,b⟩ := dyadic (l+t) (by omega)
  refine ⟨k, min (2*l-2) (2^k-t), 2^k-min (2*l-2) (2^k-t), h, ?_⟩
  omega

set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
theorem certificate : (rows.length = 23 ∧ rows.all valid = true ∧
    covers (add special special) 12 24 = true) ∧
    ∀ l t : Nat, 4 ≤ l → ∃ k x y : Nat, 2 ≤ k ∧ l ≤ x ∧ x ≤ 2*l-2 ∧
      t ≤ y ∧ y ≤ 2*t ∧ x+y = 2^k := by
  exact ⟨by decide +kernel, extend⟩
end Closure
