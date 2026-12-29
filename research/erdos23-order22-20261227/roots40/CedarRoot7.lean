import CedarBlock7x12
import CedarBlock7x16
import CedarBlock7x20
import CedarBlock7x25
import CedarBlock7x3
import CedarBlock7x34
import CedarBlock7x38
import CedarBlock7x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarRoot7
def keys : List Nat := [14937415802618955, 303167791954330699, 591398168106042443, 1167858920409465931, 1456089296561177675, 1744319672712889419, 2320780425016312907, 2897241177319736395, 3473701929623159883, 4050162681926583371, 4626623434230006859, 4914853810381718603, 5779544938836853835, 6067775314988565579, 9238309452657394763, 9526539828809106507, 9814770204960818251, 10391230957264241739, 10679461333415953483, 10967691709567665227, 11544152461871088715, 12120613214174512203, 12697073966477935691, 13273534718781359179, 13849995471084782667, 14138225847236494411, 15002916975691629643, 18461681489512170571, 19614602994119017547, 20767524498725864523, 21920446003332711499, 23073367507939558475, 24226289012546405451, 36908425563221722187, 37484886315525145675, 39214268572435416139, 39790729324738839627, 55355169636931273803, 57661012646144967755]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (192, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (224, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (280, [(10, 11)]), (312, [(10, 11)]), (424, [(0, 3), (1, 10), (2, 11), (4, 9), (5, 6), (7, 8), (9, 10), (10, 11)]), (448, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (480, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (704, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (736, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)])]
theorem walked : BandStep.check 11 14937415802618955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14937415802618955) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14937415802618955 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact CedarLeaf7x0.sound H peak he
  · exact CedarLeaf7x1.sound H peak he
  · exact CedarLeaf7x2.sound H peak he
  · exact CedarLeaf7x3.sound H peak he
  · exact CedarLeaf7x4.sound H peak he
  · exact CedarLeaf7x5.sound H peak he
  · exact CedarLeaf7x6.sound H peak he
  · exact CedarLeaf7x7.sound H peak he
  · exact CedarLeaf7x8.sound H peak he
  · exact CedarLeaf7x9.sound H peak he
  · exact CedarLeaf7x10.sound H peak he
  · exact CedarLeaf7x11.sound H peak he
  · exact CedarLeaf7x12.sound H peak he
  · exact CedarLeaf7x13.sound H peak he
  · exact CedarLeaf7x14.sound H peak he
  · exact CedarLeaf7x15.sound H peak he
  · exact CedarLeaf7x16.sound H peak he
  · exact CedarLeaf7x17.sound H peak he
  · exact CedarLeaf7x18.sound H peak he
  · exact CedarLeaf7x19.sound H peak he
  · exact CedarLeaf7x20.sound H peak he
  · exact CedarLeaf7x21.sound H peak he
  · exact CedarLeaf7x22.sound H peak he
  · exact CedarLeaf7x23.sound H peak he
  · exact CedarLeaf7x24.sound H peak he
  · exact CedarLeaf7x25.sound H peak he
  · exact CedarLeaf7x26.sound H peak he
  · exact CedarLeaf7x27.sound H peak he
  · exact CedarLeaf7x28.sound H peak he
  · exact CedarLeaf7x29.sound H peak he
  · exact CedarLeaf7x30.sound H peak he
  · exact CedarLeaf7x31.sound H peak he
  · exact CedarLeaf7x32.sound H peak he
  · exact CedarLeaf7x33.sound H peak he
  · exact CedarLeaf7x34.sound H peak he
  · exact CedarLeaf7x35.sound H peak he
  · exact CedarLeaf7x36.sound H peak he
  · exact CedarLeaf7x37.sound H peak he
  · exact CedarLeaf7x38.sound H peak he
end CedarRoot7
