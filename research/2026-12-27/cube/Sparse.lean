import Packed

/- Sparsity bounds. The support is the number of nonzero entries.
The upper bound is a construction, with no global optimality claim. -/
namespace NumberCube
open Finset
variable {n : ℕ}

lemma live_le (v : ℕ) : live v ≤ 1 := by unfold live; split <;> decide

lemma mark_zero (L : Rows n) (x y z : Fin n) :
    marks L x y z = 0 ↔ ∀ p ∈ L, dot p x y z = 0 := by
  induction L with
  | nil => simp [marks]
  | cons p ps ih => simp [marks, ih]

lemma mark_budget (L K : Rows n) (hc : ∀ p ∈ L, p ∈ K)
    (w : Fin n → Fin n → ℕ) (x y z : Fin n) :
    live (cube L w x y z) ≤ (if z = x+y then live (w x y) else 0) + marks K x y z := by
  by_cases h : marks K x y z = 0
  · have hh := (mark_zero L x y z).mpr fun p hp => (mark_zero K x y z).mp h p (hc p hp)
    simp only [cube,hh,h,Nat.add_zero]
    split
    · exact le_rfl
    · decide
  · have := live_le (cube L w x y z)
    omega

lemma mark_total [NeZero n] (K : Rows n) :
    (∑ x, ∑ y, ∑ z, marks K x y z) = n*K.length := by
  induction K with
  | nil => simp [marks]
  | cons p ps ih =>
    have hd (y : Fin n) : (∑ x, ∑ z, dot p x y z) = 1 := by
      simp [zdot, eq_sub_iff_add_eq]
    simp only [marks, sum_add_distrib, ih, List.length_cons, Nat.mul_succ]
    rw [sum_comm (f := fun x y => ∑ z, dot p x y z), add_comm]
    simp [hd]

lemma sheet [NeZero n] :
    (∑ x : Fin n, ∑ y : Fin n, live (3*(n*x.val+y.val))) < n^2 := by
  suffices hh : (∑ x : Fin n, ∑ y : Fin n, live (3*(n*x.val+y.val))) <
      ∑ _x : Fin n, ∑ _y : Fin n, (1 : ℕ) by simpa [pow_two] using hh
  refine sum_lt_sum (fun x _ => sum_le_sum fun y _ => live_le _) ⟨0, mem_univ _, ?_⟩
  refine sum_lt_sum (fun y _ => live_le _) ⟨0, mem_univ _, ?_⟩
  simp [live]

lemma small_support [NeZero n] (L K : Rows n) (hc : ∀ p ∈ L, p ∈ K)
    (hk : K.length + n/3 ≤ n) :
    support (cube L (fun x y => 3*(n*x.val+y.val))) + n*(n/3) < 2*n^2 := by
  let w := fun x y : Fin n => 3*(n*x.val+y.val)
  have h : support (cube L w) ≤ ∑ x, ∑ y, ∑ z,
      ((if z = x+y then live (w x y) else 0) + marks K x y z) :=
    sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ =>
      mark_budget L K hc w x y z
  simp only [sum_add_distrib, sum_ite_eq', mem_univ, if_true, mark_total] at h
  have hl := Nat.mul_le_mul_left n hk
  rw [Nat.mul_add, ← pow_two] at hl
  have hh : (∑ x, ∑ y, live (w x y)) < n^2 := sheet
  change support (cube L w) + _ < _
  omega

theorem upper (n : ℕ) (hn : 6 ≤ n) :
    ∃ C : Box n, Exact C ∧ support C + n*(n/3) < 2*n^2 := by
  have : NeZero n := ⟨by omega⟩
  obtain ⟨L,K,fit,flat,hc,hk⟩ := packed n hn
  have ap : ∀ p ∈ L, p.1 + p.2.2 = p.2.1 + p.2.1 := by
    intro p hp
    apply Fin.ext
    simp only [Fin.val_add,flat p hp]
  let w := fun x y : Fin n => 3*(n*x.val+y.val)
  refine ⟨cube L w, of_cover (cube L w) ?_, small_support L K hc hk⟩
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

/-- Lower bound for all cubes, and constructive upper bound for n ≥ 6. -/
theorem bounds :
    (∀ n : ℕ, ∀ C : Box n, Exact C → 6*n^2 ≤ 4*support C + 2) ∧
    (∀ n : ℕ, 6 ≤ n → ∃ C : Box n, Exact C ∧ support C + n*(n/3) < 2*n^2) :=
  ⟨lower,upper⟩

end NumberCube
