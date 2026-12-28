import Nonregular
import End28
import SevenBelow29
import AfterTables22
/-! Separate the exact regular graph theorem from the two remaining short tests. -/
namespace CutSeven27
open Nine Finset SimpleGraph Gain Support Complement22
open scoped Classical
set_option maxHeartbeats 14000000

def Regular : Prop :=
  ∀ (G : SimpleGraph V) (W : SetV), G.CliqueFree 3 → W.card = 22 → Rim.Witnessed G W →
    (∀ i ∈ W, d G W i = 7) → Good G W

def Seven : Prop :=
  ∀ (G : SimpleGraph V) (T : SetV), Conditions G T 7 → vol G T ≤ 54 → ¬ Core14.Listed G T →
    ∀ I A, Arrangement G T 7 I A → FamilyScreen G T I A →
      ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34

theorem seven (regular : Regular) (test : Seven) : Budget.Residue 7 := by
  intro G W tri size full lo high cap _ _ _
  by_contra hard
  obtain ⟨u,hu,du⟩ := high
  let L := W.filter (fun i => d G W i = 7)
  obtain ⟨v,h,top⟩ := exists_max_image L (Moment.score G W) ⟨u,mem_filter.mpr ⟨hu,du⟩⟩
  obtain ⟨hv,dv⟩ := mem_filter.mp h
  let N := W.filter (G.Adj v)
  let T := (W \ N).erase v
  let A (j : V) := T.filter (G.Adj j)
  have bound : vol G T ≤ 56 := TopSeven.below29 G W tri size full lo cap hard v hv dv
    (fun x hx dx => top x (mem_filter.mpr ⟨hx,dx⟩))
  have vr : v ∈ W \ N := mem_sdiff.mpr ⟨hv,by simp [N]⟩
  have sz : T.card + 7 = 21 := by
    unfold T
    rw [card_erase_of_mem vr,card_sdiff_of_subset (show N ⊆ W from filter_subset _ _),size,
        show N.card = 7 from dv]
  obtain ⟨_,e,k,hk,_,_⟩ := Budget.restriction G W tri hard v hv
  have lower : 36 ≤ vol G T := by unfold T N; omega
  have arr : Arrangement G T 7 N A := arrange G W tri full 7 (by decide) lo cap v hv dv hard
  have failed : Failed G T N A := by
    rintro ⟨S,sub,ok⟩
    exact hard (Support.price G W tri v hv S sub ok)
  apply failed
  by_cases known : Core14.Listed G T
  · refine Core14.verified G T N A arr.1 ?_ known
    intro j hj
    have p := (arr.2.1 j hj).1
    exact ⟨p.1,p.2.1⟩
  have small : vol G T ≤ 54 := by
    obtain ⟨m,hm⟩ := Scan12.evenVol G T
    change vol G T = 2*m at hm
    by_contra! gt
    have mass : vol G T = 56 := by omega
    have ls : L ⊆ W := filter_subset _ _
    by_cases irreg : L.card < 22
    · have part : vol G W = vol G T + 2 * Moment.score G W v := Peak.partition G W tri v hv
      have scoreBound (i : V) (hi : i ∈ W) (di : d G W i = 7) :
          56 + 2 * Moment.score G W i ≤ vol G W := by
        have b := top i (mem_filter.mpr ⟨hi,di⟩)
        omega
      have pos : 1 ≤ L.card := card_pos.mpr ⟨v,h⟩
      exact hard (ChargeFlip.nonregularCut G W size tri full lo cap scoreBound pos irreg)
    · have eq : L = W := eq_of_subset_of_card_le ls (by omega)
      exact hard (regular G W tri size full (fun i hi =>
        (mem_filter.mp (show i ∈ L from by rw [eq]; exact hi)).2))
  exact test G T (necessary G T N A (Or.inl rfl) tri sz lower arr failed)
    small known N A arr (family G T N A tri sz (Or.inl rfl) arr failed)
end CutSeven27

/- Combine the nonregular cut theorem at degree seven with
the fully checked cut on the 28-edge layer at degree eight. -/
namespace Cut27
open Nine Finset SimpleGraph Gain Support Complement22
open scoped Classical
set_option maxHeartbeats 6000000

theorem remaining (r : CutSeven27.Regular) (s : CutSeven27.Seven) (e : Down28.Eight) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (CutSeven27.seven r s)
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact e G T c (by omega) out I A arr screen
end Cut27
