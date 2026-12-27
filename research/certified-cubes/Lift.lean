import TileDefs
import Sparse
import Distinct

namespace NumberCube.Geometry
open Finset

private lemma lift_hit {n : ℕ} {A : Type} [DecidableEq A]
    (e : A ≃ Fin n) (x : Pt A) (u : ℕ) (d : Fin 3) (p : A × A) :
    Sparse.hit ⟨e x.1, e x.2.1, e x.2.2, u⟩ (d, e p.1, e p.2) =
    if p = pr d x then u else 0 := by
  unfold Sparse.hit pr
  dsimp only
  split_ifs <;> simp_all [Sparse.pair, ← Fin.ext_iff, Prod.ext_iff]

/-- A ring with the indicated cardinality, a vacant line and a covering
weight assignment realizes the lower bound on the support of an exact cube. -/
theorem lift_ring {n : ℕ} {I A : Type} [Fintype I] [Fintype A]
    (ha : Fintype.card A = n)
    (hi : Fintype.card I = (if n=3 then 14 else (6*n^2+1)/4))
    (v : I → Pt A) (next : I → I) (hn : ∀ i, next i ≠ i)
    (hg : IsRing v next)
    (hz : ∃ d : Fin 3, ∃ a c : A, ∀ i, pr d (v i) ≠ (a,c))
    (w : I → ℕ)
    (hw : ∀ k, 1 ≤ k → k < 3*n^2 → ∃ i, w i = k ∨ w i + w (next i) = k) :
    ∃ C : Box n, Exact C ∧ support C = (if n=3 then 14 else (6*n^2+1)/4) := by
  classical
  let e : A ≃ Fin n := Fintype.equivFinOfCardEq ha
  let f := (Fintype.equivFin I).symm
  let m : Fin (Fintype.card I) → Sparse.Mark n := fun r =>
    ⟨e (v (f r)).1, e (v (f r)).2.1, e (v (f r)).2.2, w (f r)⟩
  let C := Sparse.build m
  let L : Fin 3 → A × A → Line n := fun d p => (d, e p.1, e p.2)
  have read (d : Fin 3) (p : A × A) :
      line C (L d p) = ∑ i : I with p = pr d (v i), w i := by
    rw [Sparse.read, sum_filter, ← Equiv.sum_comp f]
    exact sum_congr rfl fun r _ => lift_hit e (v (f r)) (w (f r)) d p
  have two (d : Fin 3) (i j : I) (h : onLine v d i j) :
      line C (L d (pr d (v i))) = ∑ t ∈ ({i,j} : Finset I), w t := by
    rw [read]
    apply sum_congr _ (fun _ _ => rfl)
    ext t
    simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
    exact eq_comm.trans (h t)
  have he : Exact C := by
    apply of_cover
    intro k
    by_cases hk : k.val = 0
    · obtain ⟨d,a,c,h⟩ := hz
      refine ⟨L d (a,c), ?_⟩
      rw [read, hk, sum_filter]
      exact sum_eq_zero fun i _ => if_neg (h i).symm
    obtain ⟨i, h | h⟩ := hw k.val (by omega) k.isLt
    · obtain ⟨d, hd⟩ := (hg i).1
      refine ⟨L d (pr d (v i)), ?_⟩
      rw [two d i i hd]
      simpa using h
    · obtain ⟨d, hd⟩ := (hg i).2
      refine ⟨L d (pr d (v i)), ?_⟩
      rw [two d i (next i) hd, sum_pair (hn i).symm, h]
  exact ⟨C, he, le_antisymm ((Sparse.size m).trans_eq hi) (Free.min_support n C (distinct he))⟩

end NumberCube.Geometry
