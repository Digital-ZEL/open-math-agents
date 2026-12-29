import Batch005
import Batch006
import Batch015
import Batch022
import Batch027
import Batch032
import Batch033
import Batch038
import Batch042
import Batch045
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch074
import Batch083
import Batch096
import Batch103
import Batch114
import Batch120
import Batch123
import Batch125
import Batch129
import Batch132
import Batch133
import Batch135
import Batch138
import Batch141
import Batch143
import Batch144
import Batch145
import Batch146
import Batch147
import Batch166
import Batch175
import Batch180
import Batch185
import Batch197
import Batch201
import Batch213
import Batch214
import Batch217
import Batch219
import Batch220
import Batch234
import Batch240
import Batch248
import Batch256
import Batch258
import Batch285
import Batch291
import Batch305
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x17
def keys : List Nat := [12975592635568948299, 1193567213352980251723, 2374158834070391555147, 3554750454787802858571, 4735342075505214161995, 5915933696222625465419, 7096525316940036768843, 8277116937657448072267, 9457708558374859375691, 10638300179092270679115, 11818891799809681982539, 12999483420527093285963, 14180075041244504589387, 15360666661961915892811, 16541258282679327196235, 17721849903396738499659, 18902441524114149803083, 21263624765548972409931, 28347174489853440230475, 30708357731288262837323, 37791907455592730657867, 38972499076310141961291, 40153090697027553264715, 41333682317744964568139, 42514273938462375871563, 43694865559179787174987, 44875457179897198478411, 46056048800614609781835, 47236640421332021085259, 48417232042049432388683, 49597823662766843692107, 50778415283484254995531, 51959006904201666298955, 53139598524919077602379, 54320190145636488905803, 75570839318549892367435, 77932022559984714974283, 80293205801419537581131, 82654389042854360187979, 94460305250028473222219, 96821488491463295829067, 113349771181507054077003, 115710954422941876683851, 118072137664376699290699, 120433320905811521897547, 151128703044464215786571, 152309294665181627089995, 160573436010203506213963, 161754027630920917517387, 226686566770378539205707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 120 (v := 12975592635568948299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 186 (v := 1193567213352980251723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 34 (v := 2374158834070391555147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 120 (v := 3554750454787802858571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 131 (v := 4735342075505214161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 102 (v := 5915933696222625465419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 97 (v := 7096525316940036768843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 158 (v := 8277116937657448072267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 62 (v := 9457708558374859375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 157 (v := 10638300179092270679115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 100 (v := 11818891799809681982539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 67 (v := 12999483420527093285963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 173 (v := 14180075041244504589387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 47 (v := 15360666661961915892811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 191 (v := 16541258282679327196235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 55 (v := 17721849903396738499659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 109 (v := 18902441524114149803083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 121 (v := 21263624765548972409931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 155 (v := 28347174489853440230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 10 (v := 30708357731288262837323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 64 (v := 37791907455592730657867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 96 (v := 38972499076310141961291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 61 (v := 40153090697027553264715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 149 (v := 41333682317744964568139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 22 (v := 42514273938462375871563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 51 (v := 43694865559179787174987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 191 (v := 44875457179897198478411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 70 (v := 46056048800614609781835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 54 (v := 47236640421332021085259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 90 (v := 48417232042049432388683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 25 (v := 49597823662766843692107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 99 (v := 50778415283484254995531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 131 (v := 51959006904201666298955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 131 (v := 53139598524919077602379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 66 (v := 54320190145636488905803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 94 (v := 75570839318549892367435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 129 (v := 77932022559984714974283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 84 (v := 80293205801419537581131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 120 (v := 82654389042854360187979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 81 (v := 94460305250028473222219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 104 (v := 96821488491463295829067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 150 (v := 113349771181507054077003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 28 (v := 115710954422941876683851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 33 (v := 118072137664376699290699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 117 (v := 120433320905811521897547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 20 (v := 151128703044464215786571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 174 (v := 152309294665181627089995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 54 (v := 160573436010203506213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 160 (v := 161754027630920917517387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 185 (v := 226686566770378539205707) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (88, [(11, 12)]), (104, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (120, [(11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (296, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (320, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (328, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (352, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (360, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (448, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1032, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1064, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1096, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1128, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1288, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1320, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1344, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (1352, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (10, 12)]), (1376, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (1384, [(11, 12)]), (2560, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 6), (5, 12), (6, 11), (7, 9), (9, 12), (10, 11), (11, 12)]), (2576, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 6), (5, 12), (6, 11), (7, 9), (9, 12), (10, 11), (11, 12)]), (2688, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 6), (5, 12), (6, 11), (7, 9), (9, 12), (10, 11), (11, 12)]), (2704, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 6), (5, 12), (6, 11), (7, 9), (9, 12), (10, 11), (11, 12)]), (3584, [(0, 11), (1, 3), (2, 5), (3, 8), (4, 6), (5, 12), (6, 11), (7, 9), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 12975592635568948299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12975592635568948299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12975592635568948299 keys moves eq walked)
end BirchLeaf4x17
namespace BirchLeaf4x18
def keys : List Nat := [13840283764024083531, 9458573249503314510923, 37792772146721185793099, 47237505112460476220491, 113350635872635509212235, 151129567735592670921803, 188908499598549832631371, 264466363324464156050507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 149 (v := 13840283764024083531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 83 (v := 9458573249503314510923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 87 (v := 37792772146721185793099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 71 (v := 47237505112460476220491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 171 (v := 113350635872635509212235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 44 (v := 151129567735592670921803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 53 (v := 188908499598549832631371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 129 (v := 264466363324464156050507) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(256, [(3, 4), (7, 8), (9, 10)]), (384, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 8), (8, 11), (9, 10), (10, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1280, [(3, 4), (7, 8), (9, 10)]), (3072, [(3, 4), (7, 8), (9, 10)])]
theorem walked : RowMask.check 13840283764024083531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13840283764024083531) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13840283764024083531 keys moves eq walked)
end BirchLeaf4x18
namespace BirchLeaf4x19
def keys : List Nat := [14993205268630930507, 2376176446703453537355, 4737359688138276144203, 9459726171007921357899, 11820909412442743964747, 14182092653877566571595, 37793925068225792640075, 40155108309660615246923, 42516291551095437853771, 47238658033965083067467, 49599841275399905674315, 51961024516834728281163, 113351788794140116059211, 115712972035574938666059, 118074155277009761272907, 151130720657097277768779, 155853087139966922982475, 188909652520054439478347, 193632019002924084692043, 264467516245968762897483, 269189882728838408111179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 20 (v := 14993205268630930507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 82 (v := 2376176446703453537355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 171 (v := 4737359688138276144203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 121 (v := 9459726171007921357899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 133 (v := 11820909412442743964747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 188 (v := 14182092653877566571595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 146 (v := 37793925068225792640075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 93 (v := 40155108309660615246923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 54 (v := 42516291551095437853771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 109 (v := 47238658033965083067467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 48 (v := 49599841275399905674315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 141 (v := 51961024516834728281163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 17 (v := 113351788794140116059211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 35 (v := 115712972035574938666059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 56 (v := 118074155277009761272907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 106 (v := 151130720657097277768779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 42 (v := 155853087139966922982475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 109 (v := 188909652520054439478347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 82 (v := 193632019002924084692043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 157 (v := 264467516245968762897483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 15 (v := 269189882728838408111179) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (288, [(3, 4), (7, 8), (9, 10)]), (320, [(3, 4), (7, 8), (9, 10)]), (352, [(11, 12)]), (384, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 8), (8, 11), (9, 10), (10, 12)]), (416, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 8), (8, 11), (9, 10), (10, 12)]), (448, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (7, 8), (8, 11), (9, 10), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (736, [(11, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1056, [(3, 4), (7, 8), (9, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1120, [(11, 12)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1312, [(3, 4), (7, 8), (9, 10)]), (1344, [(3, 4), (7, 8), (9, 10)]), (1376, [(11, 12)]), (1632, [(11, 12)]), (3072, [(3, 4), (7, 8), (9, 10)]), (3136, [(3, 4), (7, 8), (9, 10)])]
theorem walked : RowMask.check 14993205268630930507 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14993205268630930507) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14993205268630930507 keys moves eq walked)
end BirchLeaf4x19
namespace BirchLeaf4x20
def keys : List Nat := [16146126773237777483, 4738512609642882991179, 37795077989730399487051, 42517444472600044700747, 113352941715644722906187, 118075308198514368119883, 151131873578601884615755, 188910805441559046325323, 264468669167473369744459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 63 (v := 16146126773237777483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 15 (v := 4738512609642882991179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 184 (v := 37795077989730399487051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 84 (v := 42517444472600044700747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 41 (v := 113352941715644722906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 73 (v := 118075308198514368119883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 147 (v := 151131873578601884615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 143 (v := 188910805441559046325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 175 (v := 264468669167473369744459) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (192, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (256, [(3, 4), (7, 8), (9, 10)]), (320, [(3, 4), (7, 8), (9, 10)]), (384, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (448, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (640, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (9, 11), (11, 12)]), (704, [(0, 7), (2, 3), (3, 11), (4, 10), (5, 12), (6, 7), (8, 11), (9, 10), (10, 12)]), (1024, [(3, 4), (7, 8), (9, 10)]), (1088, [(3, 4), (7, 8), (9, 10)]), (1280, [(3, 4), (7, 8), (9, 10)]), (1344, [(3, 4), (7, 8), (9, 10)]), (3072, [(3, 4), (7, 8), (9, 10)])]
theorem walked : RowMask.check 16146126773237777483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 16146126773237777483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 16146126773237777483 keys moves eq walked)
end BirchLeaf4x20
