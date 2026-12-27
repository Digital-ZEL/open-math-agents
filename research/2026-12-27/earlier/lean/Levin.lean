import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Algebra.BigOperators.Group.Finset.Interval
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/- Bruce Levin's weighted binomial inequality, MathOverflow 490637.
   We allow arbitrary n >= 7. No numerical cutoff or asymptotic estimates. -/
namespace Levin
open Finset

def W (n k : ℕ) : ℚ := (Nat.centralBinom k : ℚ) * (Nat.choose (n - 2*k) k : ℚ)
def D (n : ℕ) : ℚ := ∑ k ∈ range (n+1), W n k
def K (n : ℕ) : ℚ := ∑ k ∈ range (n+1), (k : ℚ) * W n k
def gap (n : ℕ) : ℚ := 2*D (n-1) - D n

lemma vanish {n k : ℕ} (h : n < 3*k) : W n k = 0 := by
  simp [W, Nat.choose_eq_zero_of_lt (show n - 2*k < k by omega)]

lemma padD (n m : ℕ) (h : n ≤ m) : D n = ∑ k ∈ range (m+1), W n k := by
  apply sum_subset (range_mono (by omega))
  intro k _ hk
  simp only [mem_range] at hk
  exact vanish (by omega)

lemma padK (n m : ℕ) (h : n ≤ m) : K n = ∑ k ∈ range (m+1), (k : ℚ) * W n k := by
  apply sum_subset (range_mono (by omega))
  intro k _ hk
  simp only [mem_range] at hk
  rw [vanish (n := n) (k := k) (by omega), mul_zero]

lemma row (n k : ℕ) :
    3 * (k:ℚ) * W (n+1) k - 2 * k * W n k =
    (n+1 : ℚ) * (W (n+1) k - W n k) := by
  cases k with
  | zero => simp [W]
  | succ j =>
    by_cases h : n < 2*(j+1)
    · rw [vanish (n:=n+1) (k:=j+1) (by omega), vanish (n:=n) (k:=j+1) (by omega)]
      ring
    let m := n - 2*(j+1)
    have hn : (n:ℚ) = m + 2*((j:ℚ)+1) := by exact_mod_cast (show n = m + 2*(j+1) by dsimp [m]; omega)
    have hc : ((m:ℚ)+1)*m.choose j = ((m+1).choose (j+1):ℚ) * (j+1) := by
      exact_mod_cast Nat.add_one_mul_choose_eq m j
    have hm : n+1-2*(j+1) = m+1 := by dsimp [m]; omega
    unfold W
    rw [hm, Nat.choose_succ_succ]
    rw [Nat.choose_succ_succ] at hc
    simp only [Nat.cast_add, Nat.cast_one] at hc ⊢
    rw [hn]
    unfold m at *
    linarith only [congrArg (fun x : ℚ => (Nat.centralBinom (j+1) : ℚ)*x) hc]

lemma step (n k : ℕ) :
    ((k:ℚ)+1) * (W (n+3) (k+1) - W (n+2) (k+1)) =
    (4*k+2 : ℚ) * W n k := by
  have h : ((k:ℚ)+1) * Nat.centralBinom (k+1) =
      2*(2*(k:ℚ)+1)*Nat.centralBinom k := by exact_mod_cast Nat.succ_mul_centralBinom_succ k
  rw [show W (n+3) (k+1) = (Nat.centralBinom (k+1) : ℚ) *
          ((Nat.choose (n - 2*k) k : ℚ) + Nat.choose (n - 2*k) (k+1)) by
        by_cases hx : n < 2*k
        · rw [vanish (by omega), Nat.choose_eq_zero_of_lt (show n-2*k < k by omega),
              Nat.choose_eq_zero_of_lt (show n-2*k < k+1 by omega)]
          simp
        unfold W
        rw [show n+3-2*(k+1) = n-2*k+1 by omega, Nat.choose_succ_succ, Nat.cast_add]]
  unfold W
  rw [show n+2-2*(k+1) = n-2*k by omega]
  linarith only [congrArg (fun x : ℚ => x * (Nat.choose (n-2*k) k : ℚ)) h]

lemma first (n : ℕ) :
    3*K (n+1) - 2*K n = ((n:ℚ)+1)*(D (n+1)-D n) := by
  rw [padD n (n+1) (by omega),padK n (n+1) (by omega)]
  unfold K D
  rw [mul_sum,mul_sum,← sum_sub_distrib,← sum_sub_distrib,mul_sum]
  apply sum_congr rfl
  intro k _
  simpa only [mul_assoc] using row n k

lemma second (n : ℕ) : K (n+3) - K (n+2) = 4*K n + 2*D n := by
  rw [padK (n+2) (n+3) (by omega),padK n (n+2) (by omega),padD n (n+2) (by omega)]
  unfold K
  rw [← sum_sub_distrib, sum_range_succ', Nat.cast_zero, zero_mul, zero_mul,
      sub_zero, add_zero, mul_sum, mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro k _
  push_cast
  linarith only [step n k]

lemma recur (m : ℕ) :
    ((m:ℚ)+4)*gap (m+4) =
      D (m+3) - (m+3 : ℚ)*gap (m+2) + (2*(m:ℚ)+4)*gap (m+1) := by
  simp only [gap, show m+4-1=m+3 by omega, show m+2-1=m+1 by omega, Nat.add_sub_cancel]
  have a := first (m+3)
  have b := first (m+2)
  have c := first m
  have d := second (m+1)
  have e := second m
  push_cast at a b
  linarith only [a,b,c,d,e]

/- We maintain a cone of inequalities. Its two upper estimates close
   the recurrence even after dropping its positive or negative term. -/
def Good (n : ℕ) : Prop :=
  1 < gap n ∧ (n:ℚ)*gap n ≤ 2*D (n-1) ∧
    7*D (n-1) ≤ 4*D n ∧ 4*((n:ℚ)+1) ≤ D n

set_option maxRecDepth 6000
lemma d6 : D 6 = 15 := by decide +kernel
lemma d7 : D 7 = 29 := by decide +kernel
lemma d8 : D 8 = 49 := by decide +kernel
lemma d9 : D 9 = 95 := by decide +kernel
lemma d10 : D 10 = 187 := by decide +kernel
lemma d11 : D 11 = 345 := by decide +kernel

lemma move (m : ℕ) (hm : 8 ≤ m) (a : Good (m+1)) (b : Good (m+2)) (c : Good (m+3)) :
    Good (m+4) := by
  have h : (8:ℚ) ≤ m := by exact_mod_cast hm
  unfold Good at *
  simp only [show m+4-1=m+3 by omega, show m+3-1=m+2 by omega,
    show m+2-1=m+1 by omega, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one] at *
  obtain ⟨a1,a2,a3,a4⟩ := a
  obtain ⟨b1,b2,b3,b4⟩ := b
  obtain ⟨_,_,c3,c4⟩ := c
  have ga : 0 < gap (m+1) := by linarith only [a1]
  have gb : 0 < gap (m+2) := by linarith only [b1]
  have lo : (m+3 : ℚ) * gap (m+2) ≤ (9/4)*D (m+1) := by
    linarith only [b2, mul_nonneg (show 0 ≤ (m:ℚ)-6 by linarith only [h]) gb.le]
  have hi : (2*m+4 : ℚ) * gap (m+1) ≤ (9/2)*D m := by
    linarith only [a2, mul_nonneg (show 0 ≤ (m:ℚ)-7 by linarith only [h]) ga.le]
  have g1 : 1 < gap (m+4) := by
    apply lt_of_mul_lt_mul_left _ (show 0 ≤ (m:ℚ)+4 by linarith only [h])
    linarith only [recur m, lo, b3, c3, c4, h,
      mul_pos (show 0 < 2*(m:ℚ)+4 by linarith only [h]) ga]
  have g2 : ((m:ℚ)+4)*gap (m+4) ≤ 2*D (m+3) := by
    linarith only [recur m, hi, a3, b3, c3, c4, h,
      mul_pos (show 0 < (m:ℚ)+3 by linarith only [h]) gb]
  have g3 : 7*D (m+3) ≤ 4*D (m+4) := by
    have t : gap (m+4) = 2*D (m+3) - D (m+4) := by simp [gap, show m+4-1=m+3 by omega]
    linarith only [t, g2, mul_nonneg (show 0 ≤ (m:ℚ)-4 by linarith only [h])
      (show 0 ≤ gap (m+4) by linarith only [g1])]
  exact ⟨g1, g2, g3, by linarith only [g3,c4,h]⟩

lemma good (n : ℕ) (hn : 9 ≤ n) : Good n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hh : n ≤ 11
    · have e : n=9 ∨ n=10 ∨ n=11 := by omega
      rcases e with rfl|rfl|rfl <;> norm_num [Good,gap,d8,d9,d10,d11]
    obtain ⟨m,rfl⟩ : ∃ m, n=m+4 := ⟨n-4,by omega⟩
    exact move m (by omega) (ih _ (by omega) (by omega)) (ih _ (by omega) (by omega))
      (ih _ (by omega) (by omega))

lemma margin (n : ℕ) (hn : 7 ≤ n) : 1 ≤ gap n ∧ (gap n = 1 ↔ n = 7) := by
  by_cases h : 9 ≤ n
  · have t := (good n h).1
    exact ⟨t.le,iff_of_false (ne_of_gt t) (by omega)⟩
  have e : n=7 ∨ n=8 := by omega
  rcases e with rfl | rfl <;> norm_num [gap,d6,d7,d8]

/- These are the two functions in the Left to Solve statement. -/
def w (k : ℕ) : ℚ := (Nat.choose (2 * k - 1) k : ℚ)
def E (m : ℕ) (f : ℕ → ℕ) : ℚ :=
  (∑ k ∈ Finset.Icc 1 m, w k * (f k : ℚ)) / ∑ k ∈ Finset.Icc 1 m, w k

def Z (m : ℕ) : ℚ := ∑ k ∈ Icc 1 m, w k

lemma Zpos (m : ℕ) (hm : 1 ≤ m) : 0 < Z m := by
  have h : w 1 ≤ Z m := single_le_sum (f:=w)
    (fun i _ => by unfold w; positivity) (mem_Icc.mpr ⟨le_rfl,hm⟩)
  exact lt_of_lt_of_le (by norm_num [w]) h

lemma double (k : ℕ) (hk : 1 ≤ k) : (Nat.centralBinom k : ℚ) = 2*w k := by
  obtain ⟨j,rfl⟩ : ∃ j, k = j+1 := ⟨k-1,by omega⟩
  unfold w
  have e : Nat.choose (2*j+1) j = Nat.choose (2*j+1) (j+1) :=
    Nat.choose_symm_of_eq_add (by omega)
  rw [Nat.centralBinom_eq_two_mul_choose,show 2*(j+1)-1=2*j+1 by omega,
    show 2*(j+1)=2*j+1+1 by omega,Nat.choose_succ_succ,e,Nat.cast_add]
  ring

lemma convertSum (n m : ℕ) (hm : 1 ≤ m) (hmn : m ≤ n) (hn : n < 3*(m+1)) :
    2*Z m * E m (fun k => Nat.choose (n-2*k) k) = D n - 1 := by
  have sub : insert 0 (Icc 1 m) ⊆ range (n+1) := by
    intro k hk
    simp only [mem_insert,mem_Icc] at hk
    exact mem_range.mpr (by omega)
  have total : (∑ k ∈ insert 0 (Icc 1 m), W n k) = D n := by
    apply sum_subset sub
    intro k _ hk
    simp only [mem_insert,mem_Icc] at hk
    exact vanish (by omega)
  rw [sum_insert (by simp : (0:ℕ) ∉ Icc 1 m),show W n 0 = 1 by simp [W]] at total
  change 2*Z m * ((∑ k ∈ Icc 1 m, w k * (Nat.choose (n-2*k) k : ℚ)) / Z m) = _
  rw [mul_assoc, mul_div_cancel₀ _ (Zpos m hm).ne',mul_sum,←total,add_sub_cancel_left]
  apply sum_congr rfl
  intro k hk
  rw [W,double k (mem_Icc.mp hk).1,mul_assoc]

theorem all_sizes (n : ℕ) (hn : 7 ≤ n) :
    2 * E (n/3) (fun k => Nat.choose (n-1-2*k) k) ≥ E (n/3) (fun k => Nat.choose (n-2*k) k) ∧
    (2 * E (n/3) (fun k => Nat.choose (n-1-2*k) k) = E (n/3) (fun k => Nat.choose (n-2*k) k)
      ↔ n = 7) := by
  have hp : 0 < 2*Z (n/3) := mul_pos (by norm_num) (Zpos _ (by omega))
  have a := convertSum (n-1) (n/3) (by omega) (by omega) (by omega)
  have b := convertSum n (n/3) (by omega) (by omega) (by omega)
  have g := margin n hn
  unfold gap at g
  constructor
  · apply le_of_mul_le_mul_left _ hp
    linarith only [a,b,g.1]
  · rw [← g.2]
    constructor
    · intro he
      linarith only [a,b,congrArg (fun x : ℚ => (2*Z (n/3))*x) he]
    · intro he
      apply mul_left_cancel₀ hp.ne'
      linarith only [a,b,he]

end Levin
