import OMAReductions.R_oeis_a326823_R2

-- Explicit rebound in at most the adjacent band, no convergence assumption.
open OMA.S_oeis_a326823 OMA.R_oeis_a326823_R2 Function

-- The first drop from y lands strictly above x, at most one band higher.
lemma rebound (x q : ℕ) (hqx : Nat.sqrt x = q) (ho : x % 2 = 1)
    (hq : q % 2 = 1) (hr : Nat.sqrt (f x) % 2 = 0) :
    ∃ i : ℕ, x < f^[i] x ∧ f^[i] x < (q+2)^2 := by
  let y := f x
  have hxl : x < (q+1)^2 := by rw [← hqx]; exact Nat.lt_succ_sqrt' x
  have hy : y = x+(q+1)^2 := by
    dsimp [y]; rw [f, if_neg (by omega), hqx]
  have hyOdd : y % 2 = 1 := by
    have hm : (q+1)^2 % 2 = 0 := by rw [Nat.pow_mod, show (q+1)%2 = 0 by omega]
    omega
  let r := Nat.sqrt y
  have hr1 : r^2 ≤ y := Nat.sqrt_le' y
  have hr2 : y < (r+1)^2 := Nat.lt_succ_sqrt' y
  have hr3 : r < 2*(q+1) := by
    by_contra! h
    have hh := Nat.pow_le_pow_left h 2
    nlinarith
  have hr4 : (r+1)^2 < 2*(q+2)^2 := by nlinarith
  obtain ⟨v,u,hu,e⟩ := splitGap ((r+1)^2-y) (by omega)
  obtain ⟨eq,h⟩ := unwind r hr v u y hu hr1 (by omega)
  have hh := h (2*v) le_rfl
  rw [eq] at hh
  have ht := (first_drop y hyOdd hr v u hu (by change y+_ = (r+1)^2; omega)).1
  change f^[2*v+1] y = ((r+1)^2-u)/2 at ht
  have pb : (r+1)^2%2 = 1 := parity hr
  refine ⟨(2*v+1)+1, ?_⟩
  rw [iterate_succ_apply, ← show y = f x from rfl, ht]
  omega

theorem OMA.solution : OMA.R_oeis_a326823_R2.H1 := rebound
