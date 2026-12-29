import CedarBlock0x10
import CedarBlock0x13
import CedarBlock0x19
import CedarBlock0x2
import CedarBlock0x23
import CedarBlock0x27
import CedarBlock0x31
import CedarBlock0x35
import CedarBlock0x5
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot0
def keys : List Nat := [10293905435067467, 298524281586779211, 586754657738490955, 1163215410041914443, 1451445786193626187, 1739676162345337931, 2316136914648761419, 3469058419255608395, 4621979923862455371, 4910210300014167115, 5198440676165878859, 5774901428469302347, 6063131804621014091, 6351362180772725835, 9233665942289843275, 9810126694593266763, 10386587446896690251, 10963048199200113739, 13845351960717231179, 14421812713020654667, 14998273465324078155, 15574734217627501643, 18457037979144619083, 18745268355296330827, 19033498731448042571, 20762880988358313035, 23068723997572006987, 23356954373723718731, 23645184749875430475, 55350526126563722315, 55638756502715434059, 55926986878867145803, 57656369135777416267, 59962212144991110219, 60250442521142821963, 60538672897294533707]
def moves : PivotRows.Table := [(24, [(2, 3), (7, 8), (9, 11), (10, 11)]), (56, [(2, 3), (7, 8), (9, 11), (10, 11)]), (152, [(2, 3), (7, 8), (9, 11), (10, 11)]), (184, [(2, 3), (7, 8), (9, 11), (10, 11)]), (192, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (224, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (320, [(0, 6), (5, 11), (9, 11), (10, 11)]), (352, [(0, 6), (5, 11), (9, 11), (10, 11)]), (448, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (480, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (536, [(2, 3), (7, 8), (9, 11), (10, 11)]), (664, [(2, 3), (7, 8), (9, 11), (10, 11)]), (704, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(9, 10)]), (1168, [(9, 10)]), (1176, [(9, 10)]), (1216, [(9, 10)]), (1560, [(2, 3), (7, 8), (9, 11), (10, 11)]), (1688, [(2, 3), (7, 8), (9, 11), (10, 11)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 11), (7, 11), (8, 9), (9, 10), (10, 11)])]
theorem walked : BandStep.check 11 10293905435067467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 10293905435067467) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 10293905435067467 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf0x0.sound H peak he
  · exact CedarLeaf0x1.sound H peak he
  · exact CedarLeaf0x2.sound H peak he
  · exact CedarLeaf0x3.sound H peak he
  · exact CedarLeaf0x4.sound H peak he
  · exact CedarLeaf0x5.sound H peak he
  · exact CedarLeaf0x6.sound H peak he
  · exact CedarLeaf0x7.sound H peak he
  · exact CedarLeaf0x8.sound H peak he
  · exact CedarLeaf0x9.sound H peak he
  · exact CedarLeaf0x10.sound H peak he
  · exact CedarLeaf0x11.sound H peak he
  · exact CedarLeaf0x12.sound H peak he
  · exact CedarLeaf0x13.sound H peak he
  · exact CedarLeaf0x14.sound H peak he
  · exact CedarLeaf0x15.sound H peak he
  · exact CedarLeaf0x16.sound H peak he
  · exact CedarLeaf0x17.sound H peak he
  · exact CedarLeaf0x18.sound H peak he
  · exact CedarLeaf0x19.sound H peak he
  · exact CedarLeaf0x20.sound H peak he
  · exact CedarLeaf0x21.sound H peak he
  · exact CedarLeaf0x22.sound H peak he
  · exact CedarLeaf0x23.sound H peak he
  · exact CedarLeaf0x24.sound H peak he
  · exact CedarLeaf0x25.sound H peak he
  · exact CedarLeaf0x26.sound H peak he
  · exact CedarLeaf0x27.sound H peak he
  · exact CedarLeaf0x28.sound H peak he
  · exact CedarLeaf0x29.sound H peak he
  · exact CedarLeaf0x30.sound H peak he
  · exact CedarLeaf0x31.sound H peak he
  · exact CedarLeaf0x32.sound H peak he
  · exact CedarLeaf0x33.sound H peak he
  · exact CedarLeaf0x34.sound H peak he
  · exact CedarLeaf0x35.sound H peak he
end CedarRoot0
