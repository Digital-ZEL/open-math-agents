import DeltaBlock2x14
import DeltaBlock2x17
import DeltaBlock2x2
import DeltaBlock2x21
import DeltaBlock2x26
import DeltaBlock2x33
import DeltaBlock2x38
import DeltaBlock2x39
import DeltaBlock2x5
import DeltaBlock2x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaRoot2
def keys : List Nat := [14919824690316363, 303150200842028107, 591380576993739851, 1167841329297163339, 1456071705448875083, 1744302081600586827, 2320762833904010315, 2897223586207433803, 3473684338510857291, 4050145090814280779, 4626605843117704267, 4914836219269416011, 5779527347724551243, 6067757723876262987, 9238291861545092171, 9526522237696803915, 9814752613848515659, 10391213366151939147, 10679443742303650891, 10967674118455362635, 11544134870758786123, 12120595623062209611, 12697056375365633099, 13273517127669056587, 18461663898399867979, 19614585403006714955, 20767506907613561931, 21920428412220408907, 23073349916827255883, 24226271421434102859, 27685035935254643787, 28837957439861490763, 29990878944468337739, 31143800449075184715, 36908407972109419595, 37484868724412843083, 39214250981323113547, 39790711733626537035, 55355152045818971211, 57660995055032665163]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (192, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (224, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (280, [(10, 11)]), (312, [(10, 11)]), (384, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (392, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (416, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (424, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (448, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (480, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (704, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (736, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (9, 10), (10, 11)]), (896, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (928, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (960, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)]), (992, [(0, 7), (3, 4), (4, 10), (5, 11), (6, 7), (7, 8), (8, 10), (9, 11)])]
theorem walked : BandStep.check 11 14919824690316363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14919824690316363) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14919824690316363 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact DeltaLeaf2x0.sound H peak he
  · exact DeltaLeaf2x1.sound H peak he
  · exact DeltaLeaf2x2.sound H peak he
  · exact DeltaLeaf2x3.sound H peak he
  · exact DeltaLeaf2x4.sound H peak he
  · exact DeltaLeaf2x5.sound H peak he
  · exact DeltaLeaf2x6.sound H peak he
  · exact DeltaLeaf2x7.sound H peak he
  · exact DeltaLeaf2x8.sound H peak he
  · exact DeltaLeaf2x9.sound H peak he
  · exact DeltaLeaf2x10.sound H peak he
  · exact DeltaLeaf2x11.sound H peak he
  · exact DeltaLeaf2x12.sound H peak he
  · exact DeltaLeaf2x13.sound H peak he
  · exact DeltaLeaf2x14.sound H peak he
  · exact DeltaLeaf2x15.sound H peak he
  · exact DeltaLeaf2x16.sound H peak he
  · exact DeltaLeaf2x17.sound H peak he
  · exact DeltaLeaf2x18.sound H peak he
  · exact DeltaLeaf2x19.sound H peak he
  · exact DeltaLeaf2x20.sound H peak he
  · exact DeltaLeaf2x21.sound H peak he
  · exact DeltaLeaf2x22.sound H peak he
  · exact DeltaLeaf2x23.sound H peak he
  · exact DeltaLeaf2x24.sound H peak he
  · exact DeltaLeaf2x25.sound H peak he
  · exact DeltaLeaf2x26.sound H peak he
  · exact DeltaLeaf2x27.sound H peak he
  · exact DeltaLeaf2x28.sound H peak he
  · exact DeltaLeaf2x29.sound H peak he
  · exact DeltaLeaf2x30.sound H peak he
  · exact DeltaLeaf2x31.sound H peak he
  · exact DeltaLeaf2x32.sound H peak he
  · exact DeltaLeaf2x33.sound H peak he
  · exact DeltaLeaf2x34.sound H peak he
  · exact DeltaLeaf2x35.sound H peak he
  · exact DeltaLeaf2x36.sound H peak he
  · exact DeltaLeaf2x37.sound H peak he
  · exact DeltaLeaf2x38.sound H peak he
  · exact DeltaLeaf2x39.sound H peak he
end DeltaRoot2
