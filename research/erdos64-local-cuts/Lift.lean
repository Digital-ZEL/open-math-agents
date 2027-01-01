import Std
namespace Lift
def Reach : List (Nat × Nat) → Nat → Prop
  | [], n => n = 0
  | (a,b)::xs, n => ∃ u v, a ≤ u ∧ u ≤ b ∧ Reach xs v ∧ u + v = n

def lo (xs : List (Nat × Nat)) := (xs.map Prod.fst).sum
def hi (xs : List (Nat × Nat)) := (xs.map Prod.snd).sum

theorem ordered (xs : List (Nat × Nat)) (ok : ∀ p ∈ xs, p.1 ≤ p.2) : lo xs ≤ hi xs := by
  induction xs with
  | nil => simp [lo,hi]
  | cons p xs ih =>
    have a := ok p (by simp)
    have b := ih (fun q h => ok q (by simp [h]))
    simpa [lo,hi] using Nat.add_le_add a b

theorem sums (xs : List (Nat × Nat)) (ok : ∀ p ∈ xs, p.1 ≤ p.2)
    (n : Nat) (h : lo xs ≤ n) (k : n ≤ hi xs) : Reach xs n := by
  induction xs generalizing n with
  | nil => simp [hi] at k; simpa [Reach] using k
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    have ab : a ≤ b := ok (a,b) (by simp)
    have rest : ∀ p ∈ xs, p.1 ≤ p.2 := fun p hp => ok p (List.mem_cons_of_mem _ hp)
    have rng : lo xs ≤ hi xs := ordered xs rest
    change (lo ((a,b)::xs)) ≤ n at h
    rw [show lo ((a,b)::xs) = a + lo xs by simp [lo]] at h
    rw [show hi ((a,b)::xs) = b + hi xs by simp [hi]] at k
    rw [Reach]
    refine ⟨min b (n - lo xs), n - min b (n - lo xs), ?_, ?_, ih rest _ ?_ ?_, ?_⟩ <;> omega

theorem dyadic (n : Nat) (pos : 0 < n) : ∃ k : Nat, n ≤ 2^k ∧ 2^k < 2*n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases z : n = 0
    · exact ⟨0, by simp [z]⟩
    obtain ⟨k,h,b⟩ := ih (by omega)
    by_cases eq : 2^k = n
    · exact ⟨k+1, by rw [Nat.pow_succ]; omega, by rw [Nat.pow_succ]; omega⟩
    exact ⟨k, by omega, by omega⟩

theorem certificate (xs : List (Nat × Nat)) (ok : ∀ p ∈ xs, p.1 ≤ p.2)
    (large : 4 ≤ lo xs) (cover : 2 * lo xs ≤ hi xs + 1) :
    ∃ k : Nat, 2 ≤ k ∧ Reach xs (2^k) := by
  obtain ⟨k,h,b⟩ := dyadic (lo xs) (by omega)
  refine ⟨k, ?_, sums xs ok _ h (by omega)⟩
  by_cases e : k = 0
  · simp [e] at h; omega
  by_cases f : k = 1
  · simp [f] at h; omega
  omega
end Lift
