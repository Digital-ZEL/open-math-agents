import SharpFloor

/- Two sampled marks per line suffice when their total is known.
   This extends NumberCube.Sparse to nonzero prescribed starts. -/
namespace NumberCube.IntervalSamples
open Finset Sparse

variable {n s : ℕ}

theorem of_samples (p : Fin s → Mark n) (L : ℕ → Line n) (rank : Line n → ℕ)
    (i j : ℕ → Fin s) (a : ℕ)
    (hs : ∀ k : Fin (3*n^2), rank (L k) = k.val ∧ a + k.val ≤ sample p (L k) (i k) (j k))
    (ht : 3*(∑ u, (p u).w) = ∑ k : Fin (3*n^2), (a + k.val))
    (hl : ∀ u ∈ fixedSupport n a, s ≤ u) : IsLeast (fixedSupport n a) s := by
  have hi : Function.Injective (fun k : Fin (3*n^2) => L k.val) := by
    intro x y h
    exact Fin.ext (((hs x).1.symm.trans (congrArg rank h)).trans (hs y).1)
  have hb : Function.Bijective (fun k : Fin (3*n^2) => L k.val) := by
    rw [Fintype.bijective_iff_injective_and_card]
    exact ⟨hi, by simp [Line,pow_two]⟩
  let e := Equiv.ofBijective _ hb
  have hle (k : Fin (3*n^2)) (_ : k ∈ univ) : a + k.val ≤ line (Sparse.build p) (e k) :=
    (hs k).2.trans (sample_le p _ _ _)
  have he : (∑ k : Fin (3*n^2), (a + k.val)) = ∑ k, line (Sparse.build p) (e k) := by
    rw [Equiv.sum_comp e (line (Sparse.build p)),Sparse.total,ht]
  have line_eq (k : Fin (3*n^2)) : Free.line (asInt (Sparse.build p)) (e k) = (a : ℤ) + k.val := by
    rw [asInt_line, ← (sum_eq_sum_iff_of_le hle).mp he k (mem_univ _), Nat.cast_add]
  refine close_gap ⟨asInt (Sparse.build p), ?_, ?_, ?_, ?_⟩ hl
  · intro u v huv
    obtain ⟨b,rfl⟩ := e.surjective u
    obtain ⟨c,rfl⟩ := e.surjective v
    rw [line_eq,line_eq] at huv
    exact congrArg e (Fin.ext (Int.natCast_inj.mp (add_left_cancel huv)))
  · have hint : (↑(3*n^2 : ℕ) : ℤ) = 3*(n : ℤ)^2 := by simp
    ext z
    rw [mem_image,mem_Icc]
    constructor
    · rintro ⟨l,_,rfl⟩
      obtain ⟨k,rfl⟩ := e.surjective l
      rw [line_eq]
      have hk := k.isLt
      omega
    · rintro ⟨hz,hz'⟩
      let k : Fin (3*n^2) := ⟨(z-a).toNat,by omega⟩
      refine ⟨e k,mem_univ _,?_⟩
      rw [line_eq]
      dsimp [k]
      omega
  · rw [asInt_support]
    exact Sparse.size p
  · exact fun _ _ _ _ => Int.natCast_nonneg _

variable (n s a : ℕ) [NeZero n] [NeZero s] (D : Data)

def atLine (k : ℕ) : Bool :=
  (inverse n D (lines n D k) == k) &&
    decide (a + k ≤ sample (points n s D) (lines n D k) (Sparse.wrap s (D.left k)) (Sparse.wrap s (D.right k)))

def check (d : ℕ) : Bool :=
  (D.partialSum 0 == 0) &&
  (6*D.partialSum s + 3*n^2 == (3*n^2)^2 + 2*(3*n^2*a)) &&
  allBelow d s (fun i => D.partialSum (i+1) == D.partialSum i + D.w i) &&
  allBelow d (3*n^2) (atLine n s a D)

theorem sharp (d : ℕ) (hn : 3 ≤ n) (bound : s = correctedFloor n a)
    (h : check n s a D d = true) : IsLeast (fixedSupport n a) (correctedFloor n a) := by
  rw [← bound]
  simp only [check,Bool.and_eq_true,beq_iff_eq] at h
  refine of_samples (points n s D) (lines n D) (inverse n D)
    (fun i => Sparse.wrap s (D.left i)) (fun i => Sparse.wrap s (D.right i)) a ?_ ?_ ?_
  · intro k
    simpa only [atLine,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] using
      allBelow_ok h.2 k.val k.isLt
  · have ht := prefix_sum D.w D.partialSum s h.1.1.1
      (fun k hk => beq_iff_eq.mp (allBelow_ok h.1.2 k hk))
    change 3*(∑ i : Fin s, D.w i.val) = _
    rw [ht, sum_add_distrib, sum_const, card_univ, Fintype.card_fin, smul_eq_mul]
    have hh := twice_sum (3*n^2)
    omega
  · rw [bound]
    exact fun _ hu => corrected_floor_lower hn hu

end NumberCube.IntervalSamples
