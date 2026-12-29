import Batch006
import Batch007
import Batch012
import Batch016
import Batch022
import Batch027
import Batch033
import Batch038
import Batch042
import Batch045
import Batch075
import Batch083
import Batch115
import Batch119
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch134
import Batch135
import Batch149
import Batch152
import Batch167
import Batch171
import Batch173
import Batch180
import Batch184
import Batch235
import Batch241
import Batch243
import Batch245
import Batch248
import Batch250
import Batch252
import Batch253
import Batch267
import Batch271
import Batch306
import Batch307
import Batch309
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf1x18
def keys : List Nat := [18763262827321295947, 609059073186026947659, 1199354883544732599371, 2379946504262143902795, 3560538124979555206219, 4741129745696966509643, 5921721366414377813067, 7102312987131789116491, 8282904607849200419915, 18908229194305902150731, 21269412435740724757579, 37797695125784483005515, 38387990936143188657227, 38978286746501894308939, 40158878367219305612363, 41339469987936716915787, 42520061608654128219211, 43700653229371539522635, 44881244850088950826059, 46061836470806362129483, 56687161057263063860299, 59048344298697886467147, 75576626988741644715083, 76166922799100350366795, 76757218609459056018507, 80298993471611289928779, 81479585092328701232203, 151134490714655968134219, 152315082335373379437643, 153495673956090790741067, 154676265576808202044491, 155856857197525613347915, 157037448818243024651339, 158218040438960435954763, 159398632059677847258187, 170023956646134548989003, 172385139887569371595851, 226692354440570291553355, 227872946061287702856779, 231414720923439936767051, 232595312544157348070475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 180 (v := 18763262827321295947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 122 (v := 609059073186026947659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 87 (v := 1199354883544732599371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 161 (v := 2379946504262143902795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 175 (v := 3560538124979555206219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 51 (v := 4741129745696966509643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 151 (v := 5921721366414377813067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 172 (v := 7102312987131789116491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 187 (v := 8282904607849200419915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 7 (v := 18908229194305902150731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 175 (v := 21269412435740724757579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 79 (v := 37797695125784483005515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 81 (v := 38387990936143188657227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 117 (v := 38978286746501894308939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 150 (v := 40158878367219305612363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 161 (v := 41339469987936716915787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 115 (v := 42520061608654128219211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 63 (v := 43700653229371539522635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 50 (v := 44881244850088950826059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 79 (v := 46061836470806362129483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 90 (v := 56687161057263063860299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 82 (v := 59048344298697886467147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 105 (v := 75576626988741644715083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 76 (v := 76166922799100350366795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 86 (v := 76757218609459056018507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 171 (v := 80298993471611289928779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 65 (v := 81479585092328701232203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 59 (v := 151134490714655968134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 18 (v := 152315082335373379437643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 110 (v := 153495673956090790741067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 71 (v := 154676265576808202044491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 90 (v := 155856857197525613347915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 127 (v := 157037448818243024651339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 15 (v := 158218040438960435954763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 24 (v := 159398632059677847258187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 65 (v := 170023956646134548989003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 39 (v := 172385139887569371595851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 182 (v := 226692354440570291553355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 5 (v := 227872946061287702856779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 39 (v := 231414720923439936767051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 1 (v := 232595312544157348070475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (128, [(6, 7)]), (144, [(6, 7)]), (160, [(6, 7)]), (176, [(6, 7)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (264, [(11, 12)]), (296, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (640, [(6, 7)]), (656, [(6, 7)]), (672, [(6, 7)]), (688, [(6, 7)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (776, [(11, 12)]), (808, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1048, [(11, 12)]), (1152, [(6, 7)]), (1168, [(6, 7)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(6, 7)]), (2192, [(6, 7)]), (2208, [(6, 7)]), (2224, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3216, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3280, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 18763262827321295947 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18763262827321295947) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18763262827321295947 keys moves eq walked)
end CedarLeaf1x18
namespace CedarLeaf1x19
def keys : List Nat := [19051493203473007691, 1199643113920884311115, 2380234734638295614539, 4741417976073118221387, 7102601217507940828235, 18908517424682053862475, 21269700666116876469323, 37797983356160634717259, 38978574976878046020683, 40159166597595457324107, 42520349839030279930955, 44881533080465102537803, 56687449287639215572043, 59048632529074038178891, 75576915219117796426827, 76757506839835207730251, 80299281701987441640523, 151134778945032119845963, 153495962186466942452811, 155857145427901765059659, 158218328669336587666507, 170024244876510700700747, 172385428117945523307595, 226692642670946443265099, 231415009153816088478795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 2 (v := 19051493203473007691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 101 (v := 1199643113920884311115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 175 (v := 2380234734638295614539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 63 (v := 4741417976073118221387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 184 (v := 7102601217507940828235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 18 (v := 18908517424682053862475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 183 (v := 21269700666116876469323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 90 (v := 37797983356160634717259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 128 (v := 38978574976878046020683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 157 (v := 40159166597595457324107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 125 (v := 42520349839030279930955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 55 (v := 44881533080465102537803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 96 (v := 56687449287639215572043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 85 (v := 59048632529074038178891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 118 (v := 75576915219117796426827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 94 (v := 76757506839835207730251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 183 (v := 80299281701987441640523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 73 (v := 151134778945032119845963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 124 (v := 153495962186466942452811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 102 (v := 155857145427901765059659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 27 (v := 158218328669336587666507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 76 (v := 170024244876510700700747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 46 (v := 172385428117945523307595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 1 (v := 226692642670946443265099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 49 (v := 231415009153816088478795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(6, 7)]), (144, [(11, 12)]), (160, [(6, 7)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (208, [(11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (240, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (592, [(11, 12)]), (624, [(11, 12)]), (640, [(6, 7)]), (656, [(11, 12)]), (672, [(6, 7)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (720, [(11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (752, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (992, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1152, [(6, 7)]), (1168, [(11, 12)]), (1216, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (1232, [(11, 12)]), (2176, [(6, 7)]), (2208, [(6, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2272, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2400, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(6, 7)]), (2464, [(6, 7)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2528, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (3200, [(6, 7)]), (3264, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19051493203473007691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19051493203473007691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19051493203473007691 keys moves eq walked)
end CedarLeaf1x19
