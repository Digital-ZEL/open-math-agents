import BirchRoot0
import BirchRoot1
import BirchRoot2
import BirchRoot3
import BirchRoot4
import BirchRoot5
import BirchRoot6
import BirchRoot7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchNew
def roots : List Nat := [1057600802161739, 10442613376091211, 5360670564877387, 23944342293906507, 5225708741919819, 13804923087422539, 14937416876360779, 23944342326936651]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchRoot0.sound H peak he
  · exact BirchRoot1.sound H peak he
  · exact BirchRoot2.sound H peak he
  · exact BirchRoot3.sound H peak he
  · exact BirchRoot4.sound H peak he
  · exact BirchRoot5.sound H peak he
  · exact BirchRoot6.sound H peak he
  · exact BirchRoot7.sound H peak he
end BirchNew
