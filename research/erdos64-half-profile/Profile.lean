import Std
namespace Profile

-- The peak of q(1-q^c), raised to the c-th power after clearing denominators.
def peaks : Bool :=
  ([1,2,3,4,5,6,7,8,9,10] : List Nat).all (fun c =>
    decide ((252*c)^c < (24*c+49)^c * (c+1)^(c+1)))

theorem certificate :
    peaks = true ∧
    (∀ c : Nat, 11 ≤ c → 252 < 24*c+49) ∧
    (∀ n a t : Nat, 2*a ≤ n → t ≤ n →
      (t ≤ n-a ∨ (a ≤ t ∧ t-a ≤ n-a))) ∧
    (∀ r v m d : Nat, 48*m+v ≤ r → d+2*v ≤ 2*m → 24*d+49*v ≤ r) ∧
    (∀ n x y t : Nat, x ≤ y → t ≤ n → 252*(t+y-x) < n → 252*t < n) := by
  refine ⟨by decide +kernel,?_,?_,?_,?_⟩ <;> intros <;> omega
end Profile
