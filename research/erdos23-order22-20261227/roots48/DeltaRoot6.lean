import DeltaBlock6x13
import DeltaBlock6x16
import DeltaBlock6x19
import DeltaBlock6x2
import DeltaBlock6x25
import DeltaBlock6x28
import DeltaBlock6x31
import DeltaBlock6x37
import DeltaBlock6x41
import DeltaBlock6x46
import DeltaBlock6x5
import DeltaBlock6x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot6
def keys : List Nat := [28992061681108043, 317222437832819787, 605452813984531531, 893683190136243275, 1181913566287955019, 1470143942439666763, 1758374318591378507, 2046604694743090251, 4640678080108495947, 5217138832411919435, 5793599584715342923, 6370060337018766411, 9252364098535883851, 9540594474687595595, 9828824850839307339, 10117055226991019083, 10405285603142730827, 10693515979294442571, 10981746355446154315, 11269976731597866059, 13864050116963271755, 14440510869266695243, 15016971621570118731, 15593432373873542219, 18475736135390659659, 18763966511542371403, 19052196887694083147, 19340427263845794891, 19628657639997506635, 19916888016149218379, 20205118392300930123, 20493348768452641867, 23087422153818047563, 23663882906121471051, 24240343658424894539, 24816804410728318027, 27699108172245435467, 27987338548397147211, 28275568924548858955, 28563799300700570699, 28852029676852282443, 29140260053003994187, 29428490429155705931, 32310794190672823371, 32887254942976246859, 33463715695279670347, 34040176447583093835]
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (824, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)])]
theorem walked : BandStep.check 11 28992061681108043 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 28992061681108043) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 28992061681108043 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf6x0.sound H peak he
  · exact DeltaLeaf6x1.sound H peak he
  · exact DeltaLeaf6x2.sound H peak he
  · exact DeltaLeaf6x3.sound H peak he
  · exact DeltaLeaf6x4.sound H peak he
  · exact DeltaLeaf6x5.sound H peak he
  · exact DeltaLeaf6x6.sound H peak he
  · exact DeltaLeaf6x7.sound H peak he
  · exact DeltaLeaf6x8.sound H peak he
  · exact DeltaLeaf6x9.sound H peak he
  · exact DeltaLeaf6x10.sound H peak he
  · exact DeltaLeaf6x11.sound H peak he
  · exact DeltaLeaf6x12.sound H peak he
  · exact DeltaLeaf6x13.sound H peak he
  · exact DeltaLeaf6x14.sound H peak he
  · exact DeltaLeaf6x15.sound H peak he
  · exact DeltaLeaf6x16.sound H peak he
  · exact DeltaLeaf6x17.sound H peak he
  · exact DeltaLeaf6x18.sound H peak he
  · exact DeltaLeaf6x19.sound H peak he
  · exact DeltaLeaf6x20.sound H peak he
  · exact DeltaLeaf6x21.sound H peak he
  · exact DeltaLeaf6x22.sound H peak he
  · exact DeltaLeaf6x23.sound H peak he
  · exact DeltaLeaf6x24.sound H peak he
  · exact DeltaLeaf6x25.sound H peak he
  · exact DeltaLeaf6x26.sound H peak he
  · exact DeltaLeaf6x27.sound H peak he
  · exact DeltaLeaf6x28.sound H peak he
  · exact DeltaLeaf6x29.sound H peak he
  · exact DeltaLeaf6x30.sound H peak he
  · exact DeltaLeaf6x31.sound H peak he
  · exact DeltaLeaf6x32.sound H peak he
  · exact DeltaLeaf6x33.sound H peak he
  · exact DeltaLeaf6x34.sound H peak he
  · exact DeltaLeaf6x35.sound H peak he
  · exact DeltaLeaf6x36.sound H peak he
  · exact DeltaLeaf6x37.sound H peak he
  · exact DeltaLeaf6x38.sound H peak he
  · exact DeltaLeaf6x39.sound H peak he
  · exact DeltaLeaf6x40.sound H peak he
  · exact DeltaLeaf6x41.sound H peak he
  · exact DeltaLeaf6x42.sound H peak he
  · exact DeltaLeaf6x43.sound H peak he
  · exact DeltaLeaf6x44.sound H peak he
  · exact DeltaLeaf6x45.sound H peak he
  · exact DeltaLeaf6x46.sound H peak he
end DeltaRoot6
