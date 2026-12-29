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
    seq (68 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (65 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (64 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (71 + 11*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (70 + 11*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (66 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (57 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (84 + 12*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (27 + 3*(x0:ℤ) + 3*(x1:ℤ)) (1) 1 f +
      seq (67 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (40 + 6*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (98 + 15*(x0:ℤ) + 11*(x1:ℤ)) (1) 1 f +
      seq (58 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (60 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (99 + 15*(x0:ℤ) + 11*(x1:ℤ)) (1) 1 f +
      seq (39 + 6*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (73 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (34 + 5*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (72 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (38 + 6*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (63 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (25 + 3*(x0:ℤ) + 3*(x1:ℤ)) (1) 1 f +
      seq (61 + 9*(x0:ℤ) + 7*(x1:ℤ)) (1) 1 f +
      seq (62 + 9*(x0:ℤ) + 7*(x1:ℤ)) (1) 1 f +
      seq (36 + 6*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (26 + 3*(x0:ℤ) + 3*(x1:ℤ)) (1) 1 f +
      seq (85 + 12*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (59 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (97 + 15*(x0:ℤ) + 11*(x1:ℤ)) (1) 1 f +
      seq (56 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (41 + 6*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (69 + 9*(x0:ℤ) + 8*(x1:ℤ)) (1) 1 f +
      seq (28 + 3*(x0:ℤ) + 3*(x1:ℤ)) (1) 1 f +
      seq (83 + 12*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (88 + 13*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (55 + 9*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (33 + 4*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (81 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (48 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (91 + 14*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (92 + 14*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (43 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (94 + 14*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (49 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (77 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (45 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (32 + 4*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (76 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (44 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (74 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (80 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (30 + 4*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (50 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (79 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (75 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (29 + 4*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (46 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (93 + 14*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (78 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (47 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (82 + 11*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (31 + 4*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (86 + 12*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (51 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (87 + 12*(x0:ℤ) + 9*(x1:ℤ)) (1) 1 f +
      seq (35 + 5*(x0:ℤ) + 4*(x1:ℤ)) (1) 1 f +
      seq (89 + 13*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (52 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (90 + 13*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (37 + 6*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (95 + 14*(x0:ℤ) + 10*(x1:ℤ)) (1) 1 f +
      seq (53 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (96 + 14*(x0:ℤ) + 11*(x1:ℤ)) (1) 1 f +
      seq (42 + 7*(x0:ℤ) + 5*(x1:ℤ)) (1) 1 f +
      seq (54 + 7*(x0:ℤ) + 6*(x1:ℤ)) (1) 1 f +
      seq (53 + 9*(x0:ℤ) + 6*(x1:ℤ)) (x0) (-2) f +
      seq (82 + 12*(x0:ℤ) + 9*(x1:ℤ)) (x0) (-1) f +
      seq (29 + 3*(x0:ℤ) + 3*(x1:ℤ)) (x0) 1 f +
      seq (71 + 9*(x0:ℤ) + 8*(x1:ℤ)) (x0) 2 f +
      seq (42 + 6*(x0:ℤ) + 5*(x1:ℤ)) (x0) 1 f +
      seq (96 + 15*(x0:ℤ) + 11*(x1:ℤ)) (x0) (-1) f +
      seq (54 + 9*(x0:ℤ) + 6*(x1:ℤ)) (x0) (-2) f +
      seq (90 + 14*(x0:ℤ) + 10*(x1:ℤ)) (x0) (-1) f +
      seq (36 + 5*(x0:ℤ) + 4*(x1:ℤ)) (x0) 1 f +
      seq (70 + 9*(x0:ℤ) + 8*(x1:ℤ)) (x0) 2 f +
      seq (34 + 4*(x0:ℤ) + 4*(x1:ℤ)) (x0) 1 f +
      seq (87 + 13*(x0:ℤ) + 10*(x1:ℤ)) (x0) (-1) f +
      seq (23 + 3*(x0:ℤ) + 3*(x1:ℤ)) (x1) (-2) f +
      seq (95 + 14*(x0:ℤ) + 11*(x1:ℤ)) (x1) (-1) f +
      seq (72 + 11*(x0:ℤ) + 8*(x1:ℤ)) (x1) 1 f +
      seq (101 + 15*(x0:ℤ) + 11*(x1:ℤ)) (x1) 2 f +
      seq (29 + 4*(x0:ℤ) + 3*(x1:ℤ)) (x1) 1 f +
      seq (53 + 7*(x0:ℤ) + 6*(x1:ℤ)) (x1) (-1) f +
      seq (24 + 3*(x0:ℤ) + 3*(x1:ℤ)) (x1) (-2) f +
      seq (87 + 12*(x0:ℤ) + 10*(x1:ℤ)) (x1) (-1) f +
      seq (63 + 9*(x0:ℤ) + 7*(x1:ℤ)) (x1) 1 f +
      seq (100 + 15*(x0:ℤ) + 11*(x1:ℤ)) (x1) 2 f +
      seq (37 + 6*(x0:ℤ) + 4*(x1:ℤ)) (x1) 1 f +
      seq (60 + 9*(x0:ℤ) + 7*(x1:ℤ)) (x1) (-1) f =
    seq (25 + 3*(x0:ℤ) + (x1:ℤ)) (75 + 12*x0 + 12*x1) 1 f := by
  obtain ⟨g0,h0⟩ := onto 1 (by decide) f
  obtain ⟨g1,h1⟩ := onto 2 (by decide) g0
  rw [← h0, ← h1]
  simp only [backward,forward]
  have e1 : (delta 1 (delta 2 g1)) = (delta 2 (delta 1 g1)) := by
    rw [swap 1 2 g1]
  rw [e1]
  simp only [backward,forward]
  (try simp only [delta,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_zero,Nat.cast_one]) <;> ring_nf

end ProgressionExport
