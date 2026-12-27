import Piece

namespace NumberCube.Frame

open Finset

/-- Push the occupied cells through three injections. Every point outside
the image receives zero, so reindexing either a line sum or the total
support simply discards zero summands. -/
theorem embed_tile {m n r s : ℕ} {P : Line n → Prop}
    (T : Tile m r s) (f g h : Fin m → Fin n)
    (hf : Function.Injective f) (hg : Function.Injective g) (hh : Function.Injective h)
    (hp : ∀ l : Line m, Active m r l → P (sendLine f g h l)) :
    Piece P (m*m-r*r) s := by
  intro a
  obtain ⟨C,hcells,hhit,hsize,hpos⟩ := T a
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
  refine ⟨D,?_,?_,?_,?_⟩
  · intro x y z hn
    obtain ⟨i,j,k,rfl,rfl,rfl⟩ := origin x y z hn
    rw [read] at hn
    obtain ⟨hij,hik,hjk⟩ := hcells i j k hn
    exact ⟨hp (0,j,k) hjk, hp (1,i,k) hik, hp (2,i,j) hij⟩
  · intro t hl hu
    obtain ⟨l,hl',ht⟩ := hhit t hl hu
    exact ⟨sendLine f g h l,hp l hl',(line_eq l).trans ht⟩
  · have size := Fintype.sum_of_injective e he
      (fun p => Free.live (C p.1 p.2.1 p.2.2))
      (fun p => Free.live (D p.1 p.2.1 p.2.2))
      (fun p hn => by simp only [outside p hn,Free.live,if_true])
      (fun p => congrArg Free.live (read p.1 p.2.1 p.2.2).symm)
    simp only [Fintype.sum_prod_type] at size
    exact size.symm.trans_le hsize
  · intro ha x y z
    by_cases hn : D x y z = 0
    · exact le_of_eq hn.symm
    obtain ⟨i,j,k,rfl,rfl,rfl⟩ := origin x y z hn
    rw [read]
    exact hpos ha i j k

end NumberCube.Frame
