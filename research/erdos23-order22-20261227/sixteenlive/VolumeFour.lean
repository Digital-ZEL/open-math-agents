import SixteenRoot0
import SixteenRoot1
import SixteenRoot2
import SixteenRoot3
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace VolumeFour
def roots : List Nat := [4814213319427147, 293064992556107, 14939615899616331, 5930226211554379]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact SixteenRoot0.sound H peak he
  · exact SixteenRoot1.sound H peak he
  · exact SixteenRoot2.sound H peak he
  · exact SixteenRoot3.sound H peak he
end VolumeFour
