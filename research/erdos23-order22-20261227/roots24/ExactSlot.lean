import BandStep
/-! Reuse a verified row only after checking its exact mask. -/
namespace ExactSlot
abbrev Rows := List (Nat × Core13.Row)
def known (v : Nat) := ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
    PrefixTree.slice H 13 = LiveBranch.unpack v → LiveBranch.Valid H

theorem entry {rows : Rows} (ok : rows.all Aligned.valid = true) (i : Nat)
    {v : Nat} (eq : (rows[i]?).map Prod.fst = some v) : known v := by
  intro H peak same
  refine LiveBranch.finish peak rows ok ⟨v,?_,same⟩
  rw [← List.getElem?_map] at eq
  exact List.mem_of_getElem? eq

def covered (keys : List Nat) := ∀ v ∈ keys, known v
theorem add {k : Nat} {ks : List Nat} (a : known k) (b : covered ks) : covered (k::ks) := by
  intro v h
  rcases List.mem_cons.mp h with rfl | t
  · exact a
  · exact b _ t

theorem empty : covered [] := by simp [covered]
theorem finish {H : BaseCut.Matrix 13} (peak : RangeTree.Peak H 8 36 54)
    {keys : List Nat} (ok : covered keys)
    (hit : ∃ v ∈ keys, PrefixTree.slice H 13 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  obtain ⟨v,h,e⟩ := hit
  exact ok v h H peak e
end ExactSlot
