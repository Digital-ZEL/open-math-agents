import Batch005
import Batch006
import Batch015
import Batch022
import Batch032
import Batch038
import Batch042
import Batch050
import Batch059
import Batch074
import Batch080
import Batch083
import Batch088
import Batch096
import Batch102
import Batch103
import Batch114
import Batch123
import Batch128
import Batch129
import Batch133
import Batch166
import Batch173
import Batch180
import Batch184
import Batch197
import Batch203
import Batch233
import Batch234
import Batch243
import Batch248
import Batch256
import Batch260
import Batch284
import Batch285
import Batch288
import Batch291
import Batch305
import Batch306
import Batch312
import Group00
import Group02
import Group03
import Group04
import Group08
import Group09
import Group14
import Group17
import Group19
import Group20
import Group30
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf7x18
def keys : List Nat := [11553159388395406411, 4733919642258040620107, 9456286125127685833803, 18901019090866976261195, 28345752056606266688587, 37790485022345557115979, 42512851505215202329675, 75569416885302718825547, 80291783368172364039243, 94458882816781299680331, 151127280611217042244683, 160572013576956332672075, 188906212474174203954251, 226685144337131365663819]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 68 (v := 11553159388395406411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 94 (v := 4733919642258040620107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 16 (v := 9456286125127685833803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 76 (v := 18901019090866976261195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 126 (v := 28345752056606266688587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 18 (v := 37790485022345557115979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 182 (v := 42512851505215202329675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 49 (v := 75569416885302718825547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 52 (v := 80291783368172364039243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 56 (v := 94458882816781299680331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 162 (v := 151127280611217042244683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 8 (v := 160572013576956332672075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 181 (v := 188906212474174203954251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 140 (v := 226685144337131365663819) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(11, 12)]), (1344, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 11553159388395406411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11553159388395406411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11553159388395406411 keys moves eq walked)
end BirchLeaf7x18
namespace BirchLeaf7x19
def keys : List Nat := [12129620140698829899, 1192721240858110133323, 2373312861575521436747, 4734496103010344043595, 5915087723727755347019, 7095679344445166650443, 9456862585879989257291, 11818045827314811864139, 18901595551619279684683, 20082187172336690988107, 21262778793054102291531, 28346328517358570112075, 30707511758793392718923, 37791061483097860539467, 40152244724532683146315, 42513427965967505753163, 44874611207402328360011, 75569993346055022249035, 76750584966772433552459, 80292359828924667462731, 81472951449642078766155, 94459459277533603103819, 151127857071969345668171, 153489040313404168275019, 160572590037708636095563, 162933773279143458702411, 188906788934926507377739, 191267972176361329984587, 226685720797883669087307]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 91 (v := 12129620140698829899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 183 (v := 1192721240858110133323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 5 (v := 2373312861575521436747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 110 (v := 4734496103010344043595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 99 (v := 5915087723727755347019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 74 (v := 7095679344445166650443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 37 (v := 9456862585879989257291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 75 (v := 11818045827314811864139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 91 (v := 18901595551619279684683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 44 (v := 20082187172336690988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 104 (v := 21262778793054102291531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 138 (v := 28346328517358570112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 190 (v := 30707511758793392718923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 39 (v := 37791061483097860539467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 45 (v := 40152244724532683146315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 5 (v := 42513427965967505753163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 180 (v := 44874611207402328360011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 71 (v := 75569993346055022249035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 30 (v := 76750584966772433552459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 67 (v := 80292359828924667462731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 41 (v := 81472951449642078766155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 69 (v := 94459459277533603103819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 185 (v := 151127857071969345668171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 51 (v := 153489040313404168275019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 29 (v := 160572590037708636095563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 34 (v := 162933773279143458702411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 10 (v := 188906788934926507377739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 145 (v := 191267972176361329984587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 162 (v := 226685720797883669087307) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (736, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1296, [(0, 4), (1, 7), (2, 9), (3, 4), (4, 12), (5, 11), (6, 9), (7, 10), (8, 10), (9, 10), (10, 12)]), (1344, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (2720, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 12129620140698829899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12129620140698829899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12129620140698829899 keys moves eq walked)
end BirchLeaf7x19
namespace BirchLeaf7x20
def keys : List Nat := [12706080893002253387, 2373889322327824860235, 4735072563762647467083, 7096255805197470073931, 9457439046632292680779, 11818622288067115287627, 18902172012371583108171, 21263355253806405715019, 28346904978110873535563, 30708088219545696142411, 37791637943850163962955, 40152821185284986569803, 42514004426719809176651, 44875187668154631783499, 75570569806807325672523, 80292936289676970886219, 94460035738285906527307, 151128433532721649091659, 160573166498460939519051, 188907365395678810801227, 226686297258635972510795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 119 (v := 12706080893002253387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 33 (v := 2373889322327824860235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 130 (v := 4735072563762647467083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 96 (v := 7096255805197470073931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 61 (v := 9457439046632292680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 99 (v := 11818622288067115287627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 108 (v := 18902172012371583108171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 120 (v := 21263355253806405715019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 154 (v := 28346904978110873535563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 9 (v := 30708088219545696142411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 63 (v := 37791637943850163962955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 60 (v := 40152821185284986569803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 21 (v := 42514004426719809176651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 190 (v := 44875187668154631783499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 93 (v := 75570569806807325672523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 83 (v := 80292936289676970886219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 80 (v := 94460035738285906527307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 19 (v := 151128433532721649091659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 53 (v := 160573166498460939519051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 34 (v := 188907365395678810801227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 184 (v := 226686297258635972510795) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (640, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (672, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (2688, [(0, 7), (1, 2), (2, 4), (3, 4), (4, 10), (5, 12), (6, 7), (7, 9), (8, 10), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 12706080893002253387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 12706080893002253387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 12706080893002253387 keys moves eq walked)
end BirchLeaf7x20
namespace BirchLeaf7x21
def keys : List Nat := [13282541645305676875, 2374465783080128283723, 4735649024514950890571, 7096832265949773497419, 18902748473123886531659, 21263931714558709138507, 42514580887472112600139, 44875764128906935206987, 75571146267559629096011, 80293512750429274309707, 94460612199038209950795, 226686873719388275934283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 30 (v := 13282541645305676875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 20 (v := 2374465783080128283723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 66 (v := 4735649024514950890571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 89 (v := 7096832265949773497419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 62 (v := 18902748473123886531659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 51 (v := 21263931714558709138507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 34 (v := 42514580887472112600139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group14.checked 90 (v := 44875764128906935206987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 63 (v := 75571146267559629096011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group19.checked 6 (v := 80293512750429274309707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 54 (v := 94460612199038209950795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 20 (v := 226686873719388275934283) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(16, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (48, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (80, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (112, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (128, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (160, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (192, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (272, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (304, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (320, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (352, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (416, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (512, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (544, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (640, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (672, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (704, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (1040, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (1104, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (1296, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (1344, [(0, 6), (2, 3), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (2048, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (2176, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (2560, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)]), (2688, [(1, 2), (3, 4), (6, 7), (8, 9), (10, 11)])]
theorem walked : RowMask.check 13282541645305676875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13282541645305676875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13282541645305676875 keys moves eq walked)
end BirchLeaf7x21
namespace BirchLeaf7x22
def keys : List Nat := [13859002397609100363, 18903324933876189955147, 37792790865354770809931, 75571722728311932519499, 94461188659790513374283, 151129586454226255938635, 188908518317183417648203, 226687450180140579357771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 172 (v := 13859002397609100363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 134 (v := 18903324933876189955147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 109 (v := 37792790865354770809931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 133 (v := 75571722728311932519499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 101 (v := 94461188659790513374283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 67 (v := 151129586454226255938635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 75 (v := 188908518317183417648203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 31 (v := 226687450180140579357771) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 13859002397609100363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13859002397609100363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13859002397609100363 keys moves eq walked)
end BirchLeaf7x22
namespace BirchLeaf7x23
def keys : List Nat := [15011923902215947339, 2376195165337038554187, 4737378406771861161035, 18904477855380796802123, 21265661096815619408971, 23626844338250442015819, 37793943786859377656907, 40155127028294200263755, 42516310269729022870603, 75572875649816539366475, 80295242132686184580171, 94462341581295120221259, 99184708064164765434955, 151130739375730862785611, 155853105858600507999307, 188909671238688024495179, 193632037721557669708875, 226688603101645186204747, 231410969584514831418443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 35 (v := 15011923902215947339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 97 (v := 2376195165337038554187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 186 (v := 4737378406771861161035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 162 (v := 18904477855380796802123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 149 (v := 21265661096815619408971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 133 (v := 23626844338250442015819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 160 (v := 37793943786859377656907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 102 (v := 40155127028294200263755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 66 (v := 42516310269729022870603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 177 (v := 75572875649816539366475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 128 (v := 80295242132686184580171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 121 (v := 94462341581295120221259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 104 (v := 99184708064164765434955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 120 (v := 151130739375730862785611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 56 (v := 155853105858600507999307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 122 (v := 188909671238688024495179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 93 (v := 193632037721557669708875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 69 (v := 226688603101645186204747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 13 (v := 231410969584514831418443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 15011923902215947339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15011923902215947339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15011923902215947339 keys moves eq walked)
end BirchLeaf7x23
