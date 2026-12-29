import LastFour

namespace NumberCube.SingleWeight
open Finset OddEdge LastFour
set_option maxHeartbeats 4000000
variable {n : ℕ}

/-- A ray out of a hidden point reaches one visible point. -/
lemma ray {C : Free.Array3 ℤ n} {p : Point n}
    (hp : p ∈ supp C \ seen (supp C))
    (mx : ∀ l, (onL (supp C) l).card ≤ 2)
    (sep : ∀ l, (onL (supp C \ seen (supp C)) l).card ≤ 1)
    (l : Line n) (hl : l ∈ F p) :
    ∃ v ∈ seen (supp C), l ∈ F v ∧ Free.line C l = w C v + w C p := by
  have pm : p ∈ onL (supp C) l := mem_filter.mpr ⟨(mem_sdiff.mp hp).1,hl⟩
  have ne : (onL (supp C) l).card ≠ 1 := fun h => (mem_sdiff.mp hp).2
    (see.mpr ⟨(mem_sdiff.mp hp).1,l,mem_filter.mpr ⟨mem_univ _,h⟩,hl⟩)
  have pos := card_pos.mpr ⟨p,pm⟩
  have two := mx l
  obtain ⟨v,hv⟩ := card_eq_one.mp (show ((onL (supp C) l).erase p).card = 1 by
    rw [card_erase_of_mem pm]; omega)
  have h := mem_erase.mp (show v ∈ (onL (supp C) l).erase p by rw [hv]; simp)
  obtain ⟨vs,vl⟩ := mem_filter.mp h.2
  refine ⟨v,?_,vl,?_⟩
  · by_contra bad
    exact h.1 (card_le_one.mp (sep l) v (mem_filter.mpr ⟨mem_sdiff.mpr ⟨vs,bad⟩,vl⟩)
      p (mem_filter.mpr ⟨hp,hl⟩))
  · rw [line_eq, ← sum_erase_add _ _ pm,hv,sum_singleton]

/-- The other hidden point has a ray missing all three of the first neighbors. -/
lemma away {x y : Point n} (dis : ∀ l ∈ F x, l ∉ F y) :
    ∃ j ∈ F y, ∀ v : Point n, j ∈ F v → ∀ l ∈ F x, l ∉ F v := by
  by_cases h : x.2.1 ≠ y.2.1 ∧ x.2.2 ≠ y.2.2
  · refine ⟨(0,y.2.1,y.2.2),by simp [F],?_⟩
    simp [F] at *
    grind
  by_cases b : x.1 ≠ y.1 ∧ x.2.2 ≠ y.2.2
  · refine ⟨(1,y.1,y.2.2),by simp [F],?_⟩
    simp [F] at *
    grind
  have c : x.1 ≠ y.1 ∧ x.2.1 ≠ y.2.1 := by
    have h1 := dis (1,x.1,x.2.2) (by simp [F])
    have h2 := dis (2,x.1,x.2.1) (by simp [F])
    have h0 := dis (0,x.2.1,x.2.2) (by simp [F])
    simp [F] at h1 h2 h0
    grind
  refine ⟨(2,y.1,y.2.1),by simp [F],?_⟩
  simp [F] at *
  grind

/-- The two sizes k+3 and k-3 give a second difference of nine.
    Replacing three neighbors and one further neighbor preserves size k. -/
lemma exchange (A B : Finset ℤ) (a k x y c : ℤ)
    (ka : (A.card : ℤ) = k) (kb : B.card = 3)
    (la : ∀ z ∈ A, a ≤ z) (lb : ∀ z ∈ B, a ≤ z)
    (dis : Disjoint A B) (sub : ∀ z ∈ B, z-x ∈ A)
    (hc : c ∈ A) (out : c+x ∉ B)
    (extra : c+y ∉ A ∪ B) (le : a ≤ c+y) :
    k*(2*a+k-1)+9 ≤ 2*(∑ z ∈ A, z)+3*x ∧
    k*(2*a+k-1) ≤ 2*((∑ z ∈ A, z)+3*x+y) := by
  let U := B.image (fun z => z-x)
  have hu : U ⊆ A := by
    intro z h
    obtain ⟨b,hb,rfl⟩ := mem_image.mp h
    exact sub b hb
  have inj : Set.InjOn (fun z : ℤ => z-x) ↑B := fun _ _ _ _ h => sub_left_inj.mp h
  have ku : U.card = 3 := (card_image_of_injOn inj).trans kb
  have su : (∑ z ∈ U, z) = (∑ z ∈ B, z)-3*x := by
    unfold U
    rw [sum_image inj,sum_sub_distrib,sum_const,Int.nsmul_eq_mul,kb]
    norm_num
  have hs := sum_sdiff (f := fun z : ℤ => z) hu
  have kd := card_sdiff_add_card_eq_card hu
  have left := smallest (A \ U) a (k-3) (by omega) (fun z h => la z (mem_sdiff.mp h).1)
  have right := smallest (A ∪ B) a (k+3) (by rw [card_union_of_disjoint dis]; omega)
    (fun z h => (mem_union.mp h).elim (la z) (lb z))
  rw [sum_union dis] at right
  constructor
  · linarith only [left,right,hs,su]
  let T := (A \ U) ∪ B
  have dj : Disjoint (A \ U) B := dis.mono_left sdiff_subset
  have ct : c ∈ T := by
    refine mem_union_left _ (mem_sdiff.mpr ⟨hc,?_⟩)
    intro h
    obtain ⟨b,hb,eq⟩ := mem_image.mp h
    exact out ((show b = c+x by omega) ▸ hb)
  have fresh : c+y ∉ T.erase c := by
    intro h
    exact extra (mem_union.mpr ((mem_union.mp (mem_erase.mp h).2).imp_left (fun w => (mem_sdiff.mp w).1)))
  have sz : (T.card : ℤ) = k := by unfold T; rw [card_union_of_disjoint dj]; omega
  have bound := smallest (insert (c+y) (T.erase c)) a k
    (by rw [card_insert_of_notMem fresh,card_erase_add_one ct,sz]) (by
      intro z hz
      rcases mem_insert.mp hz with rfl|h
      · exact le
      · exact (mem_union.mp (mem_erase.mp h).2).elim (fun h => la _ (mem_sdiff.mp h).1) (lb z))
  have se := sum_erase_add T (fun z : ℤ => z) ct
  rw [sum_insert fresh] at bound
  have st : (∑ z ∈ T, z) = (∑ z ∈ A \ U, z) + ∑ z ∈ B, z := sum_union dj
  linarith only [se,st,hs,su,bound]

def values (C : Free.Array3 ℤ n) := (seen (supp C)).image (w C)

lemma oneSide {C : Free.Array3 ℤ n} {a k : ℤ} {p r : Point n}
    (hi : Free.Distinct C)
    (low : ∀ l, a ≤ Free.line C l)
    (hp : p ∈ supp C \ seen (supp C)) (hr : r ∈ supp C \ seen (supp C)) (ne : p ≠ r)
    (mx : ∀ l, (onL (supp C) l).card ≤ 2)
    (sep : ∀ l, (onL (supp C \ seen (supp C)) l).card ≤ 1)
    (ka : ((values C).card : ℤ) = k) (la : ∀ z ∈ values C, a ≤ z) :
    k*(2*a+k-1)+9 ≤ 2*(∑ z ∈ values C, z)+3*w C p ∧
    k*(2*a+k-1) ≤ 2*((∑ z ∈ values C, z)+3*w C p+w C r) := by
  have dis : ∀ l ∈ F p, l ∉ F r := by
    intro l h g
    exact ne (card_le_one.mp (sep l) p (mem_filter.mpr ⟨hp,h⟩) r (mem_filter.mpr ⟨hr,g⟩))
  have fresh (b : Point n) (hb : b ∈ supp C \ seen (supp C)) (l : Line n) (hl : l ∈ F b) :
      Free.line C l ∉ values C := by
    intro hm
    obtain ⟨v,hv,eq⟩ := mem_image.mp hm
    obtain ⟨s,i,si,vi⟩ := see.mp hv
    have el := hi ((lone s si vi).1.trans eq)
    subst i
    exact (mem_sdiff.mp hb).2 (see.mpr ⟨(mem_sdiff.mp hb).1,l,si,hl⟩)
  obtain ⟨j,hj,haway⟩ := away dis
  obtain ⟨v,hv,vj,eq⟩ := ray hr mx sep j hj
  let B := (F p).image (Free.line C)
  refine exchange (values C) B a k (w C p) (w C r) (w C v) ka
    ((card_image_of_injective _ hi).trans (size p)) la ?_ ?_ ?_
    (mem_image_of_mem _ hv) ?_ ?_ (eq ▸ low j)
  · intro z hz
    obtain ⟨l,_,rfl⟩ := mem_image.mp hz
    exact low l
  · apply disjoint_left.mpr
    intro z hz hb
    obtain ⟨l,hl,rfl⟩ := mem_image.mp hb
    exact fresh p hp l hl hz
  · intro z hz
    obtain ⟨l,hl,rfl⟩ := mem_image.mp hz
    obtain ⟨b,hb,_,he⟩ := ray hp mx sep l hl
    rw [he,add_sub_cancel_right]
    exact mem_image_of_mem _ hb
  · intro hz
    obtain ⟨l,hl,hz⟩ := mem_image.mp hz
    obtain ⟨b,hb,bl,he⟩ := ray hp mx sep l hl
    have e : b = v := vis hi hb hv (add_right_cancel (he.symm.trans hz))
    subst b
    exact haway v vj l hl bl
  · rw [← eq]
    intro hz
    rcases mem_union.mp hz with h|h
    · exact fresh r hr j hj h
    · obtain ⟨l,hl,h⟩ := mem_image.mp h
      exact dis l hl ((hi h).symm ▸ hj)

/-- Both signed bounds apply to either hidden point. Equality on the right
    forces weight three at the other point. The start is already reflected. -/
theorem bounds (n q : ℕ) (a e z : ℤ) (C : Free.Array3 ℤ n)
    (hn : 3*n^2 = 2*q+9) (hq : 4 ≤ q) (he : 1 ≤ e ∧ e ≤ 4)
    (ha : 2*a+2*e = (q:ℤ)+19) (hz : 3*z = 27+e*q)
    (hi : Free.Distinct C) (hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1))
    (hs : Free.support C = q+5)
    (p r : Point n) (hp : p ∈ supp C \ seen (supp C)) (hr' : r ∈ supp C \ seen (supp C))
    (ne : p ≠ r) :
    -z ≤ 2*w C p ∧ w C p ≤ z-3 ∧ (w C p = z-3 → w C r = 3) := by
  obtain ⟨two,mx,sep⟩ := rigidity n q a C hn hq (by omega) hi hr hs
  have eq : supp C \ seen (supp C) = {p,r} := by
    symm
    refine eq_of_subset_of_card_le ?_ ?_
    · intro v hv
      rcases mem_insert.mp hv with h|h
      · exact h.symm ▸ hp
      · exact (mem_singleton.mp h).symm ▸ hr'
    rw [two,card_pair ne]
  have vs : seen (supp C) ⊆ supp C := filter_subset _ _
  have ka : ((values C).card : ℤ) = (q:ℤ)+3 := by
    unfold values
    rw [card_image_of_injOn (vis hi)]
    have := card_sdiff_add_card_eq_card vs
    have := (count C).trans hs
    omega
  have low (l) : a ≤ Free.line C l := by
    have h := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hr] at h
    exact (mem_Icc.mp h).1
  have la (v) (h : v ∈ values C) : a ≤ v := (mem_Icc.mp (visible_range hr h)).1
  have mass : (∑ v ∈ values C, v) + w C p + w C r = ∑ v ∈ supp C, w C v := by
    have d := sum_sdiff (f := w C) vs
    rw [eq,sum_pair ne] at d
    unfold values
    rw [sum_image (vis hi)]
    omega
  have total : (∑ v ∈ Icc a (a+3*(n:ℤ)^2-1), v) = 3*∑ v ∈ supp C, w C v := by
    rw [← hr,sum_image hi.injOn,balance,mul_sum]
    simp [deg,size]
  have hn' : 3*(n:ℤ)^2 = 2*(q:ℤ)+9 := by exact_mod_cast hn
  have it := interval a (3*(n:ℤ)^2) (by omega)
  rw [total,← mass,hn'] at it
  have budget : 2*((∑ v ∈ values C, v)+w C p+w C r) =
      ((q:ℤ)+3)*(2*a+((q:ℤ)+3)-1) + 2*z := by
    linarith only [it,hz,congrArg (fun b : ℤ => b*(q:ℤ)) ha]
  have base := smallest (values C) a _ ka la
  have left := (oneSide hi low hp hr' ne mx sep ka la).2
  have right := (oneSide hi low hr' hp ne.symm mx sep ka la).1
  constructor
  · linarith only [budget,left]
  constructor
  · linarith only [budget,base,right]
  · intro h
    linarith only [budget,base,right,h]

end NumberCube.SingleWeight
