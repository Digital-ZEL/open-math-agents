import FrameMap

namespace NumberCube.Frame
open Finset

/-- An injection which maps the first two symbols into themselves must
send every other symbol outside this pair. -/
private lemma avoid_pair {m : ℕ} (hm : 4 ≤ m) (f : Fin m → Fin m)
    (hf : Function.Injective f) (low : ∀ i, i.val < 2 → (f i).val < 2)
    (j : Fin m) (hj : 2 ≤ j.val) : 2 ≤ (f j).val := by
  let x : Fin m := ⟨0,by omega⟩
  let y : Fin m := ⟨1,by omega⟩
  have hx : x.val = 0 := rfl
  have hy : y.val = 1 := rfl
  have hxy : (f x).val ≠ (f y).val := fun h => (show x ≠ y by omega) (hf (Fin.ext h))
  have hxj : (f x).val ≠ (f j).val := fun h => (show x ≠ j by omega) (hf (Fin.ext h))
  have hyj : (f y).val ≠ (f j).val := fun h => (show y ≠ j by omega) (hf (Fin.ext h))
  have := low x (by omega)
  have := low y (by omega)
  omega

private lemma extend_region {n w s : ℕ} {P Q : Line n → Prop}
    (h : Piece P w s) (inc : ∀ l, P l → Q l) : Piece Q w s := by
  intro a
  obtain ⟨C,hc,ht,hs,hp⟩ := h a
  refine ⟨C,?_,?_,hs,hp⟩
  · intro x y z hn
    obtain ⟨h₀,h₁,h₂⟩ := hc x y z hn
    exact ⟨inc _ h₀,inc _ h₁,inc _ h₂⟩
  · intro t hl hu
    obtain ⟨l,hl',he⟩ := ht t hl hu
    exact ⟨l,inc l hl',he⟩

/-- Put ordinary order-three pieces in all blocks except the designated
two-by-two Latin subsquare. No line with both coordinates below six is used. -/
theorem outside (m : ℕ) (hm : 4 ≤ m) (L : Fin m → Fin m → Fin m)
    (hs : ∀ i j, i.val < 2 → j.val < 2 → (L i j).val < 2)
    (hr : ∀ i, Function.Bijective (L i))
    (hc : ∀ j, Function.Bijective (fun i => L i j)) :
    Piece (fun l : Line (3*m) => 6 ≤ l.2.1.val ∨ 6 ≤ l.2.2.val)
      (9*(m*m-4)) (15*(m*m-4)) := by
  let D := univ.filter (fun p : Fin m × Fin m => 2 ≤ p.1.val ∨ 2 ≤ p.2.val)
  have count : #D = m*m-4 := by
    let b : Fin m := ⟨2,by omega⟩
    have he : D = univ \ (Iio b ×ˢ Iio b) := by
      ext p
      simp only [D,mem_filter,mem_univ,true_and,mem_sdiff,mem_product,mem_Iio]
      change (2 ≤ p.1.val ∨ 2 ≤ p.2.val) ↔ ¬(p.1.val < 2 ∧ p.2.val < 2)
      omega
    rw [he,card_sdiff_of_subset (subset_univ _),card_univ,Fintype.card_prod,
      Fintype.card_fin,card_product,Fin.card_Iio]
    rfl
  have H := family D (region 0 L) (fun _ => 9) (fun _ => 15)
    (fun p => ordinary L p.1 p.2) (disjoint_regions L hr hc)
  rw [sum_const,sum_const,count,smul_eq_mul,smul_eq_mul,Nat.mul_comm _ 9,Nat.mul_comm _ 15] at H
  apply extend_region H
  rintro l ⟨⟨i,j⟩,hij,hle⟩
  have h : 2 ≤ i.val ∨ 2 ≤ j.val := (mem_filter.mp hij).2
  have row : 2 ≤ i.val ∨ 2 ≤ (L i j).val := by
    by_cases hi : i.val < 2
    · exact .inr (avoid_pair hm (L i) (hr i).1 (fun k => hs i k hi) j (by omega))
    exact .inl (by omega)
  have col : 2 ≤ j.val ∨ 2 ≤ (L i j).val := by
    by_cases hj : j.val < 2
    · exact .inr (avoid_pair hm (fun k => L k j) (hc j).1
        (fun k hk => hs k j hk hj) i (by omega))
    exact .inl (by omega)
  have key_high : 2 ≤ (key L i j l.1).1 ∨ 2 ≤ (key L i j l.1).2 := by
    unfold key
    split_ifs
    · exact col
    · exact row
    · exact h
  change groupPair m 0 l = key L i j l.1 at hle
  rw [← hle] at key_high
  have value (x y : Fin (3*m)) : owner (m:=m) (r:=0) x y = x.val/3 :=
    if_pos x.isLt
  simp only [groupPair,value] at key_high
  omega

end NumberCube.Frame
