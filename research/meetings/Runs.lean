import Square

/- OEIS A326823. Analyze the initial run of odd values with odd integer square root.
The desk notes by wzwzwz9394 and PianothShaveck already discuss first peaks and
gap recurrences. We use a weighted gap invariant to bound the run. -/
namespace NextSquare
open Function

def Hot (x : ℕ) : Prop := x%2 = 1 ∧ Nat.sqrt x%2 = 1
def Run (x k : ℕ) : Prop := ∀ i : ℕ, i < k → Hot (f^[i] x)
def gap (x : ℕ) := (Nat.sqrt x+1)^2-x
def weight (x : ℕ) := 2 * gap x + gap (f x)
def delta (x : ℕ) := (gap x - gap (f x)) + (gap (f x) - gap x)

lemma first {x k : ℕ} (h : Run x (k+1)) : Hot x := h 0 (by omega)

lemma tail {x k : ℕ} (h : Run x (k+1)) : Run (f x) k := by
  intro i hi
  rw [← iterate_succ_apply]
  exact h _ (by omega)

lemma add_square {x : ℕ} (h : Hot x) : f x = x + (Nat.sqrt x+1)^2 := by
  rw [f, if_neg (by have := h.1; omega)]

lemma stays_odd {x : ℕ} (h : Hot x) : f x%2 = 1 := by
  have he : (Nat.sqrt x+1)^2%2 = 0 := by
    rw [Nat.pow_mod, show (Nat.sqrt x+1)%2 = 0 by have := h.2; omega]
  rw [add_square h]
  have := h.1
  omega

lemma doubles {x : ℕ} (h : Hot x) : 2*x < f x := by
  rw [add_square h]
  have hx : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
  omega

-- Two steps leave just two possible integer square roots.
lemma narrow {x : ℕ} (h : Hot x) (j : Hot (f x)) :
    2*Nat.sqrt x + 1 ≤ Nat.sqrt (f (f x)) ∧
    Nat.sqrt (f (f x)) ≤ 2*Nat.sqrt x + 2 := by
  have hx : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
  have hy : f x < 2*(Nat.sqrt x+1)^2 := by rw [add_square h]; omega
  have hr : Nat.sqrt (f x) < 2*(Nat.sqrt x+1) := Nat.sqrt_lt'.mpr (by nlinarith)
  constructor
  · by_contra! bad
    have := Nat.sqrt_lt'.mp bad
    have hz := doubles j
    have eq := add_square h
    nlinarith [Nat.sqrt_le' x]
  · suffices hh : Nat.sqrt (f (f x)) < 2*Nat.sqrt x+3 by omega
    apply Nat.sqrt_lt'.mpr
    rw [add_square j]
    nlinarith [Nat.sqrt_le' (f x)]

lemma gap_step {x : ℕ} (h : Hot x) (j : Hot (f x)) (k : Hot (f (f x))) :
    2*gap x = gap (f x) + gap (f (f x)) := by
  have b := narrow h j
  have hz : Nat.sqrt (f (f x))+1 = 2*(Nat.sqrt x+1) := by have := k.2; omega
  have hx : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
  have hy : f x < (Nat.sqrt (f x)+1)^2 := Nat.lt_succ_sqrt' (f x)
  have he := add_square h
  have he' := add_square j
  have hbound : f (f x) < (Nat.sqrt (f (f x))+1)^2 := Nat.lt_succ_sqrt' (f (f x))
  have hz2 : (Nat.sqrt (f (f x))+1)^2 = 4*(Nat.sqrt x+1)^2 := by rw [hz]; ring
  unfold gap
  omega

lemma no_double_square (b a : ℕ) (hb : 0 < b) : a^2 ≠ 2*b^2 := by
  induction b using Nat.strong_induction_on generalizing a with
  | h b ih =>
    intro e
    have hp : a%2 = 0 := by
      by_contra bad
      have h1 : a^2%2 = 1 := by rw [Nat.pow_mod, show a%2 = 1 by omega]
      omega
    have ha : a = 2*(a/2) := by omega
    have hr : b^2 = 2*(a/2)^2 := by nlinarith [congrArg (fun t : ℕ => t^2) ha]
    apply ih (a/2) _ b _ hr <;> nlinarith

lemma delta_pos {x : ℕ} (h : Hot x) : 0 < delta x := by
  have hx : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
  have hy : f x < (Nat.sqrt (f x)+1)^2 := Nat.lt_succ_sqrt' (f x)
  have he := add_square h
  have ne := no_double_square (Nat.sqrt x+1) (Nat.sqrt (f x)+1) (by omega)
  unfold delta gap
  omega

/-- In an initial run of k+2 eligible values the gap difference grows
by a factor 2 at every shift, but stays strictly below a fixed invariant. -/
theorem run_bound (x k : ℕ) (h : Run x (k+2)) :
    2^k * delta x < weight x := by
  induction k generalizing x with
  | zero =>
    have hx : x < (Nat.sqrt x+1)^2 := Nat.lt_succ_sqrt' x
    have hy : f x < (Nat.sqrt (f x)+1)^2 := Nat.lt_succ_sqrt' (f x)
    simp only [pow_zero, one_mul, weight, delta, gap]
    omega
  | succ k ih =>
    have eq := gap_step (first h) (first (tail h)) (first (tail (tail h)))
    have h1 : weight (f x) = weight x := by unfold weight; omega
    have h2 : delta (f x) = 2*delta x := by unfold delta; omega
    have ht := ih (f x) (tail h)
    rwa [h1,h2,← Nat.mul_assoc,← pow_succ] at ht

theorem first_cool (x : ℕ) (hx : x%2 = 1) :
    ∃ k : ℕ, Run x k ∧ f^[k] x%2 = 1 ∧ Nat.sqrt (f^[k] x)%2 = 0 := by
  have ex : ∃ i : ℕ, ¬ Hot (f^[i] x) := by
    by_contra! all
    have h : Run x (weight x + 2) := fun i _ => all i
    have p := delta_pos (first h)
    have hh := Nat.mul_le_mul_left (2^weight x) p
    have ht := run_bound x (weight x) h
    have hpow := Nat.lt_two_pow_self (n := weight x)
    omega
  classical
  let k := Nat.find ex
  have hk : Run x k := fun i hi => by
    by_contra fail
    exact (Nat.not_le_of_gt hi) (Nat.find_min' ex fail)
  have ho : f^[k] x%2 = 1 := by
    cases e : k with
    | zero => exact hx
    | succ i =>
      rw [iterate_succ_apply']
      exact stays_odd (hk i (by omega))
  have stop : ¬ Hot (f^[k] x) := Nat.find_spec ex
  exact ⟨k,hk,ho,by unfold Hot at stop; omega⟩

end NextSquare
