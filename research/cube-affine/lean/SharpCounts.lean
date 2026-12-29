import BandN2AtN12
import BandN3AtN12
import BandN6AtP13
import Center
import CenterMore
import DoubleEven
import DoubleOdd
import DoubleOddHigh
import DoubleOddLow
import DualN1AtN4Even
import DualN1AtN5Even
import DualP2AtN3Even
import DualP2AtN4Even
import DualP2AtP3Even
import FiveDown
import FiveFar
import FiveHigh
import FiveLow
import FiveUp
import FourDown
import FourHigh
import FourLow
import FourUp
import FourteenStart
import MinusEven
import MinusEvenThree
import MinusOdd
import MinusOddFar
import MinusOddFour
import MinusOddLow
import NegativeFar
import NegativeNear
import QuarterHigh
import QuarterLow
import SevenStart
import SmallStart
import ThreeDown
import ThreeEight
import ThreeFar
import ThreeHigh
import ThreeLow
import TwoDown
import TwoFar
import TwoHigh
import TwoLow
import TwoNine
import TwoUp
import MidN11AtN3Even
import MidN11AtN4Even
import MidN11AtP3Even
import MidN11Even
import MidN11Odd
import MidN3AtN4Even
import MidN3AtP1Odd
import MidN3Even
import MidN3Odd
import MidN5AtN2Odd
import MidN5AtN4Even
import MidN5AtP2Odd
import MidN5AtP3Even
import MidN5Even
import MidN5Odd
import MidN7AtN3Even
import MidN7AtP3Even
import MidN7Even
import MidN7Odd
import MidN9AtN3Even
import MidN9AtN4Even
import MidN9AtP3Even
import MidN9Even
import MidN9Odd
import MidP1AtN1Odd
import MidP1AtP2Odd
import MidP1AtP3Even
import MidP1Even
import MidP1Odd
import MidP3AtN2Odd
import MidP3AtN3Odd
import MidP3AtP1Odd
import MidP3AtP3Even
import MidP3Even
import MidP3Odd
import MidP5AtN2Odd
import MidP5AtN3Even
import MidP5AtN3Odd
import MidP5Even
import Boundary22



namespace NumberCube.Half.Counts

private def Good (k : ℕ) (t : ℤ) : Prop :=
  1-6*((k*k:ℕ):ℤ) ≤ t ∧ ∀ a : ℤ, endStart (k*2) a = t →
    IsLeast (fixedSupport (k*2) a) (6*k^2)

private def Chain (k n : ℕ) (limit : ℤ) : Prop :=
  ∃ g : ℕ → ℤ, (∀ i, i < n → Good k (g i) ∧ g i < limit) ∧
    ∀ i j, i < j → j < n → g i < g j

private theorem extendChain {k n : ℕ} {limit : ℤ} (h : Chain k n limit)
    (lo : ℤ) (len : ℕ) (gap : limit ≤ lo)
    (ok : ∀ t : ℤ, lo ≤ t → t < lo + len → Good k t) :
    Chain k (n+len) (lo+len) := by
  obtain ⟨g,hg,mono⟩ := h
  refine ⟨fun i => if i < n then g i else lo + (i:ℤ) - n, ?_, ?_⟩
  · intro i hi
    dsimp only
    split
    · rename_i hin
      obtain ⟨a,b⟩ := hg i hin
      exact ⟨a,by omega⟩
    · exact ⟨ok _ (by omega) (by omega),by omega⟩
  · intro i j hij hj
    dsimp only
    by_cases hn : j < n
    · rw [if_pos (show i < n by omega),if_pos hn]
      exact mono i j hij hn
    rw [if_neg hn]
    split
    · rename_i hin
      have := (hg i hin).2
      omega
    · omega

set_option maxHeartbeats 16000000

private theorem reflectChain {k m : ℕ} {limit : ℤ} (chain : Chain k m limit) :
    ∃ a : Fin (m+m) → ℤ, Function.Injective a ∧
      ∀ i, IsLeast (fixedSupport (k*2) (a i)) (6*k^2) := by
  obtain ⟨g,hg,mono⟩ := chain
  let q : ℤ := ↑(k*k)
  let j := fun i : Fin (m+m) => if i.val < m then i.val else i.val-m
  have hj (i : Fin (m+m)) : j i < m := by unfold j; split <;> omega
  let a := fun i : Fin (m+m) => if i.val < m then g (j i) else 1-12*q-g (j i)
  have fold (i : Fin (m+m)) : endStart (k*2) (a i) = g (j i) := by
    have lower : 1-6*q ≤ g (j i) := (hg _ (hj i)).1.1
    unfold endStart
    have e : 3*((↑(k*2:ℕ)):ℤ)^2 = 12*q := by unfold q; push_cast; ring
    rw [e]
    unfold a
    split <;> omega
  refine ⟨a,?_,fun i => (hg _ (hj i)).1.2 _ (fold i)⟩
  intro i l eq
  have same : g (j i) = g (j l) := by rw [← fold, ← fold, eq]
  have ji : j i = j l := by
    rcases lt_trichotomy (j i) (j l) with h|h|h
    · exact False.elim ((mono _ _ h (hj l)).ne same)
    · exact h
    · exact False.elim ((mono _ _ h (hj i)).ne same.symm)
  apply Fin.ext
  have lower : 1-6*q ≤ g (j l) := (hg _ (hj l)).1.1
  unfold a at eq
  rw [ji] at eq
  unfold j at ji
  split_ifs at eq ji <;> omega

private theorem chain5 (k : ℕ) (hk : 3 ≤ k)
    (size : 25 = k*k) (par : k*k % 2 = 1) :
    Chain k 191 (3*((k*k:ℕ):ℤ)+1) := by
  let q : ℤ := ↑(k*k)
  have hq : q = 25 := by unfold q; omega
  have hp : q%2 = 1 := by unfold q; omega
  have h0 : Chain k 0 (1-6*q) := ⟨fun _ => 0, by intros; omega, by intros; omega⟩
  have h1 : Chain k 6 (((-6*q)+(1))+(6:ℕ)) := by
    apply extendChain h0 ((-6*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_Center k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h0
  have h2 : Chain k 12 (((-6*q)+(7))+(6:ℕ)) := by
    apply extendChain h1 ((-6*q)+(7)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_CenterMore k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h1
  have h3 : Chain k 13 (((-6*q)+(13))+(1:ℕ)) := by
    apply extendChain h2 ((-6*q)+(13)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN6AtP13 k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h2
  have h4 : Chain k 15 (((-11*q+1)/2+(1))+(2:ℕ)) := by
    apply extendChain h3 ((-11*q+1)/2+(1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11Odd k (k*k) 0 a (t-((-11*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h3
  have h5 : Chain k 18 (((-5*q)+(-8))+(3:ℕ)) := by
    apply extendChain h4 ((-5*q)+(-8)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveDown k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h4
  have h6 : Chain k 24 (((-5*q)+(-5))+(6:ℕ)) := by
    apply extendChain h5 ((-5*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveLow k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h5
  have h7 : Chain k 30 (((-5*q)+(1))+(6:ℕ)) := by
    apply extendChain h6 ((-5*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveHigh k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h6
  have h8 : Chain k 33 (((-5*q)+(7))+(3:ℕ)) := by
    apply extendChain h7 ((-5*q)+(7)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveUp k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h7
  have h9 : Chain k 38 (((-9*q+1)/2+(-2))+(5:ℕ)) := by
    apply extendChain h8 ((-9*q+1)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9Odd k (k*k) 0 a (t-((-9*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h8
  have h10 : Chain k 42 (((-4*q)+(-9))+(4:ℕ)) := by
    apply extendChain h9 ((-4*q)+(-9)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourDown k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h9
  have h11 : Chain k 48 (((-4*q)+(-5))+(6:ℕ)) := by
    apply extendChain h10 ((-4*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourLow k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h10
  have h12 : Chain k 54 (((-4*q)+(1))+(6:ℕ)) := by
    apply extendChain h11 ((-4*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourHigh k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h11
  have h13 : Chain k 58 (((-4*q)+(7))+(4:ℕ)) := by
    apply extendChain h12 ((-4*q)+(7)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourUp k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h12
  have h14 : Chain k 63 (((-7*q+1)/2+(-2))+(5:ℕ)) := by
    apply extendChain h13 ((-7*q+1)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7Odd k (k*k) 0 a (t-((-7*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h13
  have h15 : Chain k 66 (((-3*q)+(-9))+(3:ℕ)) := by
    apply extendChain h14 ((-3*q)+(-9)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeDown k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h14
  have h16 : Chain k 73 (((-3*q)+(-6))+(7:ℕ)) := by
    apply extendChain h15 ((-3*q)+(-6)) 7 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeLow k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h15
  have h17 : Chain k 79 (((-3*q)+(1))+(6:ℕ)) := by
    apply extendChain h16 ((-3*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeHigh k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h16
  have h18 : Chain k 80 (((-3*q)+(8))+(1:ℕ)) := by
    apply extendChain h17 ((-3*q)+(8)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeEight k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h17
  have h19 : Chain k 81 (((-5*q+1)/2+(-2))+(1:ℕ)) := by
    apply extendChain h18 ((-5*q+1)/2+(-2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtN2Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h18
  have h20 : Chain k 84 (((-5*q+1)/2+(-1))+(3:ℕ)) := by
    apply extendChain h19 ((-5*q+1)/2+(-1)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h19
  have h21 : Chain k 85 (((-5*q+1)/2+(2))+(1:ℕ)) := by
    apply extendChain h20 ((-5*q+1)/2+(2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtP2Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h20
  have h22 : Chain k 89 (((-2*q)+(-9))+(4:ℕ)) := by
    apply extendChain h21 ((-2*q)+(-9)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoDown k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h21
  have h23 : Chain k 95 (((-2*q)+(-5))+(6:ℕ)) := by
    apply extendChain h22 ((-2*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoLow k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h22
  have h24 : Chain k 100 (((-2*q)+(1))+(5:ℕ)) := by
    apply extendChain h23 ((-2*q)+(1)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoHigh k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h23
  have h25 : Chain k 102 (((-2*q)+(6))+(2:ℕ)) := by
    apply extendChain h24 ((-2*q)+(6)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoUp k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h24
  have h26 : Chain k 103 (((-2*q)+(9))+(1:ℕ)) := by
    apply extendChain h25 ((-2*q)+(9)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoNine k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h25
  have h27 : Chain k 106 (((-3*q+1)/2+(-2))+(3:ℕ)) := by
    apply extendChain h26 ((-3*q+1)/2+(-2)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3Odd k (k*k) 0 a (t-((-3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h26
  have h28 : Chain k 108 (((-3*q+1)/2+(1))+(2:ℕ)) := by
    apply extendChain h27 ((-3*q+1)/2+(1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3AtP1Odd k (k*k) 0 a (t-((-3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h27
  have h29 : Chain k 109 (((-1*q)+(-6))+(1:ℕ)) := by
    apply extendChain h28 ((-1*q)+(-6)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddFar k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h28
  have h30 : Chain k 113 (((-1*q)+(-5))+(4:ℕ)) := by
    apply extendChain h29 ((-1*q)+(-5)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddLow k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h29
  have h31 : Chain k 117 (((-1*q)+(-1))+(4:ℕ)) := by
    apply extendChain h30 ((-1*q)+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOdd k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h30
  have h32 : Chain k 118 (((-1*q)+(4))+(1:ℕ)) := by
    apply extendChain h31 ((-1*q)+(4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddFour k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h31
  have h33 : Chain k 119 (((0*q)+(-14))+(1:ℕ)) := by
    apply extendChain h32 ((0*q)+(-14)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourteenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h32
  have h34 : Chain k 125 (((0*q)+(-12))+(6:ℕ)) := by
    apply extendChain h33 ((0*q)+(-12)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeFar k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h33
  have h35 : Chain k 131 (((0*q)+(-6))+(6:ℕ)) := by
    apply extendChain h34 ((0*q)+(-6)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeNear k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h34
  have h36 : Chain k 137 (((0*q)+(1))+(6:ℕ)) := by
    apply extendChain h35 ((0*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SmallStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h35
  have h37 : Chain k 138 (((0*q)+(7))+(1:ℕ)) := by
    apply extendChain h36 ((0*q)+(7)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SevenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h36
  have h38 : Chain k 139 (((1*q+1)/2+(-1))+(1:ℕ)) := by
    apply extendChain h37 ((1*q+1)/2+(-1)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtN1Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h37
  have h39 : Chain k 141 (((1*q+1)/2+(0))+(2:ℕ)) := by
    apply extendChain h38 ((1*q+1)/2+(0)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h38
  have h40 : Chain k 142 (((1*q+1)/2+(2))+(1:ℕ)) := by
    apply extendChain h39 ((1*q+1)/2+(2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtP2Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h39
  have h41 : Chain k 148 (((1*q)+(-3))+(6:ℕ)) := by
    apply extendChain h40 ((1*q)+(-3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterLow k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h40
  have h42 : Chain k 154 (((1*q)+(3))+(6:ℕ)) := by
    apply extendChain h41 ((1*q)+(3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterHigh k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h41
  have h43 : Chain k 155 (((3*q+1)/2+(-3))+(1:ℕ)) := by
    apply extendChain h42 ((3*q+1)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtN3Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h42
  have h44 : Chain k 156 (((3*q+1)/2+(-2))+(1:ℕ)) := by
    apply extendChain h43 ((3*q+1)/2+(-2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtN2Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h43
  have h45 : Chain k 158 (((3*q+1)/2+(-1))+(2:ℕ)) := by
    apply extendChain h44 ((3*q+1)/2+(-1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h44
  have h46 : Chain k 160 (((3*q+1)/2+(1))+(2:ℕ)) := by
    apply extendChain h45 ((3*q+1)/2+(1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtP1Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h45
  have h47 : Chain k 164 (((2*q)+(-5))+(4:ℕ)) := by
    apply extendChain h46 ((2*q)+(-5)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOddLow k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h46
  have h48 : Chain k 167 (((2*q)+(-1))+(3:ℕ)) := by
    apply extendChain h47 ((2*q)+(-1)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOdd k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h47
  have h49 : Chain k 169 (((2*q)+(2))+(2:ℕ)) := by
    apply extendChain h48 ((2*q)+(2)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOddHigh k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h48
  have h50 : Chain k 175 (((3*q)+(-21))+(6:ℕ)) := by
    apply extendChain h49 ((3*q)+(-21)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a hk
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h49
  have h51 : Chain k 176 (((5*q+1)/2+(-3))+(1:ℕ)) := by
    apply extendChain h50 ((5*q+1)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN3Odd k (k*k) 0 a (t-((5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h50
  have h52 : Chain k 180 (((5*q+1)/2+(-2))+(4:ℕ)) := by
    apply extendChain h51 ((5*q+1)/2+(-2)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN2Odd k (k*k) 0 a (t-((5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h51
  have h53 : Chain k 191 (((3*q)+(-10))+(11:ℕ)) := by
    apply extendChain h52 ((3*q)+(-10)) 11 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a hk
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h52
  convert h53 using 1
  change 3*q+1 = _
  omega

private theorem chain6 (k : ℕ) (hk : 3 ≤ k)
    (size : 36 = k*k) (par : k*k % 2 = 0) :
    Chain k 217 (3*((k*k:ℕ):ℤ)+1) := by
  let q : ℤ := ↑(k*k)
  have hq : q = 36 := by unfold q; omega
  have hp : q%2 = 0 := by unfold q; omega
  have h0 : Chain k 0 (1-6*q) := ⟨fun _ => 0, by intros; omega, by intros; omega⟩
  have h1 : Chain k 6 (((-6*q)+(1))+(6:ℕ)) := by
    apply extendChain h0 ((-6*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_Center k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h0
  have h2 : Chain k 12 (((-6*q)+(7))+(6:ℕ)) := by
    apply extendChain h1 ((-6*q)+(7)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_CenterMore k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h1
  have h3 : Chain k 13 (((-6*q)+(13))+(1:ℕ)) := by
    apply extendChain h2 ((-6*q)+(13)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN6AtP13 k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h2
  have h4 : Chain k 14 (((-11*q+0)/2+(-4))+(1:ℕ)) := by
    apply extendChain h3 ((-11*q+0)/2+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtN4Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h3
  have h5 : Chain k 16 (((-11*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h4 ((-11*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtN3Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h4
  have h6 : Chain k 20 (((-11*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h5 ((-11*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h5
  have h7 : Chain k 22 (((-11*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h6 ((-11*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtP3Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h6
  have h8 : Chain k 24 (((-5*q)+(-11))+(2:ℕ)) := by
    apply extendChain h7 ((-5*q)+(-11)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveFar k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h7
  have h9 : Chain k 27 (((-5*q)+(-8))+(3:ℕ)) := by
    apply extendChain h8 ((-5*q)+(-8)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveDown k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h8
  have h10 : Chain k 33 (((-5*q)+(-5))+(6:ℕ)) := by
    apply extendChain h9 ((-5*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveLow k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h9
  have h11 : Chain k 39 (((-5*q)+(1))+(6:ℕ)) := by
    apply extendChain h10 ((-5*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveHigh k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h10
  have h12 : Chain k 42 (((-5*q)+(7))+(3:ℕ)) := by
    apply extendChain h11 ((-5*q)+(7)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveUp k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h11
  have h13 : Chain k 43 (((-9*q+0)/2+(-4))+(1:ℕ)) := by
    apply extendChain h12 ((-9*q+0)/2+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtN4Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h12
  have h14 : Chain k 45 (((-9*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h13 ((-9*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtN3Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h13
  have h15 : Chain k 49 (((-9*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h14 ((-9*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h14
  have h16 : Chain k 51 (((-9*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h15 ((-9*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtP3Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h15
  have h17 : Chain k 56 (((-4*q)+(-10))+(5:ℕ)) := by
    apply extendChain h16 ((-4*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourDown k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h16
  have h18 : Chain k 62 (((-4*q)+(-5))+(6:ℕ)) := by
    apply extendChain h17 ((-4*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourLow k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h17
  have h19 : Chain k 68 (((-4*q)+(1))+(6:ℕ)) := by
    apply extendChain h18 ((-4*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourHigh k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h18
  have h20 : Chain k 72 (((-4*q)+(7))+(4:ℕ)) := by
    apply extendChain h19 ((-4*q)+(7)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourUp k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h19
  have h21 : Chain k 74 (((-7*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h20 ((-7*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7AtN3Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h20
  have h22 : Chain k 78 (((-7*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h21 ((-7*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h21
  have h23 : Chain k 80 (((-7*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h22 ((-7*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7AtP3Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h22
  have h24 : Chain k 81 (((-3*q)+(-12))+(1:ℕ)) := by
    apply extendChain h23 ((-3*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN3AtN12 k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h23
  have h25 : Chain k 82 (((-3*q)+(-11))+(1:ℕ)) := by
    apply extendChain h24 ((-3*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeFar k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h24
  have h26 : Chain k 86 (((-3*q)+(-10))+(4:ℕ)) := by
    apply extendChain h25 ((-3*q)+(-10)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeDown k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h25
  have h27 : Chain k 93 (((-3*q)+(-6))+(7:ℕ)) := by
    apply extendChain h26 ((-3*q)+(-6)) 7 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeLow k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h26
  have h28 : Chain k 99 (((-3*q)+(1))+(6:ℕ)) := by
    apply extendChain h27 ((-3*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeHigh k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h27
  have h29 : Chain k 100 (((-3*q)+(8))+(1:ℕ)) := by
    apply extendChain h28 ((-3*q)+(8)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeEight k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h28
  have h30 : Chain k 103 (((-5*q+0)/2+(-4))+(3:ℕ)) := by
    apply extendChain h29 ((-5*q+0)/2+(-4)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtN4Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h29
  have h31 : Chain k 107 (((-5*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h30 ((-5*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h30
  have h32 : Chain k 108 (((-5*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h31 ((-5*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtP3Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h31
  have h33 : Chain k 109 (((-2*q)+(-12))+(1:ℕ)) := by
    apply extendChain h32 ((-2*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN2AtN12 k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h32
  have h34 : Chain k 110 (((-2*q)+(-11))+(1:ℕ)) := by
    apply extendChain h33 ((-2*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoFar k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h33
  have h35 : Chain k 115 (((-2*q)+(-10))+(5:ℕ)) := by
    apply extendChain h34 ((-2*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoDown k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h34
  have h36 : Chain k 121 (((-2*q)+(-5))+(6:ℕ)) := by
    apply extendChain h35 ((-2*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoLow k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h35
  have h37 : Chain k 126 (((-2*q)+(1))+(5:ℕ)) := by
    apply extendChain h36 ((-2*q)+(1)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoHigh k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h36
  have h38 : Chain k 128 (((-2*q)+(6))+(2:ℕ)) := by
    apply extendChain h37 ((-2*q)+(6)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoUp k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h37
  have h39 : Chain k 129 (((-2*q)+(9))+(1:ℕ)) := by
    apply extendChain h38 ((-2*q)+(9)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoNine k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h38
  have h40 : Chain k 132 (((-3*q+0)/2+(-4))+(3:ℕ)) := by
    apply extendChain h39 ((-3*q+0)/2+(-4)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3AtN4Even k (k*k) 0 a (t-((-3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h39
  have h41 : Chain k 136 (((-3*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h40 ((-3*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3Even k (k*k) 0 a (t-((-3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h40
  have h42 : Chain k 137 (((-1*q)+(-5))+(1:ℕ)) := by
    apply extendChain h41 ((-1*q)+(-5)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualN1AtN5Even k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h41
  have h43 : Chain k 138 (((-1*q)+(-4))+(1:ℕ)) := by
    apply extendChain h42 ((-1*q)+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualN1AtN4Even k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h42
  have h44 : Chain k 143 (((-1*q)+(-3))+(5:ℕ)) := by
    apply extendChain h43 ((-1*q)+(-3)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusEven k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h43
  have h45 : Chain k 144 (((-1*q)+(3))+(1:ℕ)) := by
    apply extendChain h44 ((-1*q)+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusEvenThree k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h44
  have h46 : Chain k 145 (((0*q)+(-14))+(1:ℕ)) := by
    apply extendChain h45 ((0*q)+(-14)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourteenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h45
  have h47 : Chain k 151 (((0*q)+(-12))+(6:ℕ)) := by
    apply extendChain h46 ((0*q)+(-12)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeFar k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h46
  have h48 : Chain k 157 (((0*q)+(-6))+(6:ℕ)) := by
    apply extendChain h47 ((0*q)+(-6)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeNear k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h47
  have h49 : Chain k 163 (((0*q)+(1))+(6:ℕ)) := by
    apply extendChain h48 ((0*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SmallStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h48
  have h50 : Chain k 164 (((0*q)+(7))+(1:ℕ)) := by
    apply extendChain h49 ((0*q)+(7)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SevenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h49
  have h51 : Chain k 167 (((1*q+0)/2+(0))+(3:ℕ)) := by
    apply extendChain h50 ((1*q+0)/2+(0)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1Even k (k*k) 0 a (t-((1*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h50
  have h52 : Chain k 168 (((1*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h51 ((1*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtP3Even k (k*k) 0 a (t-((1*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h51
  have h53 : Chain k 174 (((1*q)+(-3))+(6:ℕ)) := by
    apply extendChain h52 ((1*q)+(-3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterLow k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h52
  have h54 : Chain k 180 (((1*q)+(3))+(6:ℕ)) := by
    apply extendChain h53 ((1*q)+(3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterHigh k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h53
  have h55 : Chain k 185 (((3*q+0)/2+(-2))+(5:ℕ)) := by
    apply extendChain h54 ((3*q+0)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3Even k (k*k) 0 a (t-((3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h54
  have h56 : Chain k 186 (((3*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h55 ((3*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtP3Even k (k*k) 0 a (t-((3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h55
  have h57 : Chain k 187 (((2*q)+(-4))+(1:ℕ)) := by
    apply extendChain h56 ((2*q)+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtN4Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h56
  have h58 : Chain k 188 (((2*q)+(-3))+(1:ℕ)) := by
    apply extendChain h57 ((2*q)+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtN3Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h57
  have h59 : Chain k 193 (((2*q)+(-2))+(5:ℕ)) := by
    apply extendChain h58 ((2*q)+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleEven k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h58
  have h60 : Chain k 195 (((2*q)+(3))+(2:ℕ)) := by
    apply extendChain h59 ((2*q)+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtP3Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h59
  have h61 : Chain k 196 (((5*q+0)/2+(-3))+(1:ℕ)) := by
    apply extendChain h60 ((5*q+0)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN3Even k (k*k) 0 a (t-((5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h60
  have h62 : Chain k 200 (((5*q+0)/2+(-2))+(4:ℕ)) := by
    apply extendChain h61 ((5*q+0)/2+(-2)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5Even k (k*k) 0 a (t-((5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h61
  have h63 : Chain k 217 (((3*q)+(-16))+(17:ℕ)) := by
    apply extendChain h62 ((3*q)+(-16)) 17 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a hk
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h62
  convert h63 using 1
  change 3*q+1 = _
  omega

private theorem chain7 (k : ℕ) (hk : 3 ≤ k)
    (size : 49 ≤ k*k) (par : k*k % 2 = 1) :
    Chain k 208 (3*((k*k:ℕ):ℤ)+1) := by
  let q : ℤ := ↑(k*k)
  have hq : 49 ≤ q := by unfold q; omega
  have hp : q%2 = 1 := by unfold q; omega
  have h0 : Chain k 0 (1-6*q) := ⟨fun _ => 0, by intros; omega, by intros; omega⟩
  have h1 : Chain k 6 (((-6*q)+(1))+(6:ℕ)) := by
    apply extendChain h0 ((-6*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_Center k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h0
  have h2 : Chain k 12 (((-6*q)+(7))+(6:ℕ)) := by
    apply extendChain h1 ((-6*q)+(7)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_CenterMore k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h1
  have h3 : Chain k 13 (((-6*q)+(13))+(1:ℕ)) := by
    apply extendChain h2 ((-6*q)+(13)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN6AtP13 k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h2
  have h4 : Chain k 18 (((-11*q+1)/2+(-2))+(5:ℕ)) := by
    apply extendChain h3 ((-11*q+1)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11Odd k (k*k) 0 a (t-((-11*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h3
  have h5 : Chain k 20 (((-5*q)+(-11))+(2:ℕ)) := by
    apply extendChain h4 ((-5*q)+(-11)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveFar k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h4
  have h6 : Chain k 23 (((-5*q)+(-8))+(3:ℕ)) := by
    apply extendChain h5 ((-5*q)+(-8)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveDown k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h5
  have h7 : Chain k 29 (((-5*q)+(-5))+(6:ℕ)) := by
    apply extendChain h6 ((-5*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveLow k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h6
  have h8 : Chain k 35 (((-5*q)+(1))+(6:ℕ)) := by
    apply extendChain h7 ((-5*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveHigh k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h7
  have h9 : Chain k 38 (((-5*q)+(7))+(3:ℕ)) := by
    apply extendChain h8 ((-5*q)+(7)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveUp k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h8
  have h10 : Chain k 43 (((-9*q+1)/2+(-2))+(5:ℕ)) := by
    apply extendChain h9 ((-9*q+1)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9Odd k (k*k) 0 a (t-((-9*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h9
  have h11 : Chain k 48 (((-4*q)+(-10))+(5:ℕ)) := by
    apply extendChain h10 ((-4*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourDown k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h10
  have h12 : Chain k 54 (((-4*q)+(-5))+(6:ℕ)) := by
    apply extendChain h11 ((-4*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourLow k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h11
  have h13 : Chain k 60 (((-4*q)+(1))+(6:ℕ)) := by
    apply extendChain h12 ((-4*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourHigh k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h12
  have h14 : Chain k 64 (((-4*q)+(7))+(4:ℕ)) := by
    apply extendChain h13 ((-4*q)+(7)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourUp k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h13
  have h15 : Chain k 69 (((-7*q+1)/2+(-2))+(5:ℕ)) := by
    apply extendChain h14 ((-7*q+1)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7Odd k (k*k) 0 a (t-((-7*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h14
  have h16 : Chain k 70 (((-3*q)+(-12))+(1:ℕ)) := by
    apply extendChain h15 ((-3*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN3AtN12 k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h15
  have h17 : Chain k 71 (((-3*q)+(-11))+(1:ℕ)) := by
    apply extendChain h16 ((-3*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeFar k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h16
  have h18 : Chain k 75 (((-3*q)+(-10))+(4:ℕ)) := by
    apply extendChain h17 ((-3*q)+(-10)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeDown k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h17
  have h19 : Chain k 82 (((-3*q)+(-6))+(7:ℕ)) := by
    apply extendChain h18 ((-3*q)+(-6)) 7 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeLow k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h18
  have h20 : Chain k 88 (((-3*q)+(1))+(6:ℕ)) := by
    apply extendChain h19 ((-3*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeHigh k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h19
  have h21 : Chain k 89 (((-3*q)+(8))+(1:ℕ)) := by
    apply extendChain h20 ((-3*q)+(8)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeEight k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h20
  have h22 : Chain k 90 (((-5*q+1)/2+(-2))+(1:ℕ)) := by
    apply extendChain h21 ((-5*q+1)/2+(-2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtN2Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h21
  have h23 : Chain k 93 (((-5*q+1)/2+(-1))+(3:ℕ)) := by
    apply extendChain h22 ((-5*q+1)/2+(-1)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h22
  have h24 : Chain k 94 (((-5*q+1)/2+(2))+(1:ℕ)) := by
    apply extendChain h23 ((-5*q+1)/2+(2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtP2Odd k (k*k) 0 a (t-((-5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h23
  have h25 : Chain k 95 (((-2*q)+(-12))+(1:ℕ)) := by
    apply extendChain h24 ((-2*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN2AtN12 k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h24
  have h26 : Chain k 96 (((-2*q)+(-11))+(1:ℕ)) := by
    apply extendChain h25 ((-2*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoFar k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h25
  have h27 : Chain k 101 (((-2*q)+(-10))+(5:ℕ)) := by
    apply extendChain h26 ((-2*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoDown k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h26
  have h28 : Chain k 107 (((-2*q)+(-5))+(6:ℕ)) := by
    apply extendChain h27 ((-2*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoLow k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h27
  have h29 : Chain k 112 (((-2*q)+(1))+(5:ℕ)) := by
    apply extendChain h28 ((-2*q)+(1)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoHigh k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h28
  have h30 : Chain k 114 (((-2*q)+(6))+(2:ℕ)) := by
    apply extendChain h29 ((-2*q)+(6)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoUp k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h29
  have h31 : Chain k 115 (((-2*q)+(9))+(1:ℕ)) := by
    apply extendChain h30 ((-2*q)+(9)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoNine k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h30
  have h32 : Chain k 118 (((-3*q+1)/2+(-2))+(3:ℕ)) := by
    apply extendChain h31 ((-3*q+1)/2+(-2)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3Odd k (k*k) 0 a (t-((-3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h31
  have h33 : Chain k 120 (((-3*q+1)/2+(1))+(2:ℕ)) := by
    apply extendChain h32 ((-3*q+1)/2+(1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3AtP1Odd k (k*k) 0 a (t-((-3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h32
  have h34 : Chain k 121 (((-1*q)+(-6))+(1:ℕ)) := by
    apply extendChain h33 ((-1*q)+(-6)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddFar k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h33
  have h35 : Chain k 125 (((-1*q)+(-5))+(4:ℕ)) := by
    apply extendChain h34 ((-1*q)+(-5)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddLow k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h34
  have h36 : Chain k 129 (((-1*q)+(-1))+(4:ℕ)) := by
    apply extendChain h35 ((-1*q)+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOdd k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h35
  have h37 : Chain k 130 (((-1*q)+(4))+(1:ℕ)) := by
    apply extendChain h36 ((-1*q)+(4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusOddFour k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h36
  have h38 : Chain k 131 (((0*q)+(-14))+(1:ℕ)) := by
    apply extendChain h37 ((0*q)+(-14)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourteenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h37
  have h39 : Chain k 137 (((0*q)+(-12))+(6:ℕ)) := by
    apply extendChain h38 ((0*q)+(-12)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeFar k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h38
  have h40 : Chain k 143 (((0*q)+(-6))+(6:ℕ)) := by
    apply extendChain h39 ((0*q)+(-6)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeNear k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h39
  have h41 : Chain k 149 (((0*q)+(1))+(6:ℕ)) := by
    apply extendChain h40 ((0*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SmallStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h40
  have h42 : Chain k 150 (((0*q)+(7))+(1:ℕ)) := by
    apply extendChain h41 ((0*q)+(7)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SevenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h41
  have h43 : Chain k 151 (((1*q+1)/2+(-1))+(1:ℕ)) := by
    apply extendChain h42 ((1*q+1)/2+(-1)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtN1Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h42
  have h44 : Chain k 153 (((1*q+1)/2+(0))+(2:ℕ)) := by
    apply extendChain h43 ((1*q+1)/2+(0)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h43
  have h45 : Chain k 154 (((1*q+1)/2+(2))+(1:ℕ)) := by
    apply extendChain h44 ((1*q+1)/2+(2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtP2Odd k (k*k) 0 a (t-((1*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h44
  have h46 : Chain k 160 (((1*q)+(-3))+(6:ℕ)) := by
    apply extendChain h45 ((1*q)+(-3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterLow k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h45
  have h47 : Chain k 166 (((1*q)+(3))+(6:ℕ)) := by
    apply extendChain h46 ((1*q)+(3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterHigh k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h46
  have h48 : Chain k 167 (((3*q+1)/2+(-3))+(1:ℕ)) := by
    apply extendChain h47 ((3*q+1)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtN3Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h47
  have h49 : Chain k 168 (((3*q+1)/2+(-2))+(1:ℕ)) := by
    apply extendChain h48 ((3*q+1)/2+(-2)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtN2Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h48
  have h50 : Chain k 170 (((3*q+1)/2+(-1))+(2:ℕ)) := by
    apply extendChain h49 ((3*q+1)/2+(-1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h49
  have h51 : Chain k 172 (((3*q+1)/2+(1))+(2:ℕ)) := by
    apply extendChain h50 ((3*q+1)/2+(1)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtP1Odd k (k*k) 0 a (t-((3*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h50
  have h52 : Chain k 176 (((2*q)+(-5))+(4:ℕ)) := by
    apply extendChain h51 ((2*q)+(-5)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOddLow k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h51
  have h53 : Chain k 179 (((2*q)+(-1))+(3:ℕ)) := by
    apply extendChain h52 ((2*q)+(-1)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOdd k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h52
  have h54 : Chain k 181 (((2*q)+(2))+(2:ℕ)) := by
    apply extendChain h53 ((2*q)+(2)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleOddHigh k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h53
  have h55 : Chain k 182 (((5*q+1)/2+(-3))+(1:ℕ)) := by
    apply extendChain h54 ((5*q+1)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN3Odd k (k*k) 0 a (t-((5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h54
  have h56 : Chain k 186 (((5*q+1)/2+(-2))+(4:ℕ)) := by
    apply extendChain h55 ((5*q+1)/2+(-2)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN2Odd k (k*k) 0 a (t-((5*q+1)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h55
  have h57 : Chain k 208 (((3*q)+(-21))+(22:ℕ)) := by
    apply extendChain h56 ((3*q)+(-21)) 22 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a hk
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h56
  convert h57 using 1
  change 3*q+1 = _
  omega

private theorem chain8 (k : ℕ) (hk : 3 ≤ k)
    (size : 49 ≤ k*k) (par : k*k % 2 = 0) :
    Chain k 222 (3*((k*k:ℕ):ℤ)+1) := by
  let q : ℤ := ↑(k*k)
  have hq : 49 ≤ q := by unfold q; omega
  have hp : q%2 = 0 := by unfold q; omega
  have h0 : Chain k 0 (1-6*q) := ⟨fun _ => 0, by intros; omega, by intros; omega⟩
  have h1 : Chain k 6 (((-6*q)+(1))+(6:ℕ)) := by
    apply extendChain h0 ((-6*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_Center k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h0
  have h2 : Chain k 12 (((-6*q)+(7))+(6:ℕ)) := by
    apply extendChain h1 ((-6*q)+(7)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_CenterMore k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h1
  have h3 : Chain k 13 (((-6*q)+(13))+(1:ℕ)) := by
    apply extendChain h2 ((-6*q)+(13)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN6AtP13 k (k*k) 0 a (t-((-6*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h2
  have h4 : Chain k 14 (((-11*q+0)/2+(-4))+(1:ℕ)) := by
    apply extendChain h3 ((-11*q+0)/2+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtN4Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h3
  have h5 : Chain k 16 (((-11*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h4 ((-11*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtN3Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h4
  have h6 : Chain k 20 (((-11*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h5 ((-11*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h5
  have h7 : Chain k 22 (((-11*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h6 ((-11*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN11AtP3Even k (k*k) 0 a (t-((-11*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h6
  have h8 : Chain k 24 (((-5*q)+(-11))+(2:ℕ)) := by
    apply extendChain h7 ((-5*q)+(-11)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveFar k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h7
  have h9 : Chain k 27 (((-5*q)+(-8))+(3:ℕ)) := by
    apply extendChain h8 ((-5*q)+(-8)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveDown k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h8
  have h10 : Chain k 33 (((-5*q)+(-5))+(6:ℕ)) := by
    apply extendChain h9 ((-5*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveLow k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h9
  have h11 : Chain k 39 (((-5*q)+(1))+(6:ℕ)) := by
    apply extendChain h10 ((-5*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveHigh k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h10
  have h12 : Chain k 42 (((-5*q)+(7))+(3:ℕ)) := by
    apply extendChain h11 ((-5*q)+(7)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FiveUp k (k*k) 0 a (t-((-5*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h11
  have h13 : Chain k 43 (((-9*q+0)/2+(-4))+(1:ℕ)) := by
    apply extendChain h12 ((-9*q+0)/2+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtN4Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h12
  have h14 : Chain k 45 (((-9*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h13 ((-9*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtN3Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h13
  have h15 : Chain k 49 (((-9*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h14 ((-9*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h14
  have h16 : Chain k 51 (((-9*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h15 ((-9*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN9AtP3Even k (k*k) 0 a (t-((-9*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h15
  have h17 : Chain k 56 (((-4*q)+(-10))+(5:ℕ)) := by
    apply extendChain h16 ((-4*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourDown k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h16
  have h18 : Chain k 62 (((-4*q)+(-5))+(6:ℕ)) := by
    apply extendChain h17 ((-4*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourLow k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h17
  have h19 : Chain k 68 (((-4*q)+(1))+(6:ℕ)) := by
    apply extendChain h18 ((-4*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourHigh k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h18
  have h20 : Chain k 72 (((-4*q)+(7))+(4:ℕ)) := by
    apply extendChain h19 ((-4*q)+(7)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourUp k (k*k) 0 a (t-((-4*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h19
  have h21 : Chain k 74 (((-7*q+0)/2+(-3))+(2:ℕ)) := by
    apply extendChain h20 ((-7*q+0)/2+(-3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7AtN3Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h20
  have h22 : Chain k 78 (((-7*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h21 ((-7*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h21
  have h23 : Chain k 80 (((-7*q+0)/2+(3))+(2:ℕ)) := by
    apply extendChain h22 ((-7*q+0)/2+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN7AtP3Even k (k*k) 0 a (t-((-7*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h22
  have h24 : Chain k 81 (((-3*q)+(-12))+(1:ℕ)) := by
    apply extendChain h23 ((-3*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN3AtN12 k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h23
  have h25 : Chain k 82 (((-3*q)+(-11))+(1:ℕ)) := by
    apply extendChain h24 ((-3*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeFar k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h24
  have h26 : Chain k 86 (((-3*q)+(-10))+(4:ℕ)) := by
    apply extendChain h25 ((-3*q)+(-10)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeDown k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h25
  have h27 : Chain k 93 (((-3*q)+(-6))+(7:ℕ)) := by
    apply extendChain h26 ((-3*q)+(-6)) 7 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeLow k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h26
  have h28 : Chain k 99 (((-3*q)+(1))+(6:ℕ)) := by
    apply extendChain h27 ((-3*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeHigh k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h27
  have h29 : Chain k 100 (((-3*q)+(8))+(1:ℕ)) := by
    apply extendChain h28 ((-3*q)+(8)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_ThreeEight k (k*k) 0 a (t-((-3*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h28
  have h30 : Chain k 103 (((-5*q+0)/2+(-4))+(3:ℕ)) := by
    apply extendChain h29 ((-5*q+0)/2+(-4)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtN4Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h29
  have h31 : Chain k 107 (((-5*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h30 ((-5*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h30
  have h32 : Chain k 108 (((-5*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h31 ((-5*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN5AtP3Even k (k*k) 0 a (t-((-5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h31
  have h33 : Chain k 109 (((-2*q)+(-12))+(1:ℕ)) := by
    apply extendChain h32 ((-2*q)+(-12)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_BandN2AtN12 k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h32
  have h34 : Chain k 110 (((-2*q)+(-11))+(1:ℕ)) := by
    apply extendChain h33 ((-2*q)+(-11)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoFar k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h33
  have h35 : Chain k 115 (((-2*q)+(-10))+(5:ℕ)) := by
    apply extendChain h34 ((-2*q)+(-10)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoDown k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h34
  have h36 : Chain k 121 (((-2*q)+(-5))+(6:ℕ)) := by
    apply extendChain h35 ((-2*q)+(-5)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoLow k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h35
  have h37 : Chain k 126 (((-2*q)+(1))+(5:ℕ)) := by
    apply extendChain h36 ((-2*q)+(1)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoHigh k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h36
  have h38 : Chain k 128 (((-2*q)+(6))+(2:ℕ)) := by
    apply extendChain h37 ((-2*q)+(6)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoUp k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h37
  have h39 : Chain k 129 (((-2*q)+(9))+(1:ℕ)) := by
    apply extendChain h38 ((-2*q)+(9)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_TwoNine k (k*k) 0 a (t-((-2*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h38
  have h40 : Chain k 132 (((-3*q+0)/2+(-4))+(3:ℕ)) := by
    apply extendChain h39 ((-3*q+0)/2+(-4)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3AtN4Even k (k*k) 0 a (t-((-3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h39
  have h41 : Chain k 136 (((-3*q+0)/2+(-1))+(4:ℕ)) := by
    apply extendChain h40 ((-3*q+0)/2+(-1)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidN3Even k (k*k) 0 a (t-((-3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h40
  have h42 : Chain k 137 (((-1*q)+(-5))+(1:ℕ)) := by
    apply extendChain h41 ((-1*q)+(-5)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualN1AtN5Even k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h41
  have h43 : Chain k 138 (((-1*q)+(-4))+(1:ℕ)) := by
    apply extendChain h42 ((-1*q)+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualN1AtN4Even k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h42
  have h44 : Chain k 143 (((-1*q)+(-3))+(5:ℕ)) := by
    apply extendChain h43 ((-1*q)+(-3)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusEven k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h43
  have h45 : Chain k 144 (((-1*q)+(3))+(1:ℕ)) := by
    apply extendChain h44 ((-1*q)+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MinusEvenThree k (k*k) 0 a (t-((-1*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h44
  have h46 : Chain k 145 (((0*q)+(-14))+(1:ℕ)) := by
    apply extendChain h45 ((0*q)+(-14)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_FourteenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h45
  have h47 : Chain k 151 (((0*q)+(-12))+(6:ℕ)) := by
    apply extendChain h46 ((0*q)+(-12)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeFar k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h46
  have h48 : Chain k 157 (((0*q)+(-6))+(6:ℕ)) := by
    apply extendChain h47 ((0*q)+(-6)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_NegativeNear k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h47
  have h49 : Chain k 163 (((0*q)+(1))+(6:ℕ)) := by
    apply extendChain h48 ((0*q)+(1)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SmallStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h48
  have h50 : Chain k 164 (((0*q)+(7))+(1:ℕ)) := by
    apply extendChain h49 ((0*q)+(7)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_SevenStart k (k*k) 0 a (t-((0*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h49
  have h51 : Chain k 167 (((1*q+0)/2+(0))+(3:ℕ)) := by
    apply extendChain h50 ((1*q+0)/2+(0)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1Even k (k*k) 0 a (t-((1*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h50
  have h52 : Chain k 168 (((1*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h51 ((1*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP1AtP3Even k (k*k) 0 a (t-((1*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h51
  have h53 : Chain k 174 (((1*q)+(-3))+(6:ℕ)) := by
    apply extendChain h52 ((1*q)+(-3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterLow k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h52
  have h54 : Chain k 180 (((1*q)+(3))+(6:ℕ)) := by
    apply extendChain h53 ((1*q)+(3)) 6 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_QuarterHigh k (k*k) 0 a (t-((1*q))) (by omega) (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h53
  have h55 : Chain k 185 (((3*q+0)/2+(-2))+(5:ℕ)) := by
    apply extendChain h54 ((3*q+0)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3Even k (k*k) 0 a (t-((3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h54
  have h56 : Chain k 186 (((3*q+0)/2+(3))+(1:ℕ)) := by
    apply extendChain h55 ((3*q+0)/2+(3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP3AtP3Even k (k*k) 0 a (t-((3*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h55
  have h57 : Chain k 187 (((2*q)+(-4))+(1:ℕ)) := by
    apply extendChain h56 ((2*q)+(-4)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtN4Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h56
  have h58 : Chain k 188 (((2*q)+(-3))+(1:ℕ)) := by
    apply extendChain h57 ((2*q)+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtN3Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h57
  have h59 : Chain k 193 (((2*q)+(-2))+(5:ℕ)) := by
    apply extendChain h58 ((2*q)+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DoubleEven k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h58
  have h60 : Chain k 195 (((2*q)+(3))+(2:ℕ)) := by
    apply extendChain h59 ((2*q)+(3)) 2 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_DualP2AtP3Even k (k*k) 0 a (t-((2*q))) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h59
  have h61 : Chain k 196 (((5*q+0)/2+(-3))+(1:ℕ)) := by
    apply extendChain h60 ((5*q+0)/2+(-3)) 1 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5AtN3Even k (k*k) 0 a (t-((5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h60
  have h62 : Chain k 200 (((5*q+0)/2+(-2))+(4:ℕ)) := by
    apply extendChain h61 ((5*q+0)/2+(-2)) 4 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply scaled_MidP5Even k (k*k) 0 a (t-((5*q+0)/2)) (by omega) par (by simp) (by omega) (by omega)
    rw [ha]
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, sub_zero]
    unfold q
    omega
  clear h61
  have h63 : Chain k 222 (((3*q)+(-21))+(22:ℕ)) := by
    apply extendChain h62 ((3*q)+(-21)) 22 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a hk
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h62
  convert h63 using 1
  change 3*q+1 = _
  omega


/-- Number of distinct starts certified here. This need not be maximal. -/
def guarantee (k : ℕ) : ℕ :=
  if k = 5 then 382 else if k = 6 then 434 else if k%2 = 0 then 444 else 416

theorem certified (k : ℕ) (hk : 5 ≤ k) :
    ∃ a : Fin (guarantee k) → ℤ, Function.Injective a ∧
      ∀ i, IsLeast (fixedSupport (k*2) (a i)) (6*k^2) := by
  unfold guarantee
  by_cases a : k = 5
  · subst k
    exact reflectChain (chain5 5 (by decide) (by decide) (by decide))
  by_cases b : k = 6
  · subst k
    exact reflectChain (chain6 6 (by decide) (by decide) (by decide))
  have hk7 : 7 ≤ k := by omega
  have size : 49 ≤ k*k := Nat.mul_le_mul hk7 hk7
  rw [if_neg a, if_neg b]
  by_cases p : k%2 = 0
  · rw [if_pos p]
    exact reflectChain (chain8 k (by omega) size (by rw [Nat.mul_mod,p]))
  · rw [if_neg p]
    exact reflectChain (chain7 k (by omega) size (by rw [Nat.mul_mod,show k%2=1 by omega]))

end NumberCube.Half.Counts
