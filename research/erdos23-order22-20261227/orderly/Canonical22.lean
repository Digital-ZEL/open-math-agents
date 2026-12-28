import Orderly
import BothLists
/-! The two coverage arguments are discharged for canonical inputs.
A certificate may still use any convenient relabeling, including a historical key. -/
namespace Canonical22
open Orderly BaseCut

def Single13 (H : Matrix 13) := Routed13.Checked (fun K => K = H)
def Single14 (H : Matrix 14) := Routed14.Checked Core14.Extra.table (fun K => K = H)

def Verify {n : ℕ} (a : ℕ) (single : Matrix n → Prop) : Prop :=
  ∀ H, Domain H a → ∃ p, single (act H p)

theorem reach {n a : ℕ} {D : Matrix n → Prop} (v : Verify a D)
    (H : Matrix n) (h : Input H a) : ∃ p, D (act H p) := by
  obtain ⟨p,hp⟩ := covers H h
  obtain ⟨q,hq⟩ := v _ hp
  exact ⟨q.trans p,hq⟩

theorem remaining (small : Verify 8 Single13) (large : Verify 7 Single14)
    (reg : CutSeven27.Regular) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact BothLists.remaining (D := Single14) (E := Single13)
    (reach large) (fun H h => h H rfl) (reach small) (fun H h => h H rfl) reg
end Canonical22
