import UniformStarts

namespace NumberCube.SignedCore
open Geometry Finset

/-- Each entry is the sum of the weights placed at that point. -/
private def dot {n : ℕ} (p : Pt (Fin n)) (x y z : Fin n) (v : ℤ) :=
  if x = p.1 then (if y = p.2.1 then (if z = p.2.2 then v else 0) else 0) else 0

private lemma readLine {n : ℕ} {A I : Type} [Fintype I] [DecidableEq A]
    (e : A ≃ Fin n) (v : I → Pt A) (w : I → ℤ) (d : Fin 3) (p : A × A) :
    Free.line (fun x y z => ∑ i, dot (act e e e (v i)) x y z (w i)) (d,e p.1,e p.2) =
      ∑ i : I with p = pr d (v i), w i := by
  rw [sum_filter]
  fin_cases d <;> simp only [Free.line, pr, act] <;> norm_num <;>
    rw [sum_comm] <;> apply sum_congr rfl <;> intro i _ <;>
    simp [dot, Prod.ext_iff, ite_and]

private lemma size {n : ℕ} {I : Type} [Fintype I] (v : I → Pt (Fin n)) (w : I → ℤ) :
    Free.support (fun x y z => ∑ i, dot (v i) x y z (w i)) ≤ Fintype.card I := by
  let b := fun (i : I) x y z => Free.live (dot (v i) x y z (w i))
  have bound (x y z : Fin n) : Free.live (∑ i, dot (v i) x y z (w i)) ≤ ∑ i, b i x y z := by
    by_cases h : ∀ i, dot (v i) x y z (w i) = 0
    · simp [h, Free.live]
    push Not at h
    obtain ⟨i,hi⟩ := h
    have hc : b i x y z = 1 := by simp [b,Free.live,hi]
    apply le_trans _ (single_le_sum (f := fun j => b j x y z) (fun _ _ => Nat.zero_le _) (mem_univ i))
    rw [hc]
    unfold Free.live
    split <;> omega
  have mass (i : I) : (∑ x, ∑ y, ∑ z, b i x y z) ≤ 1 := by
    have mv (x y z : Fin n) : b i x y z ≤
        if x = (v i).1 then (if y = (v i).2.1 then (if z = (v i).2.2 then 1 else 0) else 0) else 0 := by
      unfold b Free.live dot
      split_ifs <;> simp_all
    simpa using (sum_le_sum (s:=univ) fun x _ =>
      sum_le_sum (s:=univ) fun y _ => sum_le_sum (s:=univ) fun z _ => mv x y z)
  unfold Free.support
  apply le_trans (sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => bound x y z)
  have hz (x y : Fin n) : (∑ z, ∑ i, b i x y z) = ∑ i, ∑ z, b i x y z := sum_comm
  have hy (x : Fin n) : (∑ y, ∑ i, ∑ z, b i x y z) = ∑ i, ∑ y, ∑ z, b i x y z := sum_comm
  simp_rw [hz,hy]
  rw [sum_comm]
  simpa using (sum_le_sum (s:=univ) fun i _ => mass i)

/-- Signed labels on a layout with one vacant line. -/
theorem signedRing {n : ℕ} {I A : Type} [Fintype I] [Fintype A]
    (ha : Fintype.card A = n) (hi : Fintype.card I = 3*n^2/2)
    (v : I → Pt A) (next : I → I) (hn : ∀ i, next i ≠ i) (hg : IsRing v next)
    (hz : ∃ d : Fin 3, ∃ a c : A, ∀ i, pr d (v i) ≠ (a,c))
    (w : I → ℤ) (a : ℤ)
    (hw : ∀ k : ℤ, a ≤ k → k < a+3*(n:ℤ)^2 → k ≠ 0 → ∃ i, w i = k ∨ w i + w (next i) = k) :
    IsLeast (fixedSupport n a) (3*n^2/2) := by
  classical
  let e : A ≃ Fin n := Fintype.equivFinOfCardEq ha
  let C : Free.Array3 ℤ n := fun x y z => ∑ i, dot (act e e e (v i)) x y z (w i)
  let L : Fin 3 → A × A → Line n := fun d p => (d, e p.1, e p.2)
  have read (d : Fin 3) (p : A × A) :
      Free.line C (L d p) = ∑ i : I with p = pr d (v i), w i := readLine e v w d p
  have two (d : Fin 3) (i j : I) (h : onLine v d i j) :
      Free.line C (L d (pr d (v i))) = ∑ t ∈ ({i,j} : Finset I), w t := by
    rw [read]
    apply sum_congr _ (fun _ _ => rfl)
    ext t
    simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
    exact eq_comm.trans (h t)
  have cover (k : ℤ) (lo : a ≤ k) (hu : k < a+3*(n:ℤ)^2) : ∃ l, Free.line C l = k := by
    by_cases hk : k = 0
    · obtain ⟨d,u,c,h⟩ := hz
      refine ⟨L d (u,c), ?_⟩
      rw [read, hk, sum_filter]
      exact sum_eq_zero fun i _ => if_neg (h i).symm
    obtain ⟨i, h | h⟩ := hw k lo hu hk
    · obtain ⟨d, hd⟩ := (hg i).1
      refine ⟨L d (pr d (v i)), ?_⟩
      rw [two d i i hd]
      simpa using h
    · obtain ⟨d, hd⟩ := (hg i).2
      refine ⟨L d (pr d (v i)), ?_⟩
      rw [two d i (next i) hd, sum_pair (hn i).symm, h]
  have card : (Icc a (a+3*(n:ℤ)^2-1)).card = (univ : Finset (Line n)).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line, Fintype.card_prod, Fintype.card_fin]
    rw [show a + 3*(n:ℤ)^2 - 1 + 1 - a = ((3*n*n:ℕ):ℤ) by push_cast; ring]
    rw [Int.toNat_natCast]
    ring
  have eq : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq card.symm)
    intro x hx
    rw [mem_Icc] at hx
    obtain ⟨l,hl⟩ := cover x hx.1 (by omega)
    exact mem_image.mpr ⟨l, mem_univ _, hl⟩
  have distinct : Free.Distinct C := by
    apply Set.injOn_univ.mp
    rw [← coe_univ, ← card_image_iff, eq]
    exact card
  have lower (X : Free.Array3 ℤ n) (h : Free.Distinct X) : 3*n^2/2 ≤ Free.support X := by
    have := Free.lower _ X h
    omega
  refine ⟨⟨C,distinct,eq,le_antisymm ((size (fun i => act e e e (v i)) w).trans_eq hi) (lower C distinct)⟩,?_⟩
  rintro s ⟨X,h,_,rfl⟩
  exact lower X h

end NumberCube.SignedCore
