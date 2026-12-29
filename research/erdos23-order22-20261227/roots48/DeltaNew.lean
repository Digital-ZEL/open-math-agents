import DeltaRoot0
import DeltaRoot1
import DeltaRoot2
import DeltaRoot3
import DeltaRoot4
import DeltaRoot5
import DeltaRoot6
import DeltaRoot7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaNew
def roots : List Nat := [5932416644875339, 300718072202315, 14919824690316363, 4797720611456075, 302917094409291, 872464100295755, 28992061681108043, 21675088822699083]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaRoot0.sound H peak he
  · exact DeltaRoot1.sound H peak he
  · exact DeltaRoot2.sound H peak he
  · exact DeltaRoot3.sound H peak he
  · exact DeltaRoot4.sound H peak he
  · exact DeltaRoot5.sound H peak he
  · exact DeltaRoot6.sound H peak he
  · exact DeltaRoot7.sound H peak he
end DeltaNew
