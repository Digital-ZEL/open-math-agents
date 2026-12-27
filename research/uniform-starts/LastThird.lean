import AllStarts
import SharpCore
import Outside
import SubLatin

namespace NumberCube.Frame
open Finset
variable {m n : ℕ}

private lemma enlarge_core (C : Free.Array3 ℤ m) (le : m ≤ n) :
    ∃ D : Free.Array3 ℤ n,
    (∀ x y z, D x y z ≠ 0 → x.val < m ∧ y.val < m ∧ z.val < m) ∧
    (∀ l : Line m, ∃ w : Line n, w.2.1.val < m ∧ w.2.2.val < m ∧
        Free.line D w = Free.line C l) ∧
    Free.support D ≤ Free.support C := by
  let f : Fin m → Fin n := fun i => ⟨i.val,by omega⟩
  let g := f
  let h := f
  have hf : Function.Injective f := fun _ _ eq => Fin.ext (congrArg (fun v : Fin n => v.val) eq)
  have hg : Function.Injective g := hf
  have hh : Function.Injective h := hf
  let e : Fin m × Fin m × Fin m → Fin n × Fin n × Fin n :=
    fun p => (f p.1, g p.2.1, h p.2.2)
  have he : Function.Injective e := by
    rintro ⟨i,j,k⟩ ⟨i',j',k'⟩ hEq
    simp only [e,Prod.mk.injEq] at hEq ⊢
    exact ⟨hf hEq.1,hg hEq.2.1,hh hEq.2.2⟩
  let val := fun p : Fin m × Fin m × Fin m => C p.1 p.2.1 p.2.2
  let D : Free.Array3 ℤ n := fun x y z => Function.extend e val (fun _ => 0) (x,y,z)
  have read (i j k : Fin m) : D (f i) (g j) (h k) = C i j k :=
    he.extend_apply val (fun _ => 0) (i,j,k)
  have outside (p : Fin n × Fin n × Fin n) (hn : p ∉ Set.range e) :
      D p.1 p.2.1 p.2.2 = 0 :=
    Function.extend_apply' val (fun _ => 0) p hn
  have origin (x y z : Fin n) (hn : D x y z ≠ 0) :
      ∃ i j k, f i = x ∧ g j = y ∧ h k = z := by
    have mem : (x,y,z) ∈ Set.range e := by
      by_contra hout
      exact hn (outside (x,y,z) hout)
    obtain ⟨⟨i,j,k⟩,heq⟩ := mem
    exact ⟨i,j,k,by simpa only [e,Prod.mk.injEq] using heq⟩
  have line_eq (l : Line m) : Free.line D (sendLine f g h l) = Free.line C l := by
    rcases l with ⟨d,i,j⟩
    fin_cases d
    · change (∑ x, D x (g i) (h j)) = ∑ x, C x i j
      refine (Fintype.sum_of_injective f hf _ _ ?_ (fun x => (read x i j).symm)).symm
      intro x hx
      by_contra hn
      obtain ⟨u,_,_,hu,_⟩ := origin _ _ _ hn
      exact hx ⟨u,hu⟩
    · change (∑ y, D (f i) y (h j)) = ∑ y, C i y j
      refine (Fintype.sum_of_injective g hg _ _ ?_ (fun y => (read i y j).symm)).symm
      intro y hy
      by_contra hn
      obtain ⟨_,v,_,_,hv,_⟩ := origin _ _ _ hn
      exact hy ⟨v,hv⟩
    · change (∑ z, D (f i) (g j) z) = ∑ z, C i j z
      refine (Fintype.sum_of_injective h hh _ _ ?_ (fun z => (read i j z).symm)).symm
      intro z hz
      by_contra hn
      obtain ⟨_,_,w,_,_,hw⟩ := origin _ _ _ hn
      exact hz ⟨w,hw⟩
  refine ⟨D,?_,?_,?_⟩
  · intro x y z hn
    obtain ⟨i,j,k,rfl,rfl,rfl⟩ := origin x y z hn
    exact ⟨i.isLt,j.isLt,k.isLt⟩
  · intro l
    refine ⟨sendLine f g h l,?_,?_,line_eq l⟩ <;>
      (unfold sendLine; split_ifs <;> first | exact l.2.1.isLt | exact l.2.2.isLt)
  · have size := Fintype.sum_of_injective e he
      (fun p => Free.live (C p.1 p.2.1 p.2.2))
      (fun p => Free.live (D p.1 p.2.1 p.2.2))
      (fun p hn => by simp only [outside p hn,Free.live,if_true])
      (fun p => congrArg Free.live (read p.1 p.2.1 p.2.2).symm)
    simp only [Fintype.sum_prod_type] at size
    exact size.symm.le
private lemma hit (C : Free.Array3 ℤ n) (a : ℤ)
    (h : ∀ t : ℤ, a ≤ t → t < a+3*(n:ℤ)^2 → ∃ l, Free.line C l = t) :
    Free.support C ∈ fixedSupport n a := by
  have hc : (Icc a (a+3*(n:ℤ)^2-1)).card = (univ : Finset (Line n)).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    rw [show a+3*(n:ℤ)^2-1+1-a = ((3*n*n:ℕ):ℤ) by push_cast; ring,Int.toNat_natCast,mul_assoc]
  have hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc] at hx
    obtain ⟨l,he⟩ := h x hx.1 (by omega)
    exact mem_image.mpr ⟨l,mem_univ _,he⟩
  refine ⟨C,?_,hr,rfl⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ,← card_image_iff,hr]
  exact hc

private lemma last_large (m : ℕ) (hm : 4 ≤ m) (a : ℤ)
    (ha : a = 3*((3*m:ℕ):ℤ)^2-13) :
    ∃ s ∈ fixedSupport (3*m) a, s+1 ≤ 15*m^2 := by
  obtain ⟨C,hc,hs,_⟩ := core6_full a
  obtain ⟨D,hd,hdline,hsd⟩ := enlarge_core C (by omega : 6 ≤ 3*m)
  obtain ⟨L,hsq,hr,hcol⟩ := sub_latin m hm
  obtain ⟨E,he,heline,hse,_⟩ := outside m hm L hsq hr hcol (a+99)
  let F := fun i j k => D i j k + E i j k
  have plus (l : Line (3*m)) : Free.line F l = Free.line D l + Free.line E l := by
    unfold F Free.line
    split_ifs <;> rw [sum_add_distrib]
  have hd' (x y z) (h : D x y z ≠ 0) :
      let P := fun l : Line (3*m) => l.2.1.val < 6 ∧ l.2.2.val < 6
      P (0,y,z) ∧ P (1,x,z) ∧ P (2,x,y) := by
    obtain ⟨h1,h2,h3⟩ := hd x y z h
    exact ⟨⟨h2,h3⟩,⟨h1,h3⟩,⟨h1,h2⟩⟩
  have hmm : 4 ≤ m*m := by exact le_trans (by decide : 4 ≤ 4*4) (Nat.mul_le_mul hm hm)
  refine ⟨_,hit F a ?_,?_⟩
  · intro t hl hu
    by_cases h : a+99 ≤ t ∧ t < 2*a+4
    · have eq : a+99 + 3*((9*(m*m-4):ℕ):ℤ) = 2*a+4 := by
        rw [Nat.cast_mul,Nat.cast_sub hmm]
        push_cast at ha ⊢
        linarith
      obtain ⟨l,h₁,h₂⟩ := heline t h.1 (by rw [eq]; exact h.2)
      have zero := no_spill (P:=fun l : Line (3*m) => l.2.1.val < 6 ∧ l.2.2.val < 6)
        hd' l (by omega)
      exact ⟨l,by rw [plus,zero,zero_add,h₂]⟩
    obtain ⟨l,hl'⟩ := hc t (by omega)
    obtain ⟨w,h₁,h₂,hw⟩ := hdline l
    have zero := no_spill (P:=fun l : Line (3*m) => 6 ≤ l.2.1.val ∨ 6 ≤ l.2.2.val)
      he w (by omega)
    exact ⟨w,by rw [plus,zero,add_zero,hw,hl']⟩
  · have local_le (x y z) : Free.live (F x y z) ≤ Free.live (D x y z)+Free.live (E x y z) := by
      unfold Free.live F
      split_ifs <;> omega
    have ss := sum_le_sum (s:=univ) fun x _ => sum_le_sum (s:=univ) fun y _ =>
      sum_le_sum (s:=univ) fun z _ => local_le x y z
    simp only [sum_add_distrib] at ss
    unfold Free.support at hs hsd hse ⊢
    rw [pow_two]
    omega

end NumberCube.Frame
namespace NumberCube

/-- At every order 3m ≥ 6, moving one step toward zero from the
guaranteed tail decreases the minimum by exactly one. -/
theorem last_third (m : ℕ) (hm : 2 ≤ m) (a : ℤ)
    (ha : endStart (3*m) a = 3*((3*m:ℕ):ℤ)^2 - 13) :
    IsLeast (fixedSupport (3*m) a) (15*m^2-1) := by
  have pos : (4:ℤ) ≤ (m:ℤ)^2 := by
    have hh : 4 ≤ m^2 := by simpa [pow_two] using Nat.mul_le_mul hm hm
    exact_mod_cast hh
  have lower (s : ℕ) (hs : s ∈ fixedSupport (3*m) a) : 15*m^2-1 ≤ s := by
    have b : (18:ℤ) ≤ 3*((3*m:ℕ):ℤ)^2 := by push_cast; linarith
    have h := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 18) b (by omega)
    push_cast at h
    have : 15*(m:ℤ)^2 < 2+(s:ℤ) := by linarith
    rw [← Nat.cast_pow] at this
    omega
  have ex : ∃ s ∈ fixedSupport (3*m) a, s+1 ≤ 15*m^2 := by
    rw [folded (3*m) a]
    by_cases h : 4 ≤ m
    · exact Frame.last_large m h _ ha
    rcases (show m = 2 ∨ m = 3 by omega) with rfl|rfl
    · obtain ⟨C,hh,hs,_⟩ := Frame.core6_full (endStart (3*2) a)
      refine ⟨_,Frame.hit C _ (fun t hl hu => hh t ?_),by omega⟩
      rw [ha] at hl hu ⊢; norm_num at hl hu ⊢
      omega
    obtain ⟨C,hh,hs,_⟩ := Frame.core9_full (endStart (3*3) a)
    refine ⟨_,Frame.hit C _ (fun t hl hu => hh t ?_),by omega⟩
    rw [ha] at hl hu ⊢; norm_num at hl hu ⊢
    omega
  obtain ⟨s,hs,hu⟩ := ex
  have he : s = 15*m^2-1 := by have := lower s hs; omega
  exact ⟨he ▸ hs,fun _ hh => lower _ hh⟩

end NumberCube
