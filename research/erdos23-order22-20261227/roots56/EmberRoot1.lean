import EmberBlock1x10
import EmberBlock1x13
import EmberBlock1x17
import EmberBlock1x2
import EmberBlock1x21
import EmberBlock1x26
import EmberBlock1x30
import EmberBlock1x33
import EmberBlock1x35
import EmberBlock1x39
import EmberBlock1x4
import EmberBlock1x42
import EmberBlock1x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot1
def keys : List Nat := [10292805922915403, 298523182074627147, 586753558226338891, 874983934378050635, 1739675062833185867, 2316135815136609355, 2892596567440032843, 4045518072046879819, 4621978824350303307, 4910209200502015051, 5198439576653726795, 5486669952805438539, 6351361081260573771, 6927821833563997259, 7504282585867420747, 8657204090474267723, 9233664842777691211, 9810125595081114699, 10963047099687961675, 11539507851991385163, 12115968604294808651, 13268890108901655627, 13845350861205079115, 14421811613508502603, 15574733118115349579, 16151193870418773067, 16727654622722196555, 17880576127329043531, 18457036879632467019, 18745267255784178763, 20762879888846160971, 23068722898059854923, 23356953274211566667, 37480241705645442123, 37768472081797153867, 39786084714859136075, 42091927724072830027, 42380158100224541771, 55350525027051570251, 55638755403203281995, 57656368036265264203, 59962211045478958155, 60250441421630669899]
def moves : PivotRows.Table := [(32, [(4, 5), (9, 10)]), (40, [(4, 5), (9, 10)]), (56, [(2, 3), (7, 8), (9, 11), (10, 11)]), (96, [(4, 5), (9, 10)]), (160, [(4, 5), (9, 10)]), (168, [(4, 5), (9, 10)]), (184, [(2, 3), (7, 8), (9, 11), (10, 11)]), (224, [(4, 5), (9, 10)]), (288, [(4, 5), (9, 10)]), (352, [(4, 5), (9, 10)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(4, 5), (9, 10)]), (608, [(4, 5), (9, 10)]), (672, [(4, 5), (9, 10)]), (680, [(4, 5), (9, 10)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1088, [(4, 5), (9, 10)]), (1152, [(4, 5), (9, 10)]), (1160, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : BandStep.check 11 10292805922915403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 10292805922915403) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 10292805922915403 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf1x0.sound H peak he
  · exact EmberLeaf1x1.sound H peak he
  · exact EmberLeaf1x2.sound H peak he
  · exact EmberLeaf1x3.sound H peak he
  · exact EmberLeaf1x4.sound H peak he
  · exact EmberLeaf1x5.sound H peak he
  · exact EmberLeaf1x6.sound H peak he
  · exact EmberLeaf1x7.sound H peak he
  · exact EmberLeaf1x8.sound H peak he
  · exact EmberLeaf1x9.sound H peak he
  · exact EmberLeaf1x10.sound H peak he
  · exact EmberLeaf1x11.sound H peak he
  · exact EmberLeaf1x12.sound H peak he
  · exact EmberLeaf1x13.sound H peak he
  · exact EmberLeaf1x14.sound H peak he
  · exact EmberLeaf1x15.sound H peak he
  · exact EmberLeaf1x16.sound H peak he
  · exact EmberLeaf1x17.sound H peak he
  · exact EmberLeaf1x18.sound H peak he
  · exact EmberLeaf1x19.sound H peak he
  · exact EmberLeaf1x20.sound H peak he
  · exact EmberLeaf1x21.sound H peak he
  · exact EmberLeaf1x22.sound H peak he
  · exact EmberLeaf1x23.sound H peak he
  · exact EmberLeaf1x24.sound H peak he
  · exact EmberLeaf1x25.sound H peak he
  · exact EmberLeaf1x26.sound H peak he
  · exact EmberLeaf1x27.sound H peak he
  · exact EmberLeaf1x28.sound H peak he
  · exact EmberLeaf1x29.sound H peak he
  · exact EmberLeaf1x30.sound H peak he
  · exact EmberLeaf1x31.sound H peak he
  · exact EmberLeaf1x32.sound H peak he
  · exact EmberLeaf1x33.sound H peak he
  · exact EmberLeaf1x34.sound H peak he
  · exact EmberLeaf1x35.sound H peak he
  · exact EmberLeaf1x36.sound H peak he
  · exact EmberLeaf1x37.sound H peak he
  · exact EmberLeaf1x38.sound H peak he
  · exact EmberLeaf1x39.sound H peak he
  · exact EmberLeaf1x40.sound H peak he
  · exact EmberLeaf1x41.sound H peak he
  · exact EmberLeaf1x42.sound H peak he
end EmberRoot1
