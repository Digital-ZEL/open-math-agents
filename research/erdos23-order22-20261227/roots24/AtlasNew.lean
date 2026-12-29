import AtlasRoot0
import AtlasRoot1
import AtlasRoot2
import AtlasRoot3
import AtlasRoot4
import AtlasRoot5
import AtlasRoot6
import AtlasRoot7
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasNew
def roots : List Nat := [4796634555155531, 1708101544641611, 874663123551307, 27727633023173707, 7618793643902027, 9873066318824523, 9309021131965515, 9870867295568971]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasRoot0.sound H peak he
  · exact AtlasRoot1.sound H peak he
  · exact AtlasRoot2.sound H peak he
  · exact AtlasRoot3.sound H peak he
  · exact AtlasRoot4.sound H peak he
  · exact AtlasRoot5.sound H peak he
  · exact AtlasRoot6.sound H peak he
  · exact AtlasRoot7.sound H peak he
end AtlasNew
