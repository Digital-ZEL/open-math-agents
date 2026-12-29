import DeltaBlock1x14
import DeltaBlock1x21
import DeltaBlock1x26
import DeltaBlock1x31
import DeltaBlock1x38
import DeltaBlock1x39
import DeltaBlock1x4
import DeltaBlock1x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot1
def keys : List Nat := [300718072202315, 576761470375625803, 1153222222679049291, 1729682974982472779, 4611986736499590219, 5188447488803013707, 5764908241106437195, 6341368993409860683, 9223672754926978123, 9800133507230401611, 10376594259533825099, 10953055011837248587, 13835358773354366027, 14411819525657789515, 14988280277961213003, 15564741030264636491, 18447044791781753931, 19599966296388600907, 23058730810209141835, 24211652314815988811, 36893788865491305547, 37470249617794729035, 38046710370098152523, 38623171122401576011, 41505474883918693451, 42081935636222116939, 42658396388525540427, 43234857140828963915, 46117160902346081355, 46693621654649504843, 47270082406952928331, 47846543159256351819, 50728846920773469259, 51305307673076892747, 51881768425380316235, 52458229177683739723, 55340532939200857163, 56493454443807704139, 59952218957628245067, 61105140462235092043]
def moves : PivotRows.Table := []
theorem walked : BandStep.check 11 300718072202315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 300718072202315) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 300718072202315 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf1x0.sound H peak he
  · exact DeltaLeaf1x1.sound H peak he
  · exact DeltaLeaf1x2.sound H peak he
  · exact DeltaLeaf1x3.sound H peak he
  · exact DeltaLeaf1x4.sound H peak he
  · exact DeltaLeaf1x5.sound H peak he
  · exact DeltaLeaf1x6.sound H peak he
  · exact DeltaLeaf1x7.sound H peak he
  · exact DeltaLeaf1x8.sound H peak he
  · exact DeltaLeaf1x9.sound H peak he
  · exact DeltaLeaf1x10.sound H peak he
  · exact DeltaLeaf1x11.sound H peak he
  · exact DeltaLeaf1x12.sound H peak he
  · exact DeltaLeaf1x13.sound H peak he
  · exact DeltaLeaf1x14.sound H peak he
  · exact DeltaLeaf1x15.sound H peak he
  · exact DeltaLeaf1x16.sound H peak he
  · exact DeltaLeaf1x17.sound H peak he
  · exact DeltaLeaf1x18.sound H peak he
  · exact DeltaLeaf1x19.sound H peak he
  · exact DeltaLeaf1x20.sound H peak he
  · exact DeltaLeaf1x21.sound H peak he
  · exact DeltaLeaf1x22.sound H peak he
  · exact DeltaLeaf1x23.sound H peak he
  · exact DeltaLeaf1x24.sound H peak he
  · exact DeltaLeaf1x25.sound H peak he
  · exact DeltaLeaf1x26.sound H peak he
  · exact DeltaLeaf1x27.sound H peak he
  · exact DeltaLeaf1x28.sound H peak he
  · exact DeltaLeaf1x29.sound H peak he
  · exact DeltaLeaf1x30.sound H peak he
  · exact DeltaLeaf1x31.sound H peak he
  · exact DeltaLeaf1x32.sound H peak he
  · exact DeltaLeaf1x33.sound H peak he
  · exact DeltaLeaf1x34.sound H peak he
  · exact DeltaLeaf1x35.sound H peak he
  · exact DeltaLeaf1x36.sound H peak he
  · exact DeltaLeaf1x37.sound H peak he
  · exact DeltaLeaf1x38.sound H peak he
  · exact DeltaLeaf1x39.sound H peak he
end DeltaRoot1
