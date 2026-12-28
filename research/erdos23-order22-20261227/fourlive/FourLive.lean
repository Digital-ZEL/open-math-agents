import RootLive0
import RootLive1
import RootLive2
import RootLive3
import LiveBranch
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace FourLive
def roots : List Nat := [14103439438971979, 7060549389203531, 19993851230230603, 5096240184230987]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact RootLive0.sound H peak he
  · exact RootLive1.sound H peak he
  · exact RootLive2.sound H peak he
  · exact RootLive3.sound H peak he
end FourLive
