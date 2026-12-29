import TwelveRoot0
import TwelveRoot1
import TwelveRoot2
import TwelveRoot3
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace NextFour
def roots : List Nat := [23944350916871243, 12973141517173835, 5922525872063563, 10433817232213067]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact TwelveRoot0.sound H peak he
  · exact TwelveRoot1.sound H peak he
  · exact TwelveRoot2.sound H peak he
  · exact TwelveRoot3.sound H peak he
end NextFour
