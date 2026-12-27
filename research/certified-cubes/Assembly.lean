import Maps
import Crossing
import TilesFinite

namespace NumberCube.Geometry
open Joining

/-- Indices of all marked cells, retaining the component that owns each cell. -/
abbrev Marks (r b L : ℕ) :=
  Fin (37+12*b+6*(b*(b+3))) ⊕ (Fin r × Fin (6*42)) ⊕ (Fin L × Fin (6*1))

def succMark (r b L : ℕ) : Marks r b L → Marks r b L :=
  Sum.map (nextCenter b) (Sum.map (beside (Fin r) (nextHex 42)) (beside (Fin L) (nextHex 1)))

def boxes (r b : ℕ) := 6*r*(6*r-6-(b+2)+3*(b+2))

theorem succ_ne (r b L : ℕ) (i : Marks r b L) : succMark r b L i ≠ i := by
  rcases i with i|⟨a,j⟩|⟨a,j⟩
  · simp only [succMark,Sum.map_inl,ne_eq,Sum.inl.injEq]
    intro h
    have hh := congrArg Fin.val h
    change cycleStep b _ = i.val at hh
    unfold cycleStep at hh
    split_ifs at hh <;> omega
  · simp [succMark,beside,nextHex,Fin.ext_iff]
    omega
  · simp [succMark,beside,nextHex,Fin.ext_iff]
    omega

variable {r k L : ℕ}

private theorem spoke_pair {x y : Fin L → PairIx r k}
    (h : Function.Injective (fun i => (x i,y i))) {i j : Fin L} {a b c d : Fin 2}
    (he : (spoke (x i) a,spoke (y i) b) = (spoke (x j) c,spoke (y j) d)) :
    i = j := by
  simp only [spoke,Prod.mk.injEq,Option.some.injEq] at he
  exact h (Prod.ext he.1.1 he.2.1)

private theorem boxes_only (x y z : Fin L → PairIx r k)
    (h : ∀ i, Cross (x i) (y i) ∧ Cross (x i) (z i) ∧ Cross (y i) (z i))
    (hxy : Function.Injective fun i => (x i,y i))
    (hxz : Function.Injective fun i => (x i,z i))
    (hyz : Function.Injective fun i => (y i,z i)) :
    ∃ f : Fin L × Fin (6*1) → Pt (Alphabet r k),
      IsRing f (beside (Fin L) (nextHex 1)) ∧
      ∀ i d g, ¬localPair g (pr d (f i)) := by
  obtain ⟨v,hv⟩ := box_exists
  let F := fun i j => act (spoke (x i)) (spoke (y i)) (spoke (z i)) (v j)
  refine ⟨fun a => F a.1 a.2, group (v := F) ?_ ?_,?_⟩
  · intro i
    exact transform (spoke_inj _) (spoke_inj _) (spoke_inj _) hv
  · intro i j u l d he
    unfold pr F act at he
    split_ifs at he
    · exact spoke_pair hyz he
    · exact spoke_pair hxz he
    · exact spoke_pair hxy he
  · rintro ⟨i,j⟩ d g
    unfold pr F act
    split_ifs
    · exact cross_local (h i).2.2 _ _ _
    · exact cross_local (h i).2.1 _ _ _
    · exact cross_local (h i).1 _ _ _

private theorem clusters_only (r k : ℕ) :
    ∃ f : Fin r × Fin (6*42) → Pt (Alphabet r k),
      IsRing f (beside (Fin r) (nextHex 42)) ∧
      ∀ i d, localPair (some i.1.val) (pr d (f i)) ∧ ¬localPair none (pr d (f i)) := by
  obtain ⟨v,hv,hvac⟩ := cluster_exists
  let F := fun (t : Fin r) i => act (outside k t) (outside k t) (outside k t) (v i)
  have here (t : Fin r) i d : localPair (some t.val) (pr d (F t i)) :=
    same_home _ _ (out_home k t) _ _
  have used (t : Fin r) i d : pr d (F t i) ≠ (none,none) :=
    out_nonempty k t _ _ (hvac i d)
  refine ⟨fun a => F a.1 a.2, group (v := F) ?_ ?_,?_⟩
  · intro t
    exact transform (out_inj k t) (out_inj k t) (out_inj k t) hv
  · intro t i u j d he
    have hh := here u j d
    rw [← he] at hh
    exact Fin.ext (Option.some.inj (local_unique (here t i d) hh (used t i d)))
  · rintro ⟨t,i⟩ d
    refine ⟨here t i d, fun h => ?_⟩
    cases local_unique (here t i d) h (used t i d)

/-- Each projection of a center cell stays inside the center. Projections of
cluster cells contain a fresh symbol, and those of joining cells connect two
different groups. In particular the missing center line stays vacant. -/
theorem assembly (r b : ℕ) (hr : 3 ≤ r) (hl : 3 ≤ b) (hu : b ≤ 9)
    (hw : ∃ D p h, Works r (b+2) D p h) :
    ∃ v : Marks r b (boxes r b) → Pt (Alphabet r (b+2)),
      IsRing v (succMark r b (boxes r b)) ∧
      ∃ d : Fin 3, ∃ a c : Alphabet r (b+2), ∀ i, pr d (v i) ≠ (a,c) := by
  obtain ⟨v,hv,d,a,c,hvac⟩ := center_exists b hl hu
  obtain ⟨u,hu',hh⟩ := clusters_only r (b+2)
  obtain ⟨x,y,z,h,hxy,hxz,hyz⟩ := crossing r (b+2) hr (by omega) hw
  obtain ⟨w,hw',hcross⟩ := boxes_only x y z h hxy hxz hyz
  let f := middle r (b := b)
  let C := fun i => act f f f (v i)
  have inj : Function.Injective f := mid_inj
  have hC : IsRing C (nextCenter b) := transform inj inj inj hv
  have sep (i j l) : pr l (u i) ≠ pr l (w j) := by
    intro he
    exact hcross j l (some i.1.val) (he ▸ (hh i l).1)
  have remote (i : (Fin r × Fin (6*42)) ⊕ (Fin (boxes r b) × Fin (6*1))) (l : Fin 3) :
      ¬localPair none (pr l (Sum.elim u w i)) := by
    cases i with
    | inl j => exact (hh j l).2
    | inr j => exact hcross j l none
  have sep' (i j l) : pr l (C i) ≠ pr l (Sum.elim u w j) := by
    intro he
    apply remote j l
    rw [← he]
    exact same_home _ none (mid_home r) _ _
  refine ⟨Sum.elim C (Sum.elim u w),glue hC (glue hu' hw' sep) sep',d,f a,f c,?_⟩
  rintro (i|j) he
  · change pr d (act f f f (v i)) = (f a,f c) at he
    rw [act_proj] at he
    apply hvac i
    exact Prod.ext (inj (congrArg Prod.fst he)) (inj (congrArg Prod.snd he))
  · change pr d (Sum.elim u w j) = (f a,f c) at he
    apply remote j d
    rw [he]
    exact ⟨mid_home _ _,mid_home _ _⟩

end NumberCube.Geometry
