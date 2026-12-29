import DeepBlock000
import DeepBlock001
import DeepBlock002
import DeepBlock003
import DeepBlock004
import DeepBlock005
import DeepBlock006
import DeepBlock007
import DeepBlock008
import DeepBlock009
import DeepBlock010
import DeepBlock011
import DeepBlock012
import DeepBlock013
import DeepBlock014
import DeepBlock015

namespace Deeper14
def masks := DeepBlock000.roots ++ DeepBlock001.roots ++ DeepBlock002.roots ++ DeepBlock003.roots ++ DeepBlock004.roots ++ DeepBlock005.roots ++ DeepBlock006.roots ++ DeepBlock007.roots ++ DeepBlock008.roots ++ DeepBlock009.roots ++ DeepBlock010.roots ++ DeepBlock011.roots ++ DeepBlock012.roots ++ DeepBlock013.roots ++ DeepBlock014.roots ++ DeepBlock015.roots
theorem reject (m : Nat) (h : m ∈ masks) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [masks,List.mem_append] at h
  rcases h with h|last
  case inr => exact DeepBlock015.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock014.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock013.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock012.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock011.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock010.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock009.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock008.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock007.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock006.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock005.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock004.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock003.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock002.exclude m last
  rcases h with h|last
  case inr => exact DeepBlock001.exclude m last
  exact DeepBlock000.exclude m h
end Deeper14
