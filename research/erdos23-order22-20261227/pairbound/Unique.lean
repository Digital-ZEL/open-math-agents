import Single
/-! Different valid 55-bit masks describe different prefixes. -/
namespace Joint
set_option maxHeartbeats 8000000
set_option maxRecDepth 16000
theorem positions : ∀ k : Fin 55, ∃ i j : Fin 13, i.val < 11 ∧ j < i ∧
    i.val*(i.val-1)/2+j.val = k.val := by decide +kernel

theorem inject {x y : Nat} (a : x < 2^55) (b : y < 2^55)
    (e : unpack x = unpack y) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro k
  by_cases h : k < 55
  · obtain ⟨i,j,u,v,w⟩ := positions ⟨k,h⟩
    change i.val*(i.val-1)/2+j.val = k at w
    have mem : (i,j) ∈ unpack x ↔ (i,j) ∈ unpack y := by rw [e]
    simpa [unpack,u,v,w] using mem
  · have le : (2:Nat)^55 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_eq_false_of_lt (a.trans_le le),Nat.testBit_eq_false_of_lt (b.trans_le le)]
def increasing : Nat → List Nat → Bool
  | _, [] => true
  | lo, x::xs => decide (lo ≤ x) && increasing (x+1) xs

theorem ordered {xs : List Nat} {lo : Nat} (h : increasing lo xs = true) :
    (∀ x ∈ xs, lo ≤ x) ∧ xs.Nodup := by
  induction xs generalizing lo with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨le,rest⟩ := Bool.and_eq_true_iff.mp h
    have bound := of_decide_eq_true le
    obtain ⟨lower,nd⟩ := ih rest
    constructor
    · intro y hy
      rcases List.mem_cons.mp hy with rfl|mem
      · exact bound
      exact Nat.le_trans bound (Nat.le_of_succ_le (lower y mem))
    · exact List.nodup_cons.mpr ⟨fun mem => Nat.not_succ_le_self x (lower x mem),nd⟩

theorem distinct {xs : List Nat} (nd : xs.Nodup)
    (bound : xs.all (fun m => decide (m < 2^55)) = true) :
    (xs.map unpack).Nodup := by
  apply List.Nodup.map_on _ nd
  intro x hx y hy
  exact inject (of_decide_eq_true (List.all_eq_true.mp bound x hx))
    (of_decide_eq_true (List.all_eq_true.mp bound y hy))
end Joint
