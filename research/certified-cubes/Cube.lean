import Tiles
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Choose

/- Nonnegative line sums, with the lines indexed by the axis and the two fixed
coordinates in increasing coordinate order. The construction uses cyclic
coordinates, but no division in the cyclic group. -/
namespace NumberCube
open Finset

abbrev Box (n : ℕ) := Fin n → Fin n → Fin n → ℕ
abbrev Line (n : ℕ) := Fin 3 × Fin n × Fin n
variable {n : ℕ}

def line (C : Box n) (l : Line n) : ℕ :=
  if l.1 = 0 then ∑ x, C x l.2.1 l.2.2
  else if l.1 = 1 then ∑ y, C l.2.1 y l.2.2
  else ∑ z, C l.2.1 l.2.2 z

-- Each progression contributes one entire translated diagonal of unit entries.
def dot (p : Triple n) (x y z : Fin n) : ℕ :=
  if x-y = p.2.1 ∧ z = y+y+p.2.2 then 1 else 0

def marks : Rows n → Box n
  | [] => fun _ _ _ => 0
  | p :: ps => fun x y z => dot p x y z + marks ps x y z

def cube (L : Rows n) (w : Fin n → Fin n → ℕ) (x y z : Fin n) : ℕ :=
  (if z = x+y then w x y else 0) + marks L x y z

section Cyclic
variable [NeZero n]

lemma xdot (p : Triple n) (x y : Fin n) :
    (∑ u, dot p u y (x+y)) = if p.2.2 = x-y then 1 else 0 := by
  rw [sum_eq_single_of_mem (p.2.1+y) (mem_univ _)]
  · have h : x+y = y+y+p.2.2 ↔ p.2.2 = x-y := by
      rw [eq_sub_iff_add_eq]
      constructor
      · intro h
        apply add_right_cancel (b := y)
        rw [h]
        abel
      · intro h
        rw [← h]
        abel
    simp [dot,h]
  · intro u _ hu
    simp [dot, sub_eq_iff_eq_add, hu]

lemma ydot (p : Triple n) (hp : p.1 + p.2.2 = p.2.1 + p.2.1) (x y : Fin n) :
    (∑ v, dot p x v (x+y)) = if p.1 = x-y then 1 else 0 := by
  rw [sum_eq_single_of_mem (x-p.2.1) (mem_univ _)]
  · have ht : x-p.2.1+(x-p.2.1)+p.2.2 = x+x-p.1 := by
      rw [eq_sub_iff_add_eq]
      calc
        _ = x + x - (p.2.1 + p.2.1) + (p.1 + p.2.2) := by abel
        _ = _ := by rw [hp, sub_add_cancel]
    have h : x+y = x+x-p.1 ↔ p.1 = x-y := by
      rw [eq_sub_iff_add_eq, eq_sub_iff_add_eq]
      rw [add_assoc, add_right_inj, add_comm y]
    simp [dot, ht, h]
  · intro v _ hv
    have hh : x-v ≠ p.2.1 := by
      intro h
      apply hv
      rw [← h, sub_sub_cancel]
    simp [dot, hh]

omit [NeZero n] in
lemma zdot (p : Triple n) (x y : Fin n) :
    (∑ w, dot p x y w) = if p.2.1 = x-y then 1 else 0 := by
  rw [sum_eq_single_of_mem (y+y+p.2.2) (mem_univ _)]
  · simp [dot, eq_comm]
  · intro u _ hu
    simp [dot, hu]

lemma xmarks (L : Rows n) (x y : Fin n) :
    (∑ u, marks L u y (x+y)) = (L.map (fun p => p.2.2)).count (x-y) := by
  induction L with
  | nil => simp [marks]
  | cons p ps ih => simp only [marks, sum_add_distrib, xdot, ih, List.map_cons,
      List.count_cons, beq_iff_eq]; omega

lemma ymarks (L : Rows n) (ap : ∀ p ∈ L, p.1 + p.2.2 = p.2.1 + p.2.1) (x y : Fin n) :
    (∑ v, marks L x v (x+y)) = (L.map Prod.fst).count (x-y) := by
  induction L with
  | nil => simp [marks]
  | cons p ps ih =>
    simp only [List.forall_mem_cons] at ap
    simp only [marks, sum_add_distrib, ydot p ap.1, ih ap.2, List.map_cons,
      List.count_cons, beq_iff_eq]
    omega

omit [NeZero n] in
lemma zmarks (L : Rows n) (x y : Fin n) :
    (∑ w, marks L x y w) = (L.map (fun p => p.2.1)).count (x-y) := by
  induction L with
  | nil => simp [marks]
  | cons p ps ih => simp only [marks, sum_add_distrib, zdot, ih, List.map_cons,
      List.count_cons, beq_iff_eq]; omega

-- The same three offsets work even if the base weights are chosen afterwards.
theorem offsets (L : Rows n) (fit : Fits L)
    (ap : ∀ p ∈ L, p.1 + p.2.2 = p.2.1 + p.2.1)
    (w : Fin n → Fin n → ℕ) (x y : Fin n) (r : Fin 3) :
    line (cube L w) (0,y,x+y) = w x y + r.val ∨
    line (cube L w) (1,x,x+y) = w x y + r.val ∨
    line (cube L w) (2,x,y) = w x y + r.val := by
  rcases fit (x-y) r with h|h|h
  · right; left
    simp [line, cube, sum_add_distrib, ymarks L ap, h]
  · right; right
    simp [line, cube, sum_add_distrib, zmarks, h]
  · left
    simp [line, cube, sum_add_distrib, xmarks, h]

end Cyclic

/-- An explicit bijection indexes all the lines by their sums. -/
def Exact (C : Box n) : Prop :=
  ∃ e : Fin (3*n^2) ≃ Line n, ∀ k, line C (e k) = k.val

lemma of_cover (C : Box n) (h : ∀ k : Fin (3*n^2), ∃ l, line C l = k.val) :
    Exact C := by
  choose f hf using h
  have hi : Function.Injective f := by
    intro a b hab
    apply Fin.ext
    rw [← hf, ← hf, hab]
  have hb : Function.Bijective f := by
    rw [Fintype.bijective_iff_injective_and_card]
    exact ⟨hi, by simp [Line, pow_two]⟩
  exact ⟨Equiv.ofBijective f hb, hf⟩

-- Peter Dukes's example in the question, used only for order two.
def tiny (x y z : Fin 2) : ℕ :=
  if x = 0 then (if z = 0 then 0 else if y = 0 then 4 else 6)
  else (if z = 0 then 1+y.val else 4+y.val)

theorem tiny_exact : Exact tiny := by
  apply of_cover
  decide +kernel

theorem build (n : ℕ) [NeZero n] (h : Wheel n) :
    ∃ L : Rows n, Exact (cube L (fun x y => 3*(n*x.val+y.val))) := by
  obtain ⟨L,fit,ap⟩ := h
  let w := fun x y : Fin n => 3*(n*x.val+y.val)
  refine ⟨L, of_cover (cube L w) ?_⟩
  intro k
  have hq : k.val/3 < n*n := by
    rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 3)]
    simpa only [pow_two, Nat.mul_comm 3] using k.isLt
  have hn : 0 < n := Nat.pos_of_ne_zero (NeZero.ne n)
  let x : Fin n := ⟨k.val/3/n, (Nat.div_lt_iff_lt_mul hn).mpr hq⟩
  let y : Fin n := ⟨k.val/3%n, Nat.mod_lt _ hn⟩
  let r : Fin 3 := ⟨k.val%3, Nat.mod_lt _ (by decide)⟩
  have he : w x y + r.val = k.val := by
    simp only [w, x, y, r, Nat.div_add_mod]
  rcases offsets L fit ap w x y r with eq|eq|eq
  · exact ⟨(0,y,x+y), eq.trans he⟩
  · exact ⟨(1,x,x+y), eq.trans he⟩
  · exact ⟨(2,x,y), eq.trans he⟩

/-- Every order n ≥ 2 admits a nonnegative integer cube with all 3n² line sums
running once each through the interval from zero to 3n²−1. -/
theorem all_orders (n : ℕ) (hn : 2 ≤ n) :
    ∃ C : Fin n → Fin n → Fin n → ℕ,
    ∃ e : Fin (3*n^2) ≃ (Fin 3 × Fin n × Fin n), ∀ k, line C (e k) = k.val := by
  by_cases h : n = 2
  · subst n
    exact ⟨tiny, tiny_exact⟩
  have : NeZero n := ⟨by omega⟩
  obtain ⟨L,hl⟩ := build n (wheels n (by omega))
  exact ⟨_,hl⟩

end NumberCube
