import PacketWindow

namespace NumberCube.Half.Growth.Direct

/-- A finite check on one multiplicative interval. -/
def Mesh (T t B : ℕ) : Prop :=
  ∀ i : ℕ, B ≤ i → i < 5*B → ∃ p u : ℕ, Packed t p ∧ p ≤ i ∧ i < u ∧
    (5*T+11)*u ≤ (5*T+148)*p

private lemma extendMesh (T t B : ℕ) (pos : 0 < B)
    (five : Packet t 5) (grid : Mesh T t B) (i : ℕ) (big : B ≤ i) :
    ∃ p u : ℕ, Packed t p ∧ p ≤ i ∧ i < u ∧
      (5*T+11)*u ≤ (5*T+148)*p := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases small : i < 5*B
    · exact grid i big small
    obtain ⟨p,u,m,l,h,w⟩ := ih (i/5) (by omega) (by omega)
    refine ⟨5*p,5*u,.mul m five,by omega,by omega,?_⟩
    nlinarith

theorem uniformMesh (T t B k : ℕ) (a : ℤ) (pos : 0 < B)
    (lo : 54 ≤ t) (hi : t ≤ T)
    (five : Packet t 5) (grid : Mesh T t B)
    (large : (5*T+11)*B ≤ 12*(k*k)+T)
    (start : endStart (k*2) a = t) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  let x := 12*(k*k)+t
  have low : (5*t+11)*B ≤ x := by
    have h := Nat.mul_le_mul_right B hi
    have hh := Nat.mul_le_mul_left (T-t) (show 1 ≤ B from pos)
    rw [Nat.mul_sub_right_distrib] at hh
    unfold x
    nlinarith [Nat.sub_add_cancel h,Nat.sub_add_cancel hi]
  let i := x/(5*t+11)
  have den : 0 < 5*t+11 := by omega
  have big : B ≤ i := by
    apply (Nat.le_div_iff_mul_le den).mpr
    rwa [Nat.mul_comm]
  obtain ⟨p,u,pack,l,h,w⟩ := extendMesh T t B pos five grid i big
  have left := (Nat.le_div_iff_mul_le den).mp l
  have right := (Nat.div_lt_iff_lt_mul den).mp h
  have gap : (5*t+11)*u ≤ (5*t+148)*p := by
    nlinarith [mul_nonneg (sub_nonneg.mpr (show (t:ℤ) ≤ T by omega)) (sub_nonneg.mpr (show (p:ℤ) ≤ u by omega))]
  apply packetMinimum t k p a lo pack _ _ start
  · unfold x at left; nlinarith
  · unfold x at right; nlinarith

end NumberCube.Half.Growth.Direct
