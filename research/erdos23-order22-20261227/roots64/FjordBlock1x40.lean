import Batch010
import Batch011
import Batch013
import Batch017
import Batch025
import Batch028
import Batch035
import Batch039
import Batch044
import Batch046
import Batch053
import Batch056
import Batch061
import Batch062
import Batch066
import Batch067
import Batch069
import Batch070
import Batch099
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch118
import Batch119
import Batch125
import Batch131
import Batch135
import Batch140
import Batch144
import Batch146
import Batch147
import Batch158
import Batch159
import Batch161
import Batch170
import Batch174
import Batch182
import Batch184
import Batch190
import Batch191
import Batch194
import Batch208
import Batch210
import Batch216
import Batch220
import Batch222
import Batch224
import Batch227
import Batch228
import Batch239
import Batch241
import Batch244
import Batch245
import Batch249
import Batch250
import Batch253
import Batch258
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch277
import Batch278
import Batch279
import Batch280
import Batch287
import Batch289
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf1x38
def keys : List Nat := [53612188485973738571, 1234203809203385041995, 2414795429920796345419, 4775978671355618952267, 5956570292073030255691, 7137161912790441559115, 9498345154225264165963, 10678936774942675469387, 11859528395660086772811, 14220711637094909379659, 15401303257812320683083, 16581894878529731986507, 28387811085703845020747, 29568402706421256324171, 30748994327138667627595, 33110177568573490234443, 34290769189290901537867, 35471360810008312841291, 37832544051443135448139, 40193727292877958054987, 42554910534312780661835, 44916093775747603268683, 47277277017182425875531, 49638460258617248482379, 51999643500052071089227, 54360826741486893696075, 66166742948661006730315, 68527926190095829337163, 70889109431530651944011, 75611475914400297157707, 76792067535117708461131, 80333842397269942371403, 81514434017987353674827, 85056208880139587585099, 86236800500856998888523, 89778575363009232798795, 90959166983726644102219, 103945674811618168439883, 105126266432335579743307, 108668041294487813653579, 113390407777357458867275, 118112774260227104080971, 122835140743096749294667, 127557507225966394508363, 141724606674575330149451, 151169339640314620576843, 153530522881749443183691, 188948271503271782286411, 191309454744706604893259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 183 (v := 53612188485973738571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 171 (v := 1234203809203385041995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 17 (v := 2414795429920796345419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 165 (v := 4775978671355618952267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 111 (v := 5956570292073030255691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 59 (v := 7137161912790441559115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 140 (v := 9498345154225264165963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 153 (v := 10678936774942675469387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 79 (v := 11859528395660086772811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 73 (v := 14220711637094909379659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 125 (v := 15401303257812320683083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 147 (v := 16581894878529731986507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 99 (v := 28387811085703845020747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 68 (v := 29568402706421256324171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 59 (v := 30748994327138667627595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 77 (v := 33110177568573490234443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 39 (v := 34290769189290901537867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 85 (v := 35471360810008312841291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 72 (v := 37832544051443135448139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 27 (v := 40193727292877958054987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 72 (v := 42554910534312780661835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 0 (v := 44916093775747603268683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 152 (v := 47277277017182425875531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 66 (v := 49638460258617248482379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 100 (v := 51999643500052071089227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 155 (v := 54360826741486893696075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 35 (v := 66166742948661006730315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 145 (v := 68527926190095829337163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 53 (v := 70889109431530651944011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 150 (v := 75611475914400297157707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 52 (v := 76792067535117708461131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 182 (v := 80333842397269942371403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 143 (v := 81514434017987353674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 53 (v := 85056208880139587585099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 104 (v := 86236800500856998888523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 65 (v := 89778575363009232798795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 119 (v := 90959166983726644102219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 23 (v := 103945674811618168439883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 141 (v := 105126266432335579743307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 107 (v := 108668041294487813653579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 9 (v := 113390407777357458867275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 41 (v := 118112774260227104080971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 187 (v := 122835140743096749294667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 67 (v := 127557507225966394508363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 97 (v := 141724606674575330149451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 19 (v := 151169339640314620576843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 111 (v := 153530522881749443183691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 62 (v := 188948271503271782286411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 44 (v := 191309454744706604893259) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : RowMask.check 53612188485973738571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 53612188485973738571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 53612188485973738571 keys moves eq walked)
end FjordLeaf1x38
namespace FjordLeaf1x39
def keys : List Nat := [55341570742884009035, 37834273433700045718603, 113392137159614369137739, 151171069022571530847307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 191 (v := 55341570742884009035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 77 (v := 37834273433700045718603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 13 (v := 113392137159614369137739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 27 (v := 151171069022571530847307) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := [(1024, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 55341570742884009035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341570742884009035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341570742884009035 keys moves eq walked)
end FjordLeaf1x39
namespace FjordLeaf1x40
def keys : List Nat := [55629801119035720779, 645925611477741372491, 1236221421836447024203, 3597404663271269631051, 4777996283988680934475, 5958587904706092237899, 8319771146140914844747, 9500362766858326148171, 10680954387575737451595, 13042137629010560058443, 14222729249727971361867, 15403320870445382665291, 17764504111880205272139, 28389828698336907002955, 29570420319054318306379, 31931603560489140913227, 33112195181206552216651, 34292786801923963520075, 36653970043358786126923, 37834561664076197430347, 38424857474434903082059, 42556928146945842644043, 47279294629815487857739, 52001661112685133071435, 66168760561294068712523, 70891127044163713926219, 76794085147750770443339, 81516451630620415657035, 86238818113490060870731, 90961184596359706084427, 105128284044968641725515, 109850650527838286939211, 113392425389990520849483, 113982721200349226501195, 118114791872860166063179, 122837158355729811276875, 127559524838599456490571, 141726624287208392131659, 146448990770078037345355, 151171357252947682559051, 152351948873665093862475, 154713132115099916469323, 155893723735817327772747, 157074315356534739076171, 159435498597969561683019, 160616090218686972986443, 161796681839404384289867, 164157865080839206896715, 165338456701556618200139, 166519048322274029503563, 168880231563708852110411, 179505556150165553841227, 180686147770882965144651, 183047331012317787751499, 184227922633035199054923, 185408514253752610358347, 187769697495187432965195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 29 (v := 55629801119035720779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 12 (v := 645925611477741372491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 175 (v := 1236221421836447024203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 107 (v := 3597404663271269631051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 168 (v := 4777996283988680934475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 114 (v := 5958587904706092237899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 67 (v := 8319771146140914844747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 145 (v := 9500362766858326148171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 157 (v := 10680954387575737451595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 166 (v := 13042137629010560058443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 76 (v := 14222729249727971361867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 128 (v := 15403320870445382665291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 94 (v := 17764504111880205272139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 104 (v := 28389828698336907002955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 72 (v := 29570420319054318306379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 41 (v := 31931603560489140913227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 80 (v := 33112195181206552216651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 42 (v := 34292786801923963520075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 164 (v := 36653970043358786126923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 96 (v := 37834561664076197430347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 136 (v := 38424857474434903082059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 75 (v := 42556928146945842644043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 157 (v := 47279294629815487857739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 102 (v := 52001661112685133071435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 39 (v := 66168760561294068712523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 55 (v := 70891127044163713926219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 55 (v := 76794085147750770443339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 146 (v := 81516451630620415657035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 107 (v := 86238818113490060870731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 121 (v := 90961184596359706084427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 144 (v := 105128284044968641725515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 145 (v := 109850650527838286939211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 22 (v := 113392425389990520849483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 107 (v := 113982721200349226501195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 44 (v := 118114791872860166063179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 191 (v := 122837158355729811276875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 69 (v := 127559524838599456490571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 100 (v := 141726624287208392131659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 120 (v := 146448990770078037345355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 57 (v := 151171357252947682559051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 85 (v := 152351948873665093862475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 108 (v := 154713132115099916469323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 136 (v := 155893723735817327772747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 165 (v := 157074315356534739076171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 44 (v := 159435498597969561683019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 40 (v := 160616090218686972986443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 17 (v := 161796681839404384289867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 34 (v := 164157865080839206896715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 175 (v := 165338456701556618200139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 53 (v := 166519048322274029503563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 29 (v := 168880231563708852110411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 190 (v := 179505556150165553841227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 92 (v := 180686147770882965144651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 103 (v := 183047331012317787751499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 77 (v := 184227922633035199054923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 99 (v := 185408514253752610358347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 167 (v := 187769697495187432965195) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (32, [(4, 5), (9, 10)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (96, [(4, 5), (9, 10)]), (104, [(11, 12)]), (120, [(11, 12)]), (160, [(4, 5), (9, 10)]), (224, [(4, 5), (9, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (416, [(4, 5), (9, 10)]), (480, [(4, 5), (9, 10)]), (544, [(4, 5), (9, 10)]), (552, [(11, 12)]), (584, [(11, 12)]), (608, [(4, 5), (9, 10)]), (616, [(11, 12)]), (672, [(4, 5), (9, 10)]), (736, [(4, 5), (9, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (928, [(4, 5), (9, 10)]), (992, [(4, 5), (9, 10)]), (1024, [(4, 5), (9, 10)]), (1032, [(4, 5), (9, 10)]), (1048, [(11, 12)]), (1088, [(4, 5), (9, 10)]), (1096, [(11, 12)]), (1112, [(11, 12)]), (1152, [(4, 5), (9, 10)]), (1216, [(4, 5), (9, 10)]), (1280, [(7, 8)]), (1296, [(7, 8)]), (1344, [(7, 8)]), (1360, [(7, 8)]), (1408, [(4, 5), (9, 10)]), (1472, [(4, 5), (9, 10)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2080, [(4, 5), (9, 10)]), (2144, [(4, 5), (9, 10)]), (2208, [(4, 5), (9, 10)]), (2272, [(4, 5), (9, 10)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2464, [(4, 5), (9, 10)]), (2528, [(4, 5), (9, 10)])]
theorem walked : RowMask.check 55629801119035720779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55629801119035720779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55629801119035720779 keys moves eq walked)
end FjordLeaf1x40
