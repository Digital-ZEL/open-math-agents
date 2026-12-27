import Sparse
import Distinct

namespace NumberCube.Sparse
open Finset

/-- Check the first 2^d positions using logarithmic recursion depth. -/
def scan (f : ℕ → Bool) : ℕ → ℕ → Bool
  | 0, a => f a
  | d+1, a => scan f d a && scan f d (a+2^d)

lemma scanned (f : ℕ → Bool) (d a k : ℕ) (lo : a ≤ k) (hi : k < a+2^d)
    (h : scan f d a = true) : f k = true := by
  induction d generalizing a with
  | zero =>
    simp only [pow_zero] at hi
    have : k = a := by omega
    subst k
    exact h
  | succ d ih =>
    rw [scan,Bool.and_eq_true] at h
    rw [pow_succ] at hi
    by_cases hm : k < a+2^d
    · exact ih a lo hm h.1
    · exact ih (a+2^d) (by omega) (by omega) h.2

def allBelow (d m : ℕ) (f : ℕ → Bool) : Bool :=
  decide (m ≤ 2^d) && scan (fun i => if i < m then f i else true) d 0

lemma allBelow_ok {d m : ℕ} {f : ℕ → Bool} (h : allBelow d m f = true) (k : ℕ)
    (hk : k < m) : f k = true := by
  simp only [allBelow,Bool.and_eq_true,decide_eq_true_eq] at h
  simpa only [if_pos hk] using scanned _ _ _ k (Nat.zero_le _) (by omega) h.2

lemma twice_sum (N : ℕ) : 2*(∑ k : Fin N, k.val) + N = N^2 := by
  rw [Fin.sum_univ_eq_sum_range (fun i => i)]
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ]
    calc
      _ = 2*(∑ i ∈ range N, i) + N + 2*N + 1 := by ring
      _ = _ := by rw [ih]; ring

lemma prefix_sum (w t : ℕ → ℕ) (s : ℕ) (hz : t 0 = 0)
    (h : ∀ k < s, t (k+1) = t k + w k) : (∑ i : Fin s, w i.val) = t s := by
  rw [Fin.sum_univ_eq_sum_range]
  induction s with
  | zero => simp [hz]
  | succ s ih =>
    rw [sum_range_succ, h s (by omega), ih (fun k hk => h k (by omega))]

/- Tables can be arbitrary. We reduce indices modulo the corresponding
sizes and verify properties of the decoded marks, lines and pointers. -/
structure Data where
  x : ℕ → ℕ
  y : ℕ → ℕ
  z : ℕ → ℕ
  w : ℕ → ℕ
  partialSum : ℕ → ℕ
  axis : ℕ → ℕ
  u : ℕ → ℕ
  v : ℕ → ℕ
  left : ℕ → ℕ
  right : ℕ → ℕ
  index : ℕ → ℕ

def wrap (n : ℕ) [NeZero n] (v : ℕ) : Fin n := ⟨v%n, Nat.mod_lt _ (NeZero.pos n)⟩

variable (n s : ℕ) [NeZero n] [NeZero s] (D : Data)

def points (i : Fin s) : Mark n :=
  ⟨wrap n (D.x i), wrap n (D.y i), wrap n (D.z i), D.w i⟩

def lines (i : ℕ) : Line n := (wrap 3 (D.axis i), wrap n (D.u i), wrap n (D.v i))

def inverse (l : Line n) : ℕ := D.index ((l.1.val*n+l.2.1.val)*n+l.2.2.val)

def checkLine (k : ℕ) : Bool :=
  (inverse n D (lines n D k) == k) &&
    decide (k ≤ sample (points n s D) (lines n D k) (wrap s (D.left k)) (wrap s (D.right k)))

def check (d : ℕ) : Bool :=
  (D.partialSum 0 == 0) &&
  (6*D.partialSum s + 3*n^2 == (3*n^2)^2) &&
  allBelow d s (fun i => D.partialSum (i+1) == D.partialSum i + D.w i) &&
  allBelow d (3*n^2) (checkLine n s D)

theorem correct (d : ℕ) (h : check n s D d = true) :
    Exact (build (points n s D)) ∧ support (build (points n s D)) ≤ s := by
  simp only [check,Bool.and_eq_true,beq_iff_eq] at h
  refine exact_of_samples _ (lines n D) (inverse n D)
    (fun i => wrap s (D.left i)) (fun i => wrap s (D.right i)) ?_ ?_
  · intro k
    simpa only [checkLine,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] using
      allBelow_ok h.2 k.val k.isLt
  · have ht := prefix_sum D.w D.partialSum s h.1.1.1
      (fun k hk => beq_iff_eq.mp (allBelow_ok h.1.2 k hk))
    change 3*(∑ i : Fin s, D.w i.val) = _
    rw [ht]
    have hh := twice_sum (3*n^2)
    omega

theorem certified (d : ℕ) (h : check n s D d = true)
    (hs : s = (if n=3 then 14 else (6*n^2+1)/4)) :
    Exact (build (points n s D)) ∧ support (build (points n s D)) = s := by
  obtain ⟨he,hle⟩ := correct n s D d h
  refine ⟨he, le_antisymm hle ?_⟩
  apply le_trans (le_of_eq hs)
  exact Free.min_support n (build (points n s D)) (distinct he)

/-- Position i of a little-endian packed natural, with b bits per field. -/
def field (b T i : ℕ) : ℕ := Nat.land (Nat.shiftRight T (i*b)) (2^b-1)

end NumberCube.Sparse
