import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Ring

namespace ProgressionExport
open Finset
set_option maxHeartbeats 1200000

def delta (d : ℤ) (f : ℤ → ℤ) (z : ℤ) := f z - f (z+d)

def prefixSum (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) : ℤ :=
  if z < 0 then 0 else f z + prefixSum d hd f (z-d)
termination_by (z+1).toNat
decreasing_by omega

private theorem prefix_delta (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) :
    prefixSum d hd f z - prefixSum d hd f (z-d) = if z < 0 then 0 else f z := by
  rw [prefixSum]
  split
  · rw [prefixSum, if_pos (by omega)]
    omega
  · omega

theorem onto (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) : ∃ g, delta d g = f := by
  let r (z : ℤ) := f (-z-1)
  refine ⟨fun z => prefixSum d hd r (-z-1) - prefixSum d hd f (z-d), ?_⟩
  funext z
  have a := prefix_delta d hd f z
  have b := prefix_delta d hd r (-z-1)
  have e : r (-z-1) = f z := by simp only [r,show -(-z-1)-1 = z by omega]
  rw [e] at b
  simp only [delta,show -(z+d)-1 = -z-1-d by omega,show z+d-d=z by omega]
  split at a <;> split at b <;> omega


/-- The progression is taken in its original direction, with multiplicity. -/
def seq (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) : ℤ :=
  ∑ i ∈ range n, f (a+(i:ℤ)*d)

private theorem forward (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) :
    seq a n d (delta d f) = f a - f (a+(n:ℤ)*d) := by
  unfold seq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    simp only [delta,Nat.cast_succ,add_mul,one_mul,←add_assoc]
    omega

private theorem backward (a : ℤ) (n : ℕ) (d : ℤ) (f : ℤ → ℤ) :
    seq a n (-d) (delta d f) = f (a+d-(n:ℤ)*d) - f (a+d) := by
  unfold seq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    simp only [delta,Nat.cast_succ,add_mul,one_mul,mul_neg]
    rw [show a+d-((n:ℤ)*d+d) = a+ -((n:ℤ)*d) by omega,
        show a+ -((n:ℤ)*d)+d = a+d-(n:ℤ)*d by omega]
    omega

private theorem swap (a b : ℤ) (g : ℤ → ℤ) :
    delta a (delta b g) = delta b (delta a g) := by
  funext x
  simp only [delta,show x+a+b=x+b+a by omega]
  omega

theorem affineLaw (x0 x1 : ℕ) (f : ℤ → ℤ) :
    seq ((-5) + 2*(x0:ℤ) + (-7)*(x1:ℤ)) (1 + 2*x1) (-1) f +
      seq (19 + (-31)*(x0:ℤ) + 4*(x1:ℤ)) (2 + x0 + x1) 3 f =
    seq (19 + (-31)*(x0:ℤ) + 4*(x1:ℤ)) (2 + x0 + x1) 3 f +
      seq ((-5) + 2*(x0:ℤ) + (-7)*(x1:ℤ)) (1 + 2*x1) (-1) f := by
  obtain ⟨g0,h0⟩ := onto 1 (by decide) f
  obtain ⟨g1,h1⟩ := onto 3 (by decide) g0
  rw [← h0, ← h1]
  simp only [backward]
  have e1 : (delta 1 (delta 3 g1)) = (delta 3 (delta 1 g1)) := by
    rw [swap 1 3 g1]
  rw [e1]
  simp only [forward]
  (try simp only [delta,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one]) <;> ring_nf

end ProgressionExport
