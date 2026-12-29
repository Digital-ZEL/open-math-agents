import EmberRoot0
import EmberRoot1
import EmberRoot2
import EmberRoot3
import EmberRoot4
import EmberRoot5
import EmberRoot6
import EmberRoot7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberNew
def roots : List Nat := [23943249257759819, 10292805922915403, 23382493999072331, 14919827877987403, 9169105039328331, 18859241691448395, 23925519632761931, 19985139450807371]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberRoot0.sound H peak he
  · exact EmberRoot1.sound H peak he
  · exact EmberRoot2.sound H peak he
  · exact EmberRoot3.sound H peak he
  · exact EmberRoot4.sound H peak he
  · exact EmberRoot5.sound H peak he
  · exact EmberRoot6.sound H peak he
  · exact EmberRoot7.sound H peak he
end EmberNew
