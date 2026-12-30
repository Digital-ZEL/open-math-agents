import Std

/- Numerical transfers for the order-26 edge decomposition.
   Graph identities and finite enumeration are external hypotheses. -/
namespace EdgeAnchors

/-- The s cheapest fees cover the target. Each of the other r fees is
    at least the largest of the s. -/
theorem cheapest (s r target total largest paid : Nat)
    (hs : 0 < s) (hp : target ≤ paid) (hmax : paid ≤ s*largest)
    (hrest : paid + r*largest ≤ total) :
    target + r*((target+s-1)/s) ≤ total := by
  have h : (target+s-1)/s ≤ largest := by
    apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul hs).mpr
    rw [Nat.succ_mul, Nat.mul_comm largest s]
    omega
  have := Nat.mul_le_mul_left r h
  omega

/-- The cap on independent full vertices bounds the sum of all
    deficiencies below eight. -/
theorem deficit (p e m w loss : Nat)
    (few : p ≤ 8) (weight : 61 ≤ w) (count : e = m+9+w)
    (handshake : 2*e+loss = 208+p) :
    loss + 2*m ≤ 76 ∧ e ≤ 108 := by
  omega

/-- For the mixed anchors, the seven vertices on the left meet at
    least twenty of the possible cross edges. -/
theorem mixed (first top cross w b missing : Nat)
    (small : 14 ≤ first) (sorted : first ≤ 5*top)
    (tail : first+2*top ≤ cross)
    (total : w = 7+cross+b) (cap : w ≤ 63)
    (pairs : cross+missing = 56) :
    20 ≤ cross ∧ b ≤ 36 ∧ missing ≤ 36 := by
  omega

/-- The regular core has at least eight edges. The same argument
    works if either side has positive degree deficit. -/
theorem outside (first top cross m e loss : Nat)
    (small : 14 ≤ first) (sorted : first ≤ 6*top)
    (tail : first+top ≤ cross)
    (count : 49+e = m+cross+loss) :
    17 ≤ cross ∧ m+loss ≤ e+32 ∧ (40 ≤ m → 8 ≤ e) ∧
    (1 ≤ loss → m ≤ e+31) := by
  omega

#print axioms cheapest
#print axioms deficit
#print axioms mixed
#print axioms outside
end EdgeAnchors
