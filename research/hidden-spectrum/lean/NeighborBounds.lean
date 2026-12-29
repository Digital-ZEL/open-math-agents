import SingleWeight

namespace NumberCube.NeighborBounds
open Finset OddEdge LastFour SingleWeight
set_option maxHeartbeats 4000000
variable {n : ℕ}

/-- Shift a subset of a set of distinct labels without clashes. -/
def move (A U : Finset ℤ) (x : ℤ) := (A \ U) ∪ U.image (· + x)

/-- The one-sided and centered bounds for any number of fresh shifts.
    No hypotheses about cubes or the sign of the shift are needed. -/
theorem shifted (A U : Finset ℤ) (a k j x : ℤ)
    (ka : (A.card : ℤ) = k) (ku : (U.card : ℤ) = j) (sub : U ⊆ A)
    (la : ∀ z ∈ A, a ≤ z) (lu : ∀ b ∈ U, a ≤ b+x)
    (fresh : ∀ b ∈ U, b+x ∉ A) :
    ((move A U x).card : ℤ) = k ∧
    (∑ z ∈ move A U x, z) = (∑ z ∈ A, z) + j*x ∧
    (∀ z ∈ move A U x, a ≤ z) ∧
    k*(2*a+k-1) + j*j ≤ 2*(∑ z ∈ A, z) + j*x ∧
    k*(2*a+k-1) ≤ 2*((∑ z ∈ A, z) + j*x) := by
  let B := U.image (· + x)
  have inj : Set.InjOn (· + x) (↑U : Set ℤ) := fun _ _ _ _ h => add_right_cancel h
  have cb : (B.card : ℤ) = j := by unfold B; rw [card_image_of_injOn inj,ku]
  have lb (z) (hz : z ∈ B) : a ≤ z := by
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hz
    exact lu b hb
  have dis : Disjoint A B := by
    refine disjoint_left.mpr ?_
    intro z hz h
    obtain ⟨b,hb,rfl⟩ := mem_image.mp h
    exact fresh b hb hz
  have sb : (∑ z ∈ B, z) = (∑ z ∈ U, z) + j*x := by
    unfold B
    rw [sum_image inj,sum_add_distrib,sum_const,Int.nsmul_eq_mul,ku]
  have hs := sum_sdiff (f := fun z : ℤ => z) sub
  have kd := card_sdiff_add_card_eq_card sub
  have dj : Disjoint (A \ U) B := dis.mono_left sdiff_subset
  have ct : ((move A U x).card : ℤ) = k := by
    unfold move
    rw [card_union_of_disjoint dj]
    omega
  have st : (∑ z ∈ move A U x, z) = (∑ z ∈ A, z) + j*x := by
    unfold move
    rw [sum_union dj,sb,← add_assoc,hs]
  have lt (z) (h : z ∈ move A U x) : a ≤ z :=
    (mem_union.mp h).elim (fun g => la z (mem_sdiff.mp g).1) (lb z)
  refine ⟨ct,st,lt,?_,?_⟩
  · have left := smallest (A \ U) a (k-j) (by omega) (fun z h => la z (mem_sdiff.mp h).1)
    have right := smallest (A ∪ B) a (k+j) (by rw [card_union_of_disjoint dis]; omega)
      (fun z h => (mem_union.mp h).elim (la z) (lb z))
    rw [sum_union dis] at right
    linarith only [left,right,hs,sb]
  · rw [← st]
    exact smallest _ a k ct lt

/-- Neighbors represented by their distinct singleton weights. -/
def near (C : Free.Array3 ℤ n) (p : Point n) :=
  (F p).image (fun l => Free.line C l - w C p)

lemma neighbors {C : Free.Array3 ℤ n} {p : Point n}
    (hi : Free.Distinct C)
    (hp : p ∈ supp C \ seen (supp C))
    (mx : ∀ l, (onL (supp C) l).card ≤ 2)
    (sep : ∀ l, (onL (supp C \ seen (supp C)) l).card ≤ 1) :
    (near C p).card = 3 ∧ near C p ⊆ values C ∧
    ∀ b ∈ near C p, b+w C p ∉ values C ∧ ∃ l ∈ F p, Free.line C l = b+w C p := by
  constructor
  · have inj : Function.Injective (fun l => Free.line C l - w C p) := by
      intro l j e
      exact hi (sub_left_inj.mp e)
    exact (card_image_of_injective _ inj).trans (size p)
  constructor
  · intro b hb
    obtain ⟨l,hl,rfl⟩ := mem_image.mp hb
    obtain ⟨v,hv,_,e⟩ := ray hp mx sep l hl
    rw [e,add_sub_cancel_right]
    exact mem_image_of_mem _ hv
  intro b hb
  obtain ⟨l,hl,rfl⟩ := mem_image.mp hb
  rw [sub_add_cancel]
  refine ⟨?_,l,hl,rfl⟩
  intro hm
  obtain ⟨v,hv,eq⟩ := mem_image.mp hm
  obtain ⟨s,i,si,vi⟩ := see.mp hv
  have el := hi ((lone s si vi).1.trans eq)
  subst i
  exact (mem_sdiff.mp hp).2 (see.mpr ⟨(mem_sdiff.mp hp).1,l,si,hl⟩)

/-- Refine the two signed bounds using the overlap of the neighbor sets. -/
theorem byOverlap (n q : ℕ) (a e z : ℤ) (C : Free.Array3 ℤ n)
    (hn : 3*n^2 = 2*q+9) (hq : 4 ≤ q) (he : 1 ≤ e ∧ e ≤ 4)
    (ha : 2*a+2*e = (q:ℤ)+19) (hz : 3*z = 27+e*q)
    (hi : Free.Distinct C) (hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1))
    (hs : Free.support C = q+5)
    (p r : Point n) (hp : p ∈ supp C \ seen (supp C)) (hr' : r ∈ supp C \ seen (supp C))
    (ne : p ≠ r) :

    let c := (near C r ∩ near C p).card
    c ≤ 2 ∧
    (c = 0 → 3 ≤ z + 2*w C p) ∧
    (c = 1 → 2 ≤ z + 2*w C p) ∧
    (0 < c → 2*w C p ≤ z + q + 5) ∧
    (c = 0 → z + 2*w C p = 3 → w C r = 3) := by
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
  obtain ⟨cp,sp,fp⟩ := neighbors hi hp mx sep
  obtain ⟨cr,sr,fr⟩ := neighbors hi hr' mx sep
  have dis : ∀ l ∈ F p, l ∉ F r := by
    intro l h g
    exact ne (card_le_one.mp (sep l) p (mem_filter.mpr ⟨hp,h⟩) r (mem_filter.mpr ⟨hr',g⟩))
  let U := near C r \ near C p
  let c := (near C r ∩ near C p).card
  have cu : U.card + c = 3 := (card_sdiff_add_card_inter (near C r) (near C p)).trans cr
  have pos : 0 < U.card := by
    obtain ⟨l,hl,hl'⟩ := away dis
    obtain ⟨v,hv,vl,ev⟩ := ray hr' mx sep l hl
    refine card_pos.mpr ⟨w C v,mem_sdiff.mpr ⟨mem_image.mpr ⟨l,hl,by rw [ev,add_sub_cancel_right]⟩,?_⟩⟩
    intro h
    obtain ⟨j,hj,hv'⟩ := mem_image.mp h
    obtain ⟨b,hb,bj,eb⟩ := ray hp mx sep j hj
    rw [eb,add_sub_cancel_right] at hv'
    have eqb : b = v := vis hi hb hv hv'
    subst b
    exact hl' v vl j hj bj
  let T := move (values C) (near C p) (w C p)
  obtain ⟨kt,st,lt,_,base⟩ := shifted (values C) (near C p) a ((q:ℤ)+3) 3 (w C p)
    ka (by omega) sp la (by
      intro b hb
      obtain ⟨l,_,e⟩ := (fp b hb).2
      exact e ▸ low l) (fun b hb => (fp b hb).1)
  have sub : U ⊆ T := by
    intro b h
    obtain ⟨hrb,hpb⟩ := mem_sdiff.mp h
    exact mem_union_left _ (mem_sdiff.mpr ⟨sr hrb,hpb⟩)
  have fresh (b) (hb : b ∈ U) : b+w C r ∉ T := by
    obtain ⟨out,l,hl,el⟩ := fr b (mem_sdiff.mp hb).1
    intro h
    rcases mem_union.mp h with g|g
    · exact out (mem_sdiff.mp g).1
    obtain ⟨v,hv,ev⟩ := mem_image.mp g
    obtain ⟨j,hj,ej⟩ := (fp v hv).2
    exact dis j hj ((hi (el.trans (ej.trans ev).symm)) ▸ hl)
  have aux (j : ℤ) (hj : (U.card : ℤ) = j) :
      j*j ≤ 2*(z+2*w C p) + (j-2)*w C r := by
    have res := (shifted T U a ((q:ℤ)+3) j (w C r) kt hj sub lt (by
      intro b hb
      obtain ⟨l,_,e⟩ := (fr b (mem_sdiff.mp hb).1).2
      exact e ▸ low l) fresh).2.2.2.1
    unfold T at res
    linarith only [res,budget,st]
  have free : w C r ≤ z+2*w C p := by linarith only [budget,base]
  have zero (hc : c = 0) : 9 ≤ 2*(z+2*w C p) + w C r := by
    have h := aux 3 (by omega)
    norm_num at h
    exact h
  change c ≤ 2 ∧ (c = 0 → _) ∧ (c = 1 → _) ∧ (0 < c → _) ∧ (c = 0 → _)
  refine ⟨by omega,fun h => by linarith only [zero h,free],?_,?_,?_⟩
  · intro hc
    have h := aux 2 (by omega)
    norm_num at h
    omega
  · intro hc
    obtain ⟨b,hb⟩ := card_pos.mp hc
    obtain ⟨br,bp⟩ := mem_inter.mp hb
    obtain ⟨out,l,_,el⟩ := fr b br
    obtain ⟨j,_,ej⟩ := (fp b bp).2
    have hj := mem_image_of_mem (Free.line C) (mem_univ j)
    rw [hr] at hj
    have top := (mem_Icc.mp hj).2
    rw [ej,hn'] at top
    have small := smallest (insert (b+w C r) (values C)) a ((q:ℤ)+3+1)
      (by rw [card_insert_of_notMem out]; omega) (by
        intro u hu
        rcases mem_insert.mp hu with h|h
        · rw [h,← el]
          exact low l
        exact la u h)
    rw [sum_insert out] at small
    linarith only [small,top,budget]
  · intro hc heq
    linarith only [zero hc,free,heq]

end NumberCube.NeighborBounds
