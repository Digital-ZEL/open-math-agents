import CedarRoot0
import CedarRoot1
import CedarRoot2
import CedarRoot3
import CedarRoot4
import CedarRoot5
import CedarRoot6
import CedarRoot7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarNew
def roots : List Nat := [10293905435067467, 28288377460032587, 1436513598899275, 4813113774244939, 865867064083531, 775571801932875, 14928623971009611, 14937415802618955]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarRoot0.sound H peak he
  · exact CedarRoot1.sound H peak he
  · exact CedarRoot2.sound H peak he
  · exact CedarRoot3.sound H peak he
  · exact CedarRoot4.sound H peak he
  · exact CedarRoot5.sound H peak he
  · exact CedarRoot6.sound H peak he
  · exact CedarRoot7.sound H peak he
end CedarNew
