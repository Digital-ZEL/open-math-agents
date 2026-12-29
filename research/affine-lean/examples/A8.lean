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

theorem affineLaw (x0 x1 x2 : ℕ) (f : ℤ → ℤ) :
    2 * seq (3 + (-5)*(x0:ℤ) + 2*(x1:ℤ)) (4 + 8*x0 + 4*x1 + 12*x2) (-3) f +
      3 * seq ((-1) + 6*(x0:ℤ) + 3*(x2:ℤ)) (4*x0 + 2*x1 + 2*x2) 1 f =
    2 * seq (3 + (-5)*(x0:ℤ) + 2*(x1:ℤ)) (1 + 2*x0 + x1 + 3*x2) (-12) f +
      2 * seq ((-29)*(x0:ℤ) + (-10)*(x1:ℤ) + (-36)*(x2:ℤ)) (1 + 2*x0 + x1 + 3*x2) 12 f +
      2 * seq ((-3) + (-5)*(x0:ℤ) + 2*(x1:ℤ)) (1 + 2*x0 + x1 + 3*x2) (-12) f +
      2 * seq ((-6) + (-29)*(x0:ℤ) + (-10)*(x1:ℤ) + (-36)*(x2:ℤ)) (1 + 2*x0 + x1 + 3*x2) 12 f +
      3 * seq ((-1) + 6*(x0:ℤ) + 3*(x2:ℤ)) (2*x0 + x1 + x2) 2 f +
      3 * seq ((-2) + 10*(x0:ℤ) + 2*(x1:ℤ) + 5*(x2:ℤ)) (2*x0 + x1 + x2) (-2) f := by
  obtain ⟨g0,h0⟩ := onto 1 (by decide) f
  obtain ⟨g1,h1⟩ := onto 2 (by decide) g0
  obtain ⟨g2,h2⟩ := onto 3 (by decide) g1
  obtain ⟨g3,h3⟩ := onto 12 (by decide) g2
  rw [← h0, ← h1, ← h2, ← h3]
  simp only [forward]
  have e1 : (delta 1 (delta 2 (delta 3 (delta 12 g3)))) = (delta 2 (delta 1 (delta 3 (delta 12 g3)))) := by
    rw [swap 1 2 (delta 3 (delta 12 g3))]
  rw [e1]
  simp only [backward,forward]
  have e2 : (delta 2 (delta 1 (delta 3 (delta 12 g3)))) = (delta 3 (delta 2 (delta 1 (delta 12 g3)))) := by
    rw [swap 1 3 (delta 12 g3), swap 2 3 (delta 1 (delta 12 g3))]
  rw [e2]
  simp only [backward]
  have e3 : (delta 3 (delta 2 (delta 1 (delta 12 g3)))) = (delta 12 (delta 3 (delta 2 (delta 1 g3)))) := by
    rw [swap 1 12 g3, swap 2 12 (delta 1 g3), swap 3 12 (delta 2 (delta 1 g3))]
  rw [e3]
  simp only [backward,forward]
  (try simp only [delta,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one]) <;> ring_nf

end ProgressionExport
