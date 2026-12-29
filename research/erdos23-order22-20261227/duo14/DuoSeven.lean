import Duo
import Crown
/-! Seven depth-twelve examples where the degree of one column is decisive. -/
namespace DuoSeven
open PrefixTree
set_option maxHeartbeats 500000000
set_option maxRecDepth 120000
def unpack (m : Nat) : Edges 14 :=
  Finset.univ.filter fun e => e.1.val < 12 ∧ e.2 < e.1 ∧
    m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
def masks : List Nat := [9223940486522341515,9224503436475762827,9224508936206684299,9225634836113526923,9225637035119872139,9226187338533701771,9230129639630964875]
def pick (E : Edges 14) : Finset (Fin 14) := if Duo.reject 0 7 36 12 E {9} then {9} else {10}
def test (m : Nat) : Bool :=
  let E := unpack m
  Duo.reject 0 7 36 12 E (pick E) && !Duo.reject 0 7 36 12 E ∅ &&
    !Crown.reject 0 7 36 12 E
theorem checked : masks.all test = true := by decide +kernel
theorem exclusions :
    (masks.map unpack).length = 7 ∧ (masks.map unpack).Nodup ∧
    ∀ E ∈ masks.map unpack, ¬ ∃ H : BaseCut.Matrix 14,
      RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 12 = E := by
  refine ⟨rfl,by decide +kernel,?_⟩
  intro E he
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp he
  have ok := List.all_eq_true.mp checked m hm
  exact Duo.exclude 0 rfl 12 _ (pick _) (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1
end DuoSeven
