import BandRoot0
import BandRoot1
import BandRoot2
import BandRoot3
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandFour
def roots : List Nat := [13822512052241483, 3379778077885515, 5369466725532747, 27446151544505419]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact BandRoot0.sound H peak he
  · exact BandRoot1.sound H peak he
  · exact BandRoot2.sound H peak he
  · exact BandRoot3.sound H peak he
end BandFour
