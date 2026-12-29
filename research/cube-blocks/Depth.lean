import FlatCovers
import Growth65

namespace NumberCube.FlatCovers

variable (S : ℕ → ℤ → Prop)

/-- Count independently dilated pieces after normalizing a tree. -/
inductive Depth : ℕ → ℕ → ℤ → Prop where
  | one {q t} : Piece S q t → Depth 1 q t
  | more {d u v t} : Depth d u t → Piece S v (t+12*(u:ℤ)) → Depth (d+1) (u+v) t

variable {S} {d u v q : ℕ} {t : ℤ}

theorem counts : Tree S q t ↔ ∃ d, Depth S d q t := by
  rw [normalization]
  constructor
  · intro h
    induction h with
    | one p => exact ⟨1,.one p⟩
    | more _ p ih =>
      obtain ⟨k,h⟩ := ih
      exact ⟨k+1,.more h p⟩
  · rintro ⟨k,h⟩
    induction h with
    | one p => exact .one p
    | more _ p ih => exact .more ih p

theorem pieceCap (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ)) (p : Piece S q t) :
    t ≤ 3*(q:ℤ) := by
  cases p with
  | @mk r a h hs =>
    have b := mul_le_mul_of_nonneg_left (cap r a hs) (by omega : 0 ≤ 2*(h:ℤ)+1)
    push_cast
    linarith

/-- A new piece multiplies the exclusive upper endpoint by at least five. -/
theorem depthBound (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ)) (h : Depth S d q t) :
    1 ≤ d ∧ (5:ℤ)^d*t ≤ 12*(q:ℤ)+t := by
  induction h with
  | one p =>
    have b := pieceCap cap p
    rw [pow_one]
    exact ⟨by decide, by omega⟩
  | more _ p ih =>
    have b := pieceCap cap p
    rw [pow_succ,mul_right_comm]
    exact ⟨by omega,by omega⟩

/-- Beyond the two-piece threshold, only one dilated seed is possible. -/
theorem single (cap : ∀ r a, S r a → a ≤ 3*(r:ℤ)) (high : (q:ℤ) < 2*t) :
    Tree S q t ↔ Piece S q t := by
  constructor
  · intro h
    obtain ⟨n,dn⟩ := counts.mp h
    cases dn with
    | one p => exact p
    | @more d u v s pre last =>
      obtain ⟨pos,lower⟩ := depthBound cap pre
      have b := pieceCap cap last
      have c : (5:ℤ)^1 ≤ 5^d := pow_le_pow_right₀ (by decide) pos
      rw [pow_one] at c
      have e := mul_le_mul_of_nonneg_right c (by omega : 0 ≤ t)
      omega
  · exact pieceTree

open NumberCube.Half

/-- The bound is attained for every positive depth, using only high seeds. -/
theorem sharp (p : ℕ) (hp : 6 ≤ p) (d : ℕ) (hd : 1 ≤ d) :
    ∃ q, Depth (fun r a => a = 3*(r:ℤ) ∧ Covers r a) d q (3*(p:ℤ)) ∧
      (5:ℤ)^d*(3*(p:ℤ)) = 12*(q:ℤ)+3*(p:ℤ) := by
  let S := fun (r : ℕ) (a : ℤ) => a = 3*(r:ℤ) ∧ Covers r a
  have seed (r : ℕ) (hr : 6 ≤ r) : Piece S r (3*(r:ℤ)) := by
    have a : S r (3*(r:ℤ)) := ⟨rfl,labelings15 r _ hr (by omega) (by omega)⟩
    simpa using Piece.mk (S := S) 0 a
  induction d with
  | zero => omega
  | succ k ih =>
    by_cases h : k = 0
    · subst k
      exact ⟨p,.one (seed p hp),by ring⟩
    obtain ⟨q,prev,e⟩ := ih (by omega)
    have last : Piece S (p+4*q) (3*(p:ℤ)+12*q) := by
      rw [show 3*(p:ℤ)+12*q = 3*((p+4*q:ℕ):ℤ) by omega]
      exact seed _ (by omega)
    refine ⟨q+(p+4*q),.more prev last,?_⟩
    rw [pow_succ,mul_right_comm,e]
    omega

end NumberCube.FlatCovers
