import FjordRoot0
import FjordRoot1
import FjordRoot2
import FjordRoot3
import FjordRoot4
import FjordRoot5
import FjordRoot6
import FjordRoot7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordNew
def roots : List Nat := [23380294975816779, 1338521755354187, 1479259243709515, 1971840452953163, 1285606668174411, 19985139484361803, 1760734220420171, 354465324500043]
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (v : Nat) (h : v ∈ roots) (he : PrefixTree.slice H 11 = LiveBranch.unpack v) : LiveBranch.Valid H := by
  unfold roots at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordRoot0.sound H peak he
  · exact FjordRoot1.sound H peak he
  · exact FjordRoot2.sound H peak he
  · exact FjordRoot3.sound H peak he
  · exact FjordRoot4.sound H peak he
  · exact FjordRoot5.sound H peak he
  · exact FjordRoot6.sound H peak he
  · exact FjordRoot7.sound H peak he
end FjordNew
