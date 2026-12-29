import CedarBlock2x10
import CedarBlock2x14
import CedarBlock2x18
import CedarBlock2x2
import CedarBlock2x23
import CedarBlock2x28
import CedarBlock2x35
import CedarBlock2x37
import CedarBlock2x6
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot2
def keys : List Nat := [1436513598899275, 289666889750611019, 577897265902322763, 1154358018205746251, 1730818770509169739, 2307279522812593227, 2883740275116016715, 3460201027419440203, 4036661779722863691, 4613122532026287179, 4901352908177998923, 5766044036633134155, 9224808550453675083, 9513038926605386827, 9801269302757098571, 10377730055060522059, 10954190807363945547, 11530651559667369035, 12107112311970792523, 12683573064274216011, 13260033816577639499, 18448180587308450891, 19024641339611874379, 20754023596522144843, 21330484348825568331, 36894924661018002507, 37471385413321425995, 39200767670231696459, 39777228422535119947, 41506610679445390411, 46118296697872778315, 46694757450176201803, 48424139707086472267, 49000600459389895755, 55341668734727554123, 55918129487030977611, 57647511743941248075, 58223972496244671563]
def moves : PivotRows.Table := [(24, [(10, 11)]), (40, [(0, 3), (1, 3), (2, 9), (3, 10), (4, 6), (5, 11), (6, 11), (7, 10), (8, 9), (9, 11)]), (56, [(10, 11)]), (168, [(10, 11)]), (192, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (10, 11)]), (224, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (10, 11)]), (280, [(10, 11)]), (296, [(10, 11)]), (312, [(10, 11)]), (384, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (392, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (416, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (424, [(10, 11)]), (448, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (480, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (10, 11)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 11), (6, 7), (7, 8), (8, 9), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 1436513598899275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1436513598899275) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1436513598899275 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf2x0.sound H peak he
  · exact CedarLeaf2x1.sound H peak he
  · exact CedarLeaf2x2.sound H peak he
  · exact CedarLeaf2x3.sound H peak he
  · exact CedarLeaf2x4.sound H peak he
  · exact CedarLeaf2x5.sound H peak he
  · exact CedarLeaf2x6.sound H peak he
  · exact CedarLeaf2x7.sound H peak he
  · exact CedarLeaf2x8.sound H peak he
  · exact CedarLeaf2x9.sound H peak he
  · exact CedarLeaf2x10.sound H peak he
  · exact CedarLeaf2x11.sound H peak he
  · exact CedarLeaf2x12.sound H peak he
  · exact CedarLeaf2x13.sound H peak he
  · exact CedarLeaf2x14.sound H peak he
  · exact CedarLeaf2x15.sound H peak he
  · exact CedarLeaf2x16.sound H peak he
  · exact CedarLeaf2x17.sound H peak he
  · exact CedarLeaf2x18.sound H peak he
  · exact CedarLeaf2x19.sound H peak he
  · exact CedarLeaf2x20.sound H peak he
  · exact CedarLeaf2x21.sound H peak he
  · exact CedarLeaf2x22.sound H peak he
  · exact CedarLeaf2x23.sound H peak he
  · exact CedarLeaf2x24.sound H peak he
  · exact CedarLeaf2x25.sound H peak he
  · exact CedarLeaf2x26.sound H peak he
  · exact CedarLeaf2x27.sound H peak he
  · exact CedarLeaf2x28.sound H peak he
  · exact CedarLeaf2x29.sound H peak he
  · exact CedarLeaf2x30.sound H peak he
  · exact CedarLeaf2x31.sound H peak he
  · exact CedarLeaf2x32.sound H peak he
  · exact CedarLeaf2x33.sound H peak he
  · exact CedarLeaf2x34.sound H peak he
  · exact CedarLeaf2x35.sound H peak he
  · exact CedarLeaf2x36.sound H peak he
  · exact CedarLeaf2x37.sound H peak he
end CedarRoot2
