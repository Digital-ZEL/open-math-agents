import DeltaBlock4x11
import DeltaBlock4x15
import DeltaBlock4x2
import DeltaBlock4x22
import DeltaBlock4x26
import DeltaBlock4x30
import DeltaBlock4x34
import DeltaBlock4x38
import DeltaBlock4x40
import DeltaBlock4x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot4
def keys : List Nat := [302917094409291, 576763669397832779, 1153224421701256267, 1729685174004679755, 2306145926308103243, 3459067430914950219, 4611988935521797195, 5188449687825220683, 5764910440128644171, 6341371192432067659, 9223674953949185099, 9800135706252608587, 10376596458556032075, 10953057210859455563, 13835360972376573003, 14411821724679996491, 14988282476983419979, 15564743229286843467, 18447046990803960907, 20752890000017654859, 23058733009231348811, 36893791064513512523, 37470251816816936011, 38046712569120359499, 38623173321423782987, 39199634073727206475, 40352555578334053451, 41505477082940900427, 42081937835244323915, 42658398587547747403, 43234859339851170891, 46117163101368288331, 46693623853671711819, 47270084605975135307, 47846545358278558795, 50728849119795676235, 51305309872099099723, 51881770624402523211, 52458231376705946699, 55340535138223064139, 59952221156650452043]
def moves : PivotRows.Table := [(192, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (224, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (320, [(0, 6), (5, 11), (9, 11), (10, 11)]), (352, [(0, 6), (5, 11), (9, 11), (10, 11)]), (448, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (480, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (704, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1216, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1248, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1344, [(0, 6), (5, 11), (9, 11), (10, 11)]), (1376, [(0, 6), (5, 11), (9, 11), (10, 11)]), (1472, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1504, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1600, [(0, 6), (5, 11)]), (1728, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 302917094409291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 302917094409291) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 302917094409291 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf4x0.sound H peak he
  · exact DeltaLeaf4x1.sound H peak he
  · exact DeltaLeaf4x2.sound H peak he
  · exact DeltaLeaf4x3.sound H peak he
  · exact DeltaLeaf4x4.sound H peak he
  · exact DeltaLeaf4x5.sound H peak he
  · exact DeltaLeaf4x6.sound H peak he
  · exact DeltaLeaf4x7.sound H peak he
  · exact DeltaLeaf4x8.sound H peak he
  · exact DeltaLeaf4x9.sound H peak he
  · exact DeltaLeaf4x10.sound H peak he
  · exact DeltaLeaf4x11.sound H peak he
  · exact DeltaLeaf4x12.sound H peak he
  · exact DeltaLeaf4x13.sound H peak he
  · exact DeltaLeaf4x14.sound H peak he
  · exact DeltaLeaf4x15.sound H peak he
  · exact DeltaLeaf4x16.sound H peak he
  · exact DeltaLeaf4x17.sound H peak he
  · exact DeltaLeaf4x18.sound H peak he
  · exact DeltaLeaf4x19.sound H peak he
  · exact DeltaLeaf4x20.sound H peak he
  · exact DeltaLeaf4x21.sound H peak he
  · exact DeltaLeaf4x22.sound H peak he
  · exact DeltaLeaf4x23.sound H peak he
  · exact DeltaLeaf4x24.sound H peak he
  · exact DeltaLeaf4x25.sound H peak he
  · exact DeltaLeaf4x26.sound H peak he
  · exact DeltaLeaf4x27.sound H peak he
  · exact DeltaLeaf4x28.sound H peak he
  · exact DeltaLeaf4x29.sound H peak he
  · exact DeltaLeaf4x30.sound H peak he
  · exact DeltaLeaf4x31.sound H peak he
  · exact DeltaLeaf4x32.sound H peak he
  · exact DeltaLeaf4x33.sound H peak he
  · exact DeltaLeaf4x34.sound H peak he
  · exact DeltaLeaf4x35.sound H peak he
  · exact DeltaLeaf4x36.sound H peak he
  · exact DeltaLeaf4x37.sound H peak he
  · exact DeltaLeaf4x38.sound H peak he
  · exact DeltaLeaf4x39.sound H peak he
  · exact DeltaLeaf4x40.sound H peak he
end DeltaRoot4
