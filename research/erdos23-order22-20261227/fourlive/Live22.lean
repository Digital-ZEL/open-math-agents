import PivotRows22
import FourLive
namespace Outside
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n a lo hi : ℕ}
set_option maxHeartbeats 6000000
theorem cover {D : Matrix n → Prop} (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (skip : List (Edges n))
    (missing : ∀ P ∈ skip, ∀ G : Matrix n, RangeTree.Peak G a lo hi → PrefixTree.slice G k = P → D G)
    (small : Ready skip z a lo hi k s alt) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  have valid (j : ℕ) :
      OpenSetBound.screen z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp z hz s j,Trim.safe hp j⟩,TailBound.safe hp j⟩,
        Strong.safe hp z hz j⟩,Fork.safe hp z hz j⟩,OpenSetBound.safe hp z hz j⟩
  by_cases keep : PrefixTree.slice (act H p) k ∈ skip
  · exact ⟨p,Or.inl (missing _ keep _ hp rfl)⟩
  obtain ⟨u,pass⟩ := small _ (RangeTree.path hp.1 _ (fun j _ => valid j) k hk) keep
  have hit := Descent.follow hp z hz _ _ valid (n-k) k (by omega) pass
  let E := PrefixTree.slice (act H p) n
  let q := (u E).perm
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  have eq : adj E = act H p := RangeTree.full hp.1
  rw [← eq,← decode]
  rcases Bool.or_eq_true_iff.mp hit with row|cert
  · exact Or.inl (sound _ row)
  · exact Or.inr ((exactTest _ _).mp ⟨_,_,cert⟩)
end Outside
namespace Live22
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
def covered := AllRows.small ++ FourLive.roots.map LiveBranch.unpack
theorem valid : ∀ P ∈ covered, ∀ H : Matrix 13, RangeTree.Peak H 8 36 54 →
    PrefixTree.slice H 11 = P → TwoTrees.Row13 H := by
  intro P mem H peak eq
  rcases List.mem_append.mp mem with old | fresh
  · exact (AllRows.exclusions.2.2.2.2.1 P old ⟨H,peak,eq⟩).elim
  obtain ⟨v,h,rfl⟩ := List.mem_map.mp fresh
  exact FourLive.sound H peak v h eq

theorem eight (s : Adaptive.Hints 13)
    (small : Outside.Ready covered 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := Outside.cover 0 rfl 11 (by decide) s _ Finish64.sound covered valid small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : Outside.Ready covered 0 8 36 54 11 s Finish64.hit) (large : Outside.Ready AllRows.large 0 7 36 56 11 t (packed14 right)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (Band28.seven (PivotRows22.seven t right large))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight s small G T c (by omega) out I A arr screen


end Live22
