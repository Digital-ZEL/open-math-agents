import Batch007
import Batch016
import Batch023
import Batch028
import Batch051
import Batch056
import Batch060
import Batch062
import Batch075
import Batch080
import Batch084
import Batch086
import Batch097
import Batch100
import Batch103
import Batch105
import Batch115
import Batch120
import Batch124
import Batch125
import Batch139
import Batch141
import Batch143
import Batch144
import Batch149
import Batch151
import Batch152
import Batch153
import Batch157
import Batch158
import Batch159
import Batch235
import Batch241
import Batch256
import Batch258
import Batch267
import Batch270
import Batch277
import Batch278
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x29
def keys : List Nat := [19916888016149218379, 1200508508733560521803, 2381100129450971825227, 3561691750168383128651, 9464649853755439645771, 10645241474472850949195, 11825833095190262252619, 13006424715907673556043, 18909382819494730073163, 20089974440212141376587, 21270566060929552680011, 22451157681646963983435, 28354115785234020500555, 29534707405951431803979, 30715299026668843107403, 31895890647386254410827, 37798848750973310927947, 38979440371690722231371, 40160031992408133534795, 41340623613125544838219, 47243581716712601355339, 48424173337430012658763, 49604764958147423962187, 50785356578864835265611, 56688314682451891782731, 57868906303169303086155, 59049497923886714389579, 60230089544604125693003, 66133047648191182210123, 67313639268908593513547, 68494230889626004816971, 151135644339844796056651, 152316235960562207360075, 160580377305584086484043, 161760968926301497787467, 170025110271323376911435, 171205701892040788214859, 179469843237062667338827, 180650434857780078642251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 48 (v := 19916888016149218379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 120 (v := 1200508508733560521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 29 (v := 2381100129450971825227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 2 (v := 3561691750168383128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 45 (v := 9464649853755439645771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 39 (v := 10645241474472850949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 12 (v := 11825833095190262252619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 113 (v := 13006424715907673556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 53 (v := 18909382819494730073163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 85 (v := 20089974440212141376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 5 (v := 21270566060929552680011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 12 (v := 22451157681646963983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 101 (v := 28354115785234020500555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 183 (v := 29534707405951431803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 92 (v := 30715299026668843107403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 3 (v := 31895890647386254410827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 129 (v := 37798848750973310927947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 140 (v := 38979440371690722231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 0 (v := 40160031992408133534795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 170 (v := 41340623613125544838219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 17 (v := 47243581716712601355339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 106 (v := 48424173337430012658763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 102 (v := 49604764958147423962187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 106 (v := 50785356578864835265611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 111 (v := 56688314682451891782731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 76 (v := 57868906303169303086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 92 (v := 59049497923886714389579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 1 (v := 60230089544604125693003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 56 (v := 66133047648191182210123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 92 (v := 67313639268908593513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 77 (v := 68494230889626004816971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 118 (v := 151135644339844796056651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 33 (v := 152316235960562207360075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 129 (v := 160580377305584086484043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 184 (v := 161760968926301497787467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 111 (v := 170025110271323376911435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 37 (v := 171205701892040788214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 20 (v := 179469843237062667338827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 75 (v := 180650434857780078642251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 19916888016149218379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19916888016149218379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19916888016149218379 keys moves eq walked)
end DeltaLeaf6x29
namespace DeltaLeaf6x30
def keys : List Nat := [20205118392300930123, 1200796739109712233547, 2381388359827123536971, 3561979980544534840395, 9464938084131591357515, 10645529704849002660939, 11826121325566413964363, 18909671049870881784907, 20090262670588293088331, 21270854291305704391755, 28354404015610172212299, 29534995636327583515723, 30715587257044994819147, 37799136981349462639691, 38979728602066873943115, 40160320222784285246539, 41340911843501696549963, 47243869947088753067083, 48424461567806164370507, 49605053188523575673931, 56688602912828043494475, 57869194533545454797899, 59049786154262866101323, 66133335878567333921867, 67313927499284745225291, 68494519120002156528715, 151135932570220947768395, 160580665535960238195787, 170025398501699528623179, 179470131467438819050571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 55 (v := 20205118392300930123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 127 (v := 1200796739109712233547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 35 (v := 2381388359827123536971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 9 (v := 3561979980544534840395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 51 (v := 9464938084131591357515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 42 (v := 10645529704849002660939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 17 (v := 11826121325566413964363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 59 (v := 18909671049870881784907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 89 (v := 20090262670588293088331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 9 (v := 21270854291305704391755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 107 (v := 28354404015610172212299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 185 (v := 29534995636327583515723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 95 (v := 30715587257044994819147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 136 (v := 37799136981349462639691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 146 (v := 38979728602066873943115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 5 (v := 40160320222784285246539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 175 (v := 41340911843501696549963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 23 (v := 47243869947088753067083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 108 (v := 48424461567806164370507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 106 (v := 49605053188523575673931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 115 (v := 56688602912828043494475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 79 (v := 57869194533545454797899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 95 (v := 59049786154262866101323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 60 (v := 66133335878567333921867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 94 (v := 67313927499284745225291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 79 (v := 68494519120002156528715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 125 (v := 151135932570220947768395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 135 (v := 160580665535960238195787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 117 (v := 170025398501699528623179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 26 (v := 179470131467438819050571) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2496, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 20205118392300930123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20205118392300930123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20205118392300930123 keys moves eq walked)
end DeltaLeaf6x30
namespace DeltaLeaf6x31
def keys : List Nat := [20493348768452641867, 2381676590203275248715, 11826409555942565676107, 18909959280247033496651, 21271142521681856103499, 30715875487421146530891, 40160608453160436958283, 56688891143204195206219, 59050074384639017813067]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 58 (v := 20493348768452641867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 37 (v := 2381676590203275248715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 19 (v := 11826409555942565676107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 61 (v := 18909959280247033496651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 11 (v := 21271142521681856103499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 97 (v := 30715875487421146530891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 7 (v := 40160608453160436958283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 117 (v := 56688891143204195206219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 97 (v := 59050074384639017813067) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(16, [(0, 10), (1, 3), (2, 4), (3, 5), (4, 9), (5, 8), (6, 11), (7, 10), (8, 11), (9, 10), (10, 12)]), (48, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (128, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (144, [(0, 10), (1, 3), (2, 4), (3, 5), (4, 9), (5, 8), (6, 11), (7, 10), (8, 11), (9, 10), (10, 12)]), (176, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (272, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (8, 9)]), (304, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (400, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (8, 9)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (512, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (528, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (560, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (640, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (656, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (672, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (2048, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2304, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)]), (2368, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2432, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7), (8, 9)])]
theorem walked : RowMask.check 20493348768452641867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20493348768452641867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20493348768452641867 keys moves eq walked)
end DeltaLeaf6x31
