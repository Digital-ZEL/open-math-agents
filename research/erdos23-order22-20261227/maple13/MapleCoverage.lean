import MapleUnion
import United64
namespace MapleCoverage
set_option maxHeartbeats 200000000
set_option maxRecDepth 120000
def covered := MapleUnion.excluded ++ FjordRoots.roots.map LiveBranch.unpack

theorem valid : ∀ P ∈ covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
    PrefixTree.slice H 11 = P → TwoTrees.Row13 H := by
  intro P mem H peak eq
  rcases List.mem_append.mp mem with old|fresh
  · exact (MapleUnion.exclusions.2.2.2 P old ⟨H,peak,eq⟩).elim
  exact Fjord22.valid P (List.mem_append.mpr (Or.inr fresh)) H peak eq

theorem coverage :
    covered.length = 3823 ∧ covered.Nodup ∧
    (∀ P ∈ covered, ∀ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 →
      PrefixTree.slice H 11 = P → TwoTrees.Row13 H) := by
  refine ⟨?_,?_,valid⟩
  · rw [covered,List.length_append,List.length_map,MapleUnion.exclusions.2.1,FjordRoots.size.1]
  · have bound : FjordRoots.roots.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    have eq : FjordRoots.roots.map LiveBranch.unpack = FjordRoots.roots.map Joint.unpack :=
      List.map_congr_left fun x hx => PrefixUnion.same x (of_decide_eq_true (List.all_eq_true.mp bound x hx))
    rw [covered,eq,MapleUnion.excluded,← List.map_append]
    refine Joint.distinct (xs := MapleUnion.masks ++ FjordRoots.roots) ?_ (by decide +kernel)
    apply List.nodup_append.mpr
    refine ⟨MapleUnion.unique,FjordRoots.size.2,?_⟩
    have sep : MapleUnion.masks.all (fun m => !(FjordRoots.roots.contains m)) = true := by decide +kernel
    intro x hx y hy h
    subst y
    have n := List.all_eq_true.mp sep x hx
    simp at n
    exact n hy
end MapleCoverage
