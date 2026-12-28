import Direct
/-! Distinct masks also give distinct prefixes when the ambient order is 14. -/
namespace DirectJoint
theorem inject {x y : Nat} (a : x < 2^55) (b : y < 2^55)
    (e : unpack x = unpack y) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro k
  by_cases h : k < 55
  · obtain ⟨i,j,u,v,w⟩ := Joint.positions ⟨k,h⟩
    change i.val*(i.val-1)/2+j.val = k at w
    have mem : (i.castSucc,j.castSucc) ∈ unpack x ↔ (i.castSucc,j.castSucc) ∈ unpack y := by rw [e]
    simpa [unpack,u,v,w] using mem
  · have le : (2:Nat)^55 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_eq_false_of_lt (a.trans_le le),Nat.testBit_eq_false_of_lt (b.trans_le le)]
end DirectJoint
