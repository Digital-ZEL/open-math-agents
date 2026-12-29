import Batch003
import Batch004
import Batch015
import Batch020
import Batch021
import Batch027
import Batch031
import Batch038
import Batch041
import Batch049
import Batch055
import Batch058
import Batch064
import Batch067
import Batch068
import Batch073
import Batch082
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch112
import Batch113
import Batch120
import Batch128
import Batch132
import Batch137
import Batch164
import Batch165
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch203
import Batch232
import Batch242
import Batch247
import Batch266
import Batch267
import Batch271
import Batch273
import Batch283
import Batch284
import Batch290
import Batch304
import Batch309
import Batch311
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x17
def keys : List Nat := [6364450769336730699, 1186956071486748034123, 2367547692204159337547, 3548139312921570640971, 4728730933638981944395, 5909322554356393247819, 7089914175073804551243, 9451097416508627158091, 10631689037226038461515, 11812280657943449764939, 14173463899378272371787, 15354055520095683675211, 16534647140813094978635, 18895830382247917585483, 21257013623682740192331, 23618196865117562799179, 25979380106552385406027, 28340563347987208012875, 30701746589422030619723, 37785296313726498440267, 38965887934443909743691, 42507662796596143653963, 43688254417313554957387, 47230029279465788867659, 75564228176683660149835, 77925411418118482756683, 80286594659553305363531, 82647777900988127970379, 94453694108162241004619, 96814877349597063611467, 99176060591031886218315, 151122091902597983568971, 155844458385467628782667, 170011557834076564423755, 174733924316946209637451, 188901023765555145278539, 193623390248424790492235, 226679955628512306988107, 231402322111381952201803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 142 (v := 6364450769336730699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 36 (v := 1186956071486748034123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 184 (v := 2367547692204159337547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 49 (v := 3548139312921570640971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 116 (v := 4728730933638981944395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 29 (v := 5909322554356393247819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 153 (v := 7089914175073804551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 28 (v := 9451097416508627158091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 105 (v := 10631689037226038461515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 145 (v := 11812280657943449764939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 81 (v := 14173463899378272371787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 20 (v := 15354055520095683675211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 128 (v := 16534647140813094978635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 29 (v := 18895830382247917585483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 152 (v := 21257013623682740192331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 0 (v := 23618196865117562799179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 114 (v := 25979380106552385406027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 8 (v := 28340563347987208012875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 126 (v := 30701746589422030619723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 134 (v := 37785296313726498440267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 46 (v := 38965887934443909743691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 31 (v := 42507662796596143653963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 23 (v := 43688254417313554957387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 80 (v := 47230029279465788867659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 185 (v := 75564228176683660149835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 36 (v := 77925411418118482756683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 101 (v := 80286594659553305363531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 75 (v := 82647777900988127970379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 118 (v := 94453694108162241004619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 57 (v := 96814877349597063611467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 19 (v := 99176060591031886218315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 63 (v := 151122091902597983568971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 95 (v := 155844458385467628782667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 147 (v := 170011557834076564423755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 37 (v := 174733924316946209637451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 118 (v := 188901023765555145278539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 163 (v := 193623390248424790492235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 88 (v := 226679955628512306988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 80 (v := 231402322111381952201803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (8, 11), (9, 12), (10, 11)]), (240, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (1376, [(0, 10), (1, 12), (2, 9), (3, 4), (5, 7), (6, 8)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3392, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 6364450769336730699 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6364450769336730699) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6364450769336730699 keys moves eq walked)
end EmberLeaf2x17
namespace EmberLeaf2x18
def keys : List Nat := [6940911521640154187, 9451673877260930581579, 18896406843000221008971, 28341139808739511436363, 37785872774478801863755, 75564804637435963573323, 94454270568914544428107, 151122668363350286992459, 170012134294828867847243, 188901600226307448702027, 226680532089264610411595, 245569998020743191266379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 175 (v := 6940911521640154187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 44 (v := 9451673877260930581579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 61 (v := 18896406843000221008971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 21 (v := 28341139808739511436363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 163 (v := 37785872774478801863755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 19 (v := 75564804637435963573323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 137 (v := 94454270568914544428107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 96 (v := 151122668363350286992459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 179 (v := 170012134294828867847243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 147 (v := 188901600226307448702027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 114 (v := 226680532089264610411595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 26 (v := 245569998020743191266379) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6940911521640154187 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6940911521640154187) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6940911521640154187 keys moves eq walked)
end EmberLeaf2x18
namespace EmberLeaf2x19
def keys : List Nat := [7517372273943577675, 1188108992991354881099, 2368700613708766184523, 9452250338013234005067, 10632841958730645308491, 11813433579448056611915, 18896983303752524432459, 21258166545187347039307, 28341716269491814859851, 30702899510926637466699, 37786449235231105287243, 38967040855948516590667, 75565381098188266996811, 77926564339623089603659, 94454847029666847851595, 96816030271101670458443, 151123244824102590415947, 153484428065537413022795, 170012710755581171270731, 172373893997015993877579, 188902176687059752125515, 226681108550016913835083, 229042291791451736441931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 6 (v := 7517372273943577675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 57 (v := 1188108992991354881099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 14 (v := 2368700613708766184523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 54 (v := 9452250338013234005067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 116 (v := 10632841958730645308491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 157 (v := 11813433579448056611915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 83 (v := 18896983303752524432459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 173 (v := 21258166545187347039307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 29 (v := 28341716269491814859851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 136 (v := 30702899510926637466699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 183 (v := 37786449235231105287243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 51 (v := 38967040855948516590667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 40 (v := 75565381098188266996811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 45 (v := 77926564339623089603659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 150 (v := 94454847029666847851595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 63 (v := 96816030271101670458443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 118 (v := 151123244824102590415947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 166 (v := 153484428065537413022795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 9 (v := 170012710755581171270731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 27 (v := 172373893997015993877579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 167 (v := 188902176687059752125515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 135 (v := 226681108550016913835083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 105 (v := 229042291791451736441931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (592, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 7517372273943577675 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7517372273943577675) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7517372273943577675 keys moves eq walked)
end EmberLeaf2x19
namespace EmberLeaf2x20
def keys : List Nat := [8093833026247001163, 2369277074461069608011, 9452826798765537428555, 11814010040200360035403, 18897559764504827855947, 21258743005939650462795, 28342292730244118283339, 30703475971678940890187, 37787025695983408710731, 75565957558940570420299, 77927140800375393027147, 94455423490419151275083, 96816606731853973881931, 151123821284854893839435, 170013287216333474694219, 188902753147812055549003, 226681685010769217258571, 245571150942247798113355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 32 (v := 8093833026247001163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 40 (v := 2369277074461069608011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 65 (v := 9452826798765537428555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 168 (v := 11814010040200360035403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 108 (v := 18897559764504827855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 5 (v := 21258743005939650462795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 37 (v := 28342292730244118283339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 143 (v := 30703475971678940890187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 10 (v := 37787025695983408710731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 59 (v := 75565957558940570420299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 57 (v := 77927140800375393027147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 164 (v := 94455423490419151275083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 71 (v := 96816606731853973881931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 142 (v := 151123821284854893839435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 33 (v := 170013287216333474694219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 186 (v := 188902753147812055549003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 153 (v := 226681685010769217258571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 51 (v := 245571150942247798113355) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8093833026247001163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8093833026247001163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8093833026247001163 keys moves eq walked)
end EmberLeaf2x20
namespace EmberLeaf2x21
def keys : List Nat := [8670293778550424651, 1189261914495961728075, 2369853535213373031499, 3550445155930784334923, 9453403259517840852043, 10633994880235252155467, 11814586500952663458891, 18898136225257131279435, 21259319466691953886283, 37787602156735712134219, 38968193777453123437643, 75566534019692873843787, 77927717261127696450635, 94455999951171454698571, 96817183192606277305419, 151124397745607197262923, 170013863677085778117707, 188903329608564358972491, 226682261471521520682059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 54 (v := 8670293778550424651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 74 (v := 1189261914495961728075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 54 (v := 2369853535213373031499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 67 (v := 3550445155930784334923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 73 (v := 9453403259517840852043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 124 (v := 10633994880235252155467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 172 (v := 11814586500952663458891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 129 (v := 18898136225257131279435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 16 (v := 21259319466691953886283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 23 (v := 37787602156735712134219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 55 (v := 38968193777453123437643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 71 (v := 75566534019692873843787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 62 (v := 77927717261127696450635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 172 (v := 94455999951171454698571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 75 (v := 96817183192606277305419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 157 (v := 151124397745607197262923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 49 (v := 170013863677085778117707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 5 (v := 188903329608564358972491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 165 (v := 226682261471521520682059) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (8, 11), (9, 12), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (7, 10), (8, 10), (9, 11), (10, 12), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (11, 12)]), (416, [(0, 7), (3, 11), (4, 12), (5, 10), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (592, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 8670293778550424651 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8670293778550424651) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8670293778550424651 keys moves eq walked)
end EmberLeaf2x21
