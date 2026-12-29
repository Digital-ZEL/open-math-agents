import EvenTiers

namespace NumberCube.Half
open Finset

private lemma factor (m d : ℕ) : first m d = m * first 1 d := by
  induction d with
  | zero => simp [first]
  | succ d ih => rw [first,first,ih]; ring

private lemma positive (d : ℕ) : 0 < first 1 d := by
  cases d <;> rw [first] <;> omega

private lemma layer (q d : ℕ) (big : 6 * first 1 d ≤ q) (t : ℤ)
    (lo : 3*((q / first 1 d : ℕ):ℤ)-11 ≤ t) (hi : t ≤ 3*((q / first 1 d : ℕ):ℤ)) :
    Covers q t := by
  let r := q / first 1 d
  have hr : 6 ≤ r := (Nat.le_div_iff_mul_le (positive d)).mpr big
  let m := ((t+2)/3).toNat
  have hm : 3 ≤ m ∧ m ≤ r ∧ r ≤ m+3 := by unfold m r at *; omega
  have hq : r * first 1 d ≤ q := Nat.div_mul_le_self _ _
  have hu : q < (r+1) * first 1 d := (Nat.div_lt_iff_lt_mul (positive d)).mp (by unfold r; omega)
  apply tierLabels q m d t hm.1
  · rw [factor]
    exact le_trans (Nat.mul_le_mul_right _ hm.2.1) hq
  · rw [factor]
    have h := Nat.mul_le_mul_right (first 1 d) (show r+1 ≤ m+4 by omega)
    have better := lt_of_lt_of_le hu h
    rw [Nat.add_mul] at better
    have := firstEquation 1 d
    rw [Nat.mul_one] at this
    omega
  · unfold m; omega
  · unfold m; omega

private lemma outer (q d : ℕ) (hq : 9 ≤ q) (big : 6 * first 1 d ≤ q) :
    ∃ S : Finset ℤ, S.card = 15+12*d ∧
      ∀ t ∈ S, 6 < t ∧ 3*((q / first 1 d : ℕ):ℤ)-14 ≤ t ∧ Covers q t := by
  induction d with
  | zero =>
    simp only [first,Nat.div_one] at big ⊢
    refine ⟨Icc (3*(q:ℤ)-14) (3*q),by rw [Int.card_Icc]; omega,?_⟩
    intro t ht
    rw [mem_Icc] at ht
    exact ⟨by omega,ht.1,labelings15 _ _ (by omega) ht.1 ht.2⟩
  | succ d ih =>
    let r := q / first 1 (d+1)
    have hr : 6 ≤ r := (Nat.le_div_iff_mul_le (positive _)).mpr big
    have mul : r*first 1 (d+1) ≤ q := Nat.div_mul_le_self _ _
    rw [first,Nat.mul_add,Nat.mul_one,← Nat.mul_assoc,Nat.mul_comm r 5] at mul
    have prev : 5*r ≤ q / first 1 d :=
      (Nat.le_div_iff_mul_le (positive d)).mpr (by omega)
    obtain ⟨S,hS,hs⟩ := ih (by rw [first] at big; omega)
    let L := Icc (3*(r:ℤ)-11) (3*r)
    have dis : Disjoint S L := by
      rw [Finset.disjoint_left]
      intro t ht h
      have := (hs t ht).2.1
      rw [mem_Icc] at h
      omega
    refine ⟨S ∪ L,?_,?_⟩
    · rw [card_union_of_disjoint dis,hS,Int.card_Icc]; omega
    intro t ht
    change 6 < t ∧ 3*(r:ℤ)-14 ≤ t ∧ Covers q t
    rcases mem_union.mp ht with h|h
    · obtain ⟨ht1,ht2,ht3⟩ := hs t h
      exact ⟨ht1,by omega,ht3⟩
    · rw [mem_Icc] at h
      exact ⟨by omega,by omega,layer _ _ big t h.1 h.2⟩

/-- A finite set of optimal starts. The number in the conclusion is a lower bound
    on the total available, since other starts may attain the same minimum. -/
theorem manyStarts (k d : ℕ) (hk : 3 ≤ k) (big : 6 * first 1 d ≤ k*k) :
    ∃ S : Finset ℤ, S.card = 3*(k*2)^2+42+24*d ∧
      ∀ a ∈ S, IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  let N : ℤ := 3*((k*2:ℕ):ℤ)^2
  have hN : N = ((3*(k*2)^2:ℕ):ℤ) := by unfold N; push_cast; rfl
  let f := fun t : ℤ => 1-N-t
  let M := Icc (-N-5) 6
  obtain ⟨S,hS,hs⟩ := outer (k*k) d (Nat.mul_le_mul hk hk) big
  have inj : Function.Injective f := by intro t u e; unfold f at e; omega
  have sep : Disjoint M S := by
    rw [Finset.disjoint_left]
    intro t ht h
    have := (hs t h).1
    rw [mem_Icc] at ht
    omega
  have sep' : Disjoint (M ∪ S) (S.image f) := by
    rw [Finset.disjoint_left]
    intro t ht h
    obtain ⟨u,hu,rfl⟩ := mem_image.mp h
    have := (hs u hu).1
    rcases mem_union.mp ht with h|h
    · rw [mem_Icc] at h; unfold f at h; omega
    · have h' := (hs _ h).1; unfold f at h'; omega
  refine ⟨M ∪ S ∪ S.image f,?_,?_⟩
  · rw [card_union_of_disjoint sep',card_union_of_disjoint sep,
        card_image_of_injective _ inj,hS,Int.card_Icc]
    omega
  intro a ha
  rcases mem_union.mp ha with h|h
  · rcases mem_union.mp h with g|g
    · rw [mem_Icc] at g
      apply evenMiddle k a (by omega)
      unfold endStart
      change max a (1-N-a) ≤ 6
      omega
    · exact assemble k a (hs a g).2.2
  · obtain ⟨t,ht,rfl⟩ := mem_image.mp h
    rw [show fixedSupport (k*2) (f t) = fixedSupport (k*2) t from (fixed_reflect _ _).symm]
    exact assemble k t (hs t ht).2.2

end NumberCube.Half
