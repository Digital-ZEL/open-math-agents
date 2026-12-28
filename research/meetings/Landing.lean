import Runs
import Stronger

/- An uninterrupted return after a run of arbitrary length.
If the first even value at the end of the gap-halving pairs has k factors
of two, it lands strictly between the start and the second square above it.
This condition is essential to the argument. See the desk example x = 313. -/
namespace NextSquare
open Function

lemma rise (x k : ℕ) (hp : 0 < k) (hr : Run x k) : 2^k*x < f^[k] x := by
  induction k generalizing x with
  | zero => omega
  | succ k ih =>
    have h := doubles (first hr)
    rw [iterate_succ_apply,pow_succ,Nat.mul_assoc]
    cases k with
    | zero => simpa using h
    | succ k =>
      exact lt_trans (Nat.mul_lt_mul_of_pos_left h (by exact Nat.pow_pos (by decide)))
        (ih (f x) (by omega) (tail hr))

lemma ceiling (x k : ℕ) (hr : Run x k) :
    (Nat.sqrt (f^[k] x)+1)^2 < 2^k*(Nat.sqrt x+2)^2 := by
  induction k using Nat.twoStepInduction generalizing x with
  | zero =>
    simp only [iterate_zero_apply,pow_zero,one_mul]
    exact Nat.pow_lt_pow_left (by omega) (by decide)
  | one =>
    rw [iterate_one]
    have a : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
    have b : f x < 2*(Nat.sqrt x+1)^2 := by rw [add_square (first hr)]; omega
    have c : Nat.sqrt (f x) < 2*(Nat.sqrt x+1) := Nat.sqrt_lt'.mpr (by nlinarith)
    nlinarith [Nat.sqrt_le' (f x)]
  | more k ih _ =>
    have h := narrow (first hr) (first (tail hr))
    rw [iterate_add_apply,iterate_succ_apply,iterate_one]
    by_cases zero : k = 0
    · subst k
      rw [iterate_zero_apply]
      rw [show 2^(0+2)*(Nat.sqrt x+2)^2 = (2*(Nat.sqrt x+2))^2 by ring]
      exact Nat.pow_lt_pow_left (by omega) (by decide)
    have ht : Nat.sqrt (f (f x))%2 = 1 := (tail (tail hr) 0 (by omega)).2
    have eq : Nat.sqrt (f (f x)) + 2 = 2*Nat.sqrt x + 3 := by omega
    have hlt : (Nat.sqrt (f (f x))+2)^2 < 4*(Nat.sqrt x+2)^2 := by rw [eq]; nlinarith
    apply lt_trans (ih (f (f x)) (tail (tail hr)))
    rw [pow_add, Nat.mul_assoc]
    exact Nat.mul_lt_mul_of_pos_left hlt (Nat.pow_pos (by decide))

lemma halve (k w : ℕ) : f^[k] (2^k*w) = w := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h : f (2^(k+1)*w) = 2^k*w := by
      rw [pow_succ,Nat.mul_right_comm,f,if_pos (by omega)]
      omega
    rw [iterate_succ_apply,h,ih]

/-- k odd-root additions, then v gap halvings, then k uninterrupted
divisions. The result lies strictly inside the useful interval. -/
theorem landing (x k v u w : ℕ) (hk : 0 < k) (hr : Run x k)
    (hc : Nat.sqrt (f^[k] x)%2 = 0) (ho : u%2 = 1)
    (hg : f^[k] x + 2^v*u = (Nat.sqrt (f^[k] x)+1)^2)
    (hd : 2^k*w + u = (Nat.sqrt (f^[k] x)+1)^2) :
    f^[k+(2*v+k)] x = w ∧ x < w ∧ w < (Nat.sqrt x+2)^2 := by
  have hx := Nat.sqrt_le' (f^[k] x)
  obtain ⟨eq,up⟩ := unwind _ hc v u _ ho hx hg
  have h := up (2*v) le_rfl
  rw [eq] at h
  have he : f^[2*v] (f^[k] x) = 2^k*w := by rw [eq]; omega
  refine ⟨?_,?_,?_⟩
  · rw [Nat.add_comm k (2*v+k), iterate_add_apply, Nat.add_comm (2*v) k,
      iterate_add_apply,he,halve]
  · have := rise x k hk hr
    by_contra! hle
    have := Nat.mul_le_mul_left (2^k) hle
    omega
  · have := ceiling x k hr
    by_contra! hle
    have := Nat.mul_le_mul_left (2^k) hle
    omega

-- What remains after this test is a first return interrupted by an odd value.
def Interrupted (x : ℕ) : Prop :=
  ∃ k v u : ℕ, 2 ≤ k ∧ Run x k ∧ Nat.sqrt (f^[k] x)%2 = 0 ∧ u%2 = 1 ∧
    f^[k] x + 2^v*u = (Nat.sqrt (f^[k] x)+1)^2 ∧
    ¬ 2^k ∣ ((Nat.sqrt (f^[k] x)+1)^2-u)

theorem split_run (x : ℕ) (hx : Hot x) (hy : Nat.sqrt (f x)%2 = 1) :
    Interrupted x ∨ ∃ i : ℕ, x < f^[i] x ∧ f^[i] x < (Nat.sqrt x+2)^2 := by
  obtain ⟨k,hr,_,hc⟩ := first_cool x hx.1
  have hk : 2 ≤ k := by
    by_contra! bad
    have : k = 0 ∨ k = 1 := by omega
    rcases this with rfl|rfl
    · rw [iterate_zero_apply] at hc
      have := hx.2
      omega
    · rw [iterate_one] at hc
      omega
  have hu : f^[k] x < (Nat.sqrt (f^[k] x)+1)^2 := Nat.lt_succ_sqrt' _
  obtain ⟨v,u,ho,eq⟩ := splitGap ((Nat.sqrt (f^[k] x)+1)^2 - f^[k] x) (by omega)
  by_cases h : 2^k ∣ ((Nat.sqrt (f^[k] x)+1)^2-u)
  · obtain ⟨w,hw⟩ := h
    have hl := Nat.le_mul_of_pos_left u (Nat.pow_pos (a := 2) (n := v) (by decide))
    obtain ⟨e,a,b⟩ := landing x k v u w (by omega) hr hc ho (by omega) (by omega)
    right
    exact ⟨_,by rw [e]; exact ⟨a,b⟩⟩
  · exact Or.inl ⟨k,v,u,hk,hr,hc,ho,by omega,h⟩

theorem reduced_interrupted :
    (∀ x : ℕ, 1 ≤ x → ∃ i : ℕ, f^[i] x = 1 ∨ f^[i] x = 11) ↔
    (∀ x : ℕ, 5 ≤ Nat.sqrt x → x%2 = 1 → Nat.sqrt x%2 = 1 →
      Nat.sqrt (f x)%2 = 1 →
      (∀ m : ℕ, 0 < m → m < x → f m ≠ x) → Interrupted x →
      ∃ i : ℕ, (0 < f^[i] x ∧ f^[i] x < (Nat.sqrt x)^2) ∨
        (x < f^[i] x ∧ f^[i] x < (Nat.sqrt x + 2)^2)) := by
  rw [reduced_sources]
  constructor
  · exact fun h x a b c d e _ => h x a b c d e
  · intro h x a b c d e
    rcases split_run x ⟨b,c⟩ d with hi | ⟨i,hi⟩
    · exact h x a b c d e hi
    · exact ⟨i,Or.inr hi⟩

end NextSquare
