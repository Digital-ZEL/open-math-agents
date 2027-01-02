import Expand64
import Stored64
namespace Byte64
open scoped Classical
open Exchange7 Link64 Read64 Stored64 Policy Successor64 Omit64

def front (r : Rows) := (List.finRange r.length).filter (fun i => flag r i.val)
def labels (r : Rows) (i : Fin (front r).length) := ((front r).get i).val
def skipBits (s : Nat) : BitVec 8 :=
  (BitVec.ofBoolListLE (List.ofFn (fun i : Fin 8 => decide (i.val < s)))).cast List.length_ofFn

def decode (r : Rows) (p : Nat) (b : BitVec 8) (s f : Nat) : Raw64.Move :=
  ⟨p,Expand64.expand (labels r) b,Expand64.expand (labels r) (skipBits s),
    if p = r.length then 1 else 0,f⟩

theorem pack {k : Nat} (h : k ≤ 7) (A : Fin k → Prop) :
    ∃ b : BitVec 8, b.toNat < 2^k ∧ ∀ j : Fin k, b.getLsbD j.val = true ↔ A j := by
  let w : BitVec k := (BitVec.ofBoolListLE (List.ofFn (fun i : Fin k => decide (A i)))).cast List.length_ofFn
  refine ⟨w.setWidth 8,?_,?_⟩
  · rw [BitVec.toNat_setWidth]
    exact lt_of_le_of_lt (Nat.mod_le _ _) w.isLt
  intro j
  rw [BitVec.getLsbD_setWidth,decide_eq_true (show j.val < 8 by omega),Bool.true_and]
  unfold w
  rw [BitVec.getLsbD_cast,BitVec.getLsbD_ofBoolListLE,List.getD_eq_getElem?_getD,List.getElem?_ofFn,dif_pos j.isLt]
  exact decide_eq_true_iff

theorem ordered (r : Rows) (i j : Fin (front r).length) :
    labels r i < labels r j ↔ i.val < j.val := by
  have h := List.pairwise_iff_get.mp (List.Pairwise.filter
    (fun i => flag r i.val) (List.pairwise_lt_finRange r.length))
  constructor
  · intro a
    rcases lt_trichotomy i j with t|t|t
    · exact t
    · subst j; exact (Nat.lt_irrefl _ a).elim
    · exact (Nat.lt_asymm a (h j i t)).elim
  · exact h i j

variable {V : Type} {E : Rel V} {P : V → Prop} {B : Rel V}
variable (a : Codec64.Layout (visible E P B)) (idx : V → Nat)
def atRank (j : Fin (front a.rows).length) := vertex a ((front a.rows).get j)

theorem names (labelsOK : ∀ u : Known E P, idx u.val = (a.index u).val)
    (j : Fin (front a.rows).length) : idx (atRank a j) = labels a.rows j := by
  unfold atRank vertex labels
  rw [labelsOK,a.left]

theorem active (j : Fin (front a.rows).length) : live E P (atRank a j) := by
  have m := (List.mem_filter.mp (List.get_mem (front a.rows) j)).2
  simp only [flag,dif_pos (Fin.isLt _),← List.get_eq_getElem,← a.status] at m
  exact of_decide_eq_true m

theorem covers (x : V) (h : live E P x) : ∃ j, atRank a j = x := by
  let u : Known E P := ⟨x,.inr h⟩
  have mem : a.index u ∈ front a.rows := by
    apply List.mem_filter.mpr
    refine ⟨List.mem_finRange _,?_⟩
    rw [flag,dif_pos (Fin.isLt _),← List.get_eq_getElem,← a.status,a.right]
    exact decide_eq_true h
  obtain ⟨j,e⟩ := List.get_of_mem mem
  refine ⟨j,?_⟩
  unfold atRank vertex
  rw [e,a.right]

variable [Fintype V] (v : V) (sk A : V → Prop)
theorem verified (labelsOK : ∀ u : Known E P, idx u.val = (a.index u).val)
    (width : (front a.rows).length ≤ 7) (f : Nat)
    (c : candidate E P B idx v sk A f 7) :
    ∃ p b s, p ≤ a.rows.length ∧ (b : BitVec 8).toNat < 2^(front a.rows).length ∧
    s ≤ (front a.rows).length ∧ f ≤ 3 ∧
    decode a.rows p b s f = record E P idx v sk A f a.rows.length := by
  have nm := names a idx labelsOK
  have expand (T : V → Prop) (sub : ∀ x, T x → live E P x) (bits : BitVec 8)
      (hb : ∀ j : Fin (front a.rows).length, bits.getLsbD j.val = true ↔ T (atRank a j)) :
      Expand64.expand (labels a.rows) bits = mask idx T := by
    rw [← show (fun j => idx (atRank a j)) = labels a.rows from funext nm]
    exact Expand64.verified (atRank a) idx T bits (fun x h => covers a x (sub x h)) hb
  obtain ⟨b,bd,hb⟩ := pack width (fun j => A (atRank a j))
  have tg := expand A (fun x h => (c.2.1 x h).1.1) b hb
  have cut : ∃ s, s ≤ (front a.rows).length ∧
      ∀ j : Fin (front a.rows).length, j.val < s ↔ sk (atRank a j) := by
    rcases c.1 with ⟨_,rfl⟩|⟨_,⟨l,_,_,rfl⟩|⟨_,_,rfl⟩|⟨_,rfl⟩⟩
    · exact ⟨0,Nat.zero_le _,fun _ => by simp⟩
    · obtain ⟨i,e⟩ := covers a v l
      refine ⟨i.val,Nat.le_of_lt i.isLt,fun j => ?_⟩
      change j.val < i.val ↔ idx (atRank a j) < idx v
      rw [← e,nm,nm,ordered]
    · exact ⟨_,le_rfl,fun j => iff_true_intro j.isLt⟩
    · exact ⟨_,le_rfl,fun j => iff_true_intro j.isLt⟩
  obtain ⟨s,hs,cut⟩ := cut
  have skip := expand (fun x => live E P x ∧ sk x) (fun _ h => h.1) (skipBits s) (by
    intro j
    rw [skipBits,BitVec.getLsbD_cast,BitVec.getLsbD_ofBoolListLE,List.getD_eq_getElem?_getD,
      List.getElem?_ofFn,dif_pos (show j.val < 8 by omega)]
    change decide (j.val < s) = true ↔ _
    rw [decide_eq_true_iff,cut,and_iff_right (active a j)])
  have small : f ≤ 3 := by have := c.2.2.1; omega
  by_cases h : known E P v
  · have lt : idx v < a.rows.length := by rw [labelsOK ⟨v,h⟩]; exact Fin.isLt _
    refine ⟨idx v,b,s,lt.le,bd,hs,small,?_⟩
    simp only [decode,record,tg,skip,if_pos h,if_neg (Nat.ne_of_lt lt)]
  · refine ⟨a.rows.length,b,s,le_rfl,bd,hs,small,?_⟩
    simp only [decode,record,tg,skip,if_neg h,if_true]
end Byte64

namespace Byte64
set_option maxRecDepth 8192
def sparse := (Codec64.parse [0,0,1,0,0,1]).rows
example : (decode sparse 2 2 1 1).targets = 32 := by decide
example : (decode sparse 2 2 1 1).skip = 4 := by decide
example : (decode sparse 2 2 1 1).targets ≠ 2 := by decide
example : (decode sparse 6 0 2 3).extra = 1 := by decide
example : (decode [] 0 0 0 3).targets = 0 := by decide
end Byte64
