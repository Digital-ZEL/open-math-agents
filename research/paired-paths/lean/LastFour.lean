import Odd

namespace NumberCube.LastFour
open Finset OddEdge
set_option maxHeartbeats 3000000

variable {n : ℕ}

lemma interval (a k : ℤ) (hk : 0 ≤ k) :
    2 * (∑ x ∈ Icc a (a+k-1), x) = k*(2*a+k-1) := by
  let J := Icc a (a+k-1)
  have flip : (∑ x ∈ J, x) = ∑ x ∈ J, (2*a+k-1-x) := by
    refine sum_bij (fun x _ => 2*a+k-1-x) ?_ ?_ ?_ ?_
    · intro x hx
      simp only [J,mem_Icc] at hx ⊢
      omega
    · intro x _ y _ he
      omega
    · intro x hx
      simp only [J,mem_Icc] at hx
      exact ⟨2*a+k-1-x,mem_Icc.mpr (by omega),by omega⟩
    · intro x _
      omega
  have card : (J.card : ℤ) = k := by unfold J; rw [Int.card_Icc]; omega
  rw [sum_sub_distrib,sum_const,Int.nsmul_eq_mul,card] at flip
  change 2 * (∑ x ∈ J, x) = _
  omega

lemma smallest (A : Finset ℤ) (a k : ℤ) (hk : (A.card : ℤ) = k)
    (low : ∀ x ∈ A, a ≤ x) :
    k*(2*a+k-1) ≤ 2 * ∑ x ∈ A, x := by
  let J := Icc a (a+k-1)
  have hj : (J.card : ℤ) = k := by unfold J; rw [Int.card_Icc]; omega
  have eq : (J \ A).card = (A \ J).card := by
    have e := card_sdiff_add_card_inter J A
    have b := card_sdiff_add_card_inter A J
    rw [inter_comm] at b
    omega
  have e1 : (∑ x ∈ J \ A, x) ≤ ∑ _ ∈ J \ A, (a+k) :=
    sum_le_sum fun x hx => by have h := mem_Icc.mp (mem_sdiff.mp hx).1; omega
  have e2 : (∑ _ ∈ A \ J, (a+k)) ≤ ∑ x ∈ A \ J, x := by
    refine sum_le_sum fun x hx => ?_
    have h := low x (mem_sdiff.mp hx).1
    have b := (mem_sdiff.mp hx).2
    simp only [J,mem_Icc] at b
    omega
  rw [sum_const,eq] at e1
  rw [sum_const] at e2
  have split (B C : Finset ℤ) :
      (∑ x ∈ B \ C, x) + (∑ x ∈ B ∩ C, x) = ∑ x ∈ B, x := by
    rw [show B \ C = B \ (B ∩ C) by ext; simp]
    exact sum_sdiff inter_subset_left
  have p := split J A
  have r := split A J
  rw [inter_comm] at r
  rw [← interval a k (by omega)]
  change 2 * (∑ x ∈ J, x) ≤ _
  omega

lemma obstruction {C : Free.Array3 ℤ n} (q : ℕ) (a : ℤ)
    (hi : Free.Distinct C) (hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1))
    (hn : 3*n^2 = 2*q+9) (hq : 4 ≤ q) (ha : (q:ℤ)+11 ≤ 2*a)
    (hs : (supp C).card = q+5)
    (l : Line n) (hl : (onL (supp C) l).card = 2) :
    ¬ (supp C \ seen (supp C)) ⊆ onL (supp C) l := by
  intro sub
  let U := onL (supp C) l
  let D := supp C \ U
  have hu : U ⊆ supp C := filter_subset _ _
  have vd : D ⊆ seen (supp C) := by
    intro p hp
    obtain ⟨m,b⟩ := mem_sdiff.mp hp
    by_contra h
    exact b (sub (mem_sdiff.mpr ⟨m,h⟩))
  have fresh : Free.line C l ∉ D.image (w C) := by
    intro h
    obtain ⟨p,hp,e⟩ := mem_image.mp h
    obtain ⟨m,i,s,f⟩ := see.mp (vd hp)
    have z := hi ((lone m s f).1.trans e)
    subst i
    exact (mem_sdiff.mp hp).2 (mem_filter.mpr ⟨m,f⟩)
  let A := insert (Free.line C l) (D.image (w C))
  have inj := (vis hi).mono (show ↑D ⊆ (↑(seen (supp C)) : Set (Point n)) from vd)
  have ca : (A.card : ℤ) = (q:ℤ)+4 := by
    unfold A
    rw [card_insert_of_notMem fresh,card_image_of_injOn inj,show D.card = (supp C).card - U.card from card_sdiff_of_subset hu]
    change U.card = 2 at hl
    omega
  have low : ∀ x ∈ A, a ≤ x := by
    intro x hx
    apply (mem_Icc.mp (show x ∈ Icc a (a+3*(n:ℤ)^2-1) from ?_)).1
    rcases mem_insert.mp hx with rfl|h
    · rw [← hr]; exact mem_image_of_mem _ (mem_univ l)
    · exact visible_range hr (image_mono _ vd h)
  have mass : (∑ x ∈ A, x) = ∑ p ∈ supp C, w C p := by
    unfold A
    rw [sum_insert fresh,sum_image inj,line_eq,add_comm]
    exact sum_sdiff hu
  have total : (∑ x ∈ Icc a (a+3*(n:ℤ)^2-1), x) = 3*∑ p ∈ supp C, w C p := by
    rw [← hr,sum_image hi.injOn,balance, mul_sum]
    simp [deg,size]
  have ne : 3*(n:ℤ)^2 = 2*(q:ℤ)+9 := by exact_mod_cast hn
  have small := smallest A a _ ca low
  have large := interval a (3*(n:ℤ)^2) (by omega)
  rw [total,← mass,ne] at large
  have pos := mul_nonneg (show 0 ≤ 2*a-(q:ℤ)-11 by omega) (show 0 ≤ (q:ℤ)+3 by omega)
  have qp : (4:ℤ) ≤ q := by omega
  linarith only [large,small,pos,qp]

/-- On the four positive starts just before the odd-side obstruction, every
    half-rounded-up example has two hidden cells, on separate lines. -/
theorem rigidity (n q : ℕ) (a : ℤ) (C : Free.Array3 ℤ n)
    (hn : 3*n^2 = 2*q+9) (hq : 4 ≤ q)
    (ha : (q:ℤ)+11 ≤ 2*a) (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1))
    (hs : Free.support C = q+5) :
    (supp C \ seen (supp C)).card = 2 ∧
    (∀ l, (onL (supp C) l).card ≤ 2) ∧
    (∀ l, (onL (supp C \ seen (supp C)) l).card ≤ 1) := by
  let S := supp C
  let H := S \ seen S
  let T := singles S
  have ss : S.card = q+5 := (count C).trans hs
  have vt : (seen S).card = T.card := sizes hi
  have vs : seen S ⊆ S := filter_subset _ _
  have hc : H.card + T.card = S.card := by
    rw [← vt]; exact card_sdiff_add_card_eq_card vs
  have pos (l) : 1 ≤ (onL S l).card := by
    have e := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hr,mem_Icc,line_eq] at e
    by_contra! h
    have z : onL (supp C) l = ∅ := card_eq_zero.mp (by change (onL S l).card = 0; omega)
    rw [z,sum_empty] at e
    omega
  let b := fun l => if l ∈ T then 1 else 0
  let R := fun l => (onL S l).card + b l
  have lower (l) : 2 ≤ R l := by
    have := pos l
    simp only [R,b,T,singles,mem_filter,mem_univ,true_and]
    split <;> omega
  have all (U : Finset (Point n)) : (∑ l, (onL U l).card) = U.card * 3 := by
    rw [inc]; simp [deg,size]
  have nb : (∑ l, b l) = T.card := by
    simp [b]
  have tot : (∑ l, R l) = S.card * 3 + T.card := by
    unfold R; rw [sum_add_distrib,all,nb]
  have num : (univ : Finset (Line n)).card = 2*q+9 := by
    rw [← hn]; simp [Line,pow_two]
  have le : H.card ≤ 2 := by
    have e : 2 * (3*n^2) ≤ 3*S.card + T.card := basic pos
    omega
  have single (l) (h : (onL S l).card = 1) : (onL H l).card = 0 := by
    apply card_eq_zero.mpr
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨hx,f⟩ := mem_filter.mp hx
    obtain ⟨m,v⟩ := mem_sdiff.mp hx
    exact v (see.mpr ⟨m,l,mem_filter.mpr ⟨mem_univ _,h⟩,f⟩)
  have pair (l) (h : (onL S l).card = 2) : (onL H l).card < H.card := by
    apply card_lt_card
    refine ⟨filter_subset _ _, fun sub => ?_⟩
    apply obstruction q a hi hr hn hq ha ss l h
    intro p hp
    exact mem_filter.mpr ⟨(mem_sdiff.mp hp).1,(mem_filter.mp (sub hp)).2⟩
  have nz : H.card ≠ 0 := by
    intro z
    have e (l) (_ : l ∈ univ) : 3 ≤ R l + b l := by
      have hl := pos l
      have ne : (onL S l).card ≠ 2 := fun he => (Nat.not_lt_zero _ (z ▸ pair l he))
      simp only [R,b,T,singles,mem_filter,mem_univ,true_and]
      split <;> omega
    have g := sum_le_sum e
    rw [sum_const,smul_eq_mul,num,sum_add_distrib,tot,nb] at g
    omega
  have two : H.card = 2 := by
    by_contra ne
    have e (l) (_ : l ∈ univ) : 2 + (onL H l).card ≤ R l := by
      have sub : (onL H l).card ≤ H.card := card_le_card (filter_subset _ _)
      have h := lower l
      have p := pos l
      have r : (onL S l).card ≤ R l := Nat.le_add_right _ _
      by_cases h1 : (onL S l).card = 1
      · rw [single l h1]; omega
      by_cases h2 : (onL S l).card = 2
      · have := pair l h2; omega
      omega
    have g := sum_le_sum e
    rw [sum_add_distrib,sum_const,smul_eq_mul,num,all,tot] at g
    omega
  have eq : (∑ _ : Line n, 2) = ∑ l, R l := by
    rw [sum_const,smul_eq_mul,num,tot]; omega
  have maxTwo (l) : (onL S l).card ≤ 2 := by
    have e := (sum_eq_sum_iff_of_le (fun i _ => lower i)).mp eq l (mem_univ l)
    change 2 = (onL S l).card + b l at e
    omega
  refine ⟨two,maxTwo,fun l => ?_⟩
  change (onL H l).card ≤ 1
  rcases (show (onL S l).card = 1 ∨ (onL S l).card = 2 by
    have := pos l; have := maxTwo l; omega) with h|h
  · rw [single l h]; omega
  · have := pair l h; omega

end NumberCube.LastFour
