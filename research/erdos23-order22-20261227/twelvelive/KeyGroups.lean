import BandStep
/-! Equal terminal masks must have the same low 66 bits. -/
namespace KeyGroups
abbrev Group := Nat × List Nat
def fits (g : Group) : Bool :=
  !g.2.isEmpty && decide g.2.Nodup &&
    g.2.all (fun m => m % 2^66 == g.1 && decide (m < 2^78))

theorem distinct (groups : List Group) (unique : (groups.map Prod.fst).Nodup)
    (ok : groups.all fits = true) : (groups.flatMap Prod.snd).Nodup := by
  have part (g : Group) (h : g ∈ groups) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok g h)
  have key (g : Group) (h : g ∈ groups) (v : Nat) (hv : v ∈ g.2) : v % 2^66 = g.1 :=
    eq_of_beq (Bool.and_eq_true_iff.mp (List.all_eq_true.mp (part g h).2 v hv)).1
  refine List.nodup_flatMap.mpr ⟨fun g h => of_decide_eq_true
    (Bool.and_eq_true_iff.mp (part g h).1).2,?_⟩
  unfold List.Nodup at unique
  apply (List.pairwise_map.mp unique).imp_of_mem
  intro a b ha hb ne
  apply List.disjoint_iff_ne.mpr
  rintro v hv _ hw rfl
  exact ne ((key a ha v hv).symm.trans (key b hb v hw))
end KeyGroups
