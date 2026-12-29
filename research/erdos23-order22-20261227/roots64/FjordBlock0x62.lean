import Batch009
import Batch010
import Batch024
import Batch025
import Batch034
import Batch035
import Batch044
import Batch052
import Batch053
import Batch061
import Batch065
import Batch066
import Batch076
import Batch077
import Batch084
import Batch085
import Batch089
import Batch090
import Batch098
import Batch099
import Batch104
import Batch107
import Batch117
import Batch118
import Batch124
import Batch125
import Batch130
import Batch131
import Batch140
import Batch144
import Batch146
import Batch237
import Batch238
import Batch249
import Batch257
import Batch258
import Batch262
import Batch268
import Batch269
import Batch273
import Batch277
import Batch280
import Batch286
import Batch287
import Batch291
import Batch295
import Batch297
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x55
def keys : List Nat := [36916868442394920011, 151152644320271041758283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 3 (v := 36916868442394920011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 48 (v := 151152644320271041758283) (by decide +kernel))
ExactSlot.empty))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36916868442394920011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36916868442394920011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36916868442394920011 keys moves eq walked)
end FjordLeaf0x55
namespace FjordLeaf0x56
def keys : List Nat := [38069789947001766987, 2399253031381824373835, 4760436272816646980683, 9482802755686292194379, 14205169238555937408075, 18927535721425582621771, 23649902204295227835467, 28372268687164873049163, 33094635170034518262859, 37817001652904163476555, 42539368135773808690251, 47261734618643453903947, 51984101101513099117643, 151153797241775648605259, 155876163724645293818955, 160598530207514939032651, 165320896690384584246347, 170043263173254229460043, 174765629656123874673739, 179487996138993519887435, 184210362621863165101131, 188932729104732810314827, 193655095587602455528523, 198377462070472100742219, 203099828553341745955915]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 77 (v := 38069789947001766987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 59 (v := 2399253031381824373835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 165 (v := 4760436272816646980683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 123 (v := 9482802755686292194379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 190 (v := 14205169238555937408075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 152 (v := 18927535721425582621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 131 (v := 23649902204295227835467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 128 (v := 28372268687164873049163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 37 (v := 33094635170034518262859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 26 (v := 37817001652904163476555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 144 (v := 42539368135773808690251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 18 (v := 47261734618643453903947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 66 (v := 51984101101513099117643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 121 (v := 151153797241775648605259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 69 (v := 155876163724645293818955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 99 (v := 160598530207514939032651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 153 (v := 165320896690384584246347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 126 (v := 170043263173254229460043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 141 (v := 174765629656123874673739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 121 (v := 179487996138993519887435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 71 (v := 184210362621863165101131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 34 (v := 188932729104732810314827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 147 (v := 193655095587602455528523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 63 (v := 198377462070472100742219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 40 (v := 203099828553341745955915) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)])]
theorem walked : RowMask.check 38069789947001766987 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38069789947001766987) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38069789947001766987 keys moves eq walked)
end FjordLeaf0x56
namespace FjordLeaf0x57
def keys : List Nat := [39222711451608613963, 4761589194321253827659, 9483955677190899041355, 18928688642930189468747, 28373421608669479896139, 37818154574408770323531, 47262887540148060750923, 151154950163280255452235, 160599683129019545879627, 170044416094758836307019, 179489149060498126734411, 188933882026237417161803, 198378614991976707589195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 125 (v := 39222711451608613963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 16 (v := 4761589194321253827659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 160 (v := 9483955677190899041355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 188 (v := 18928688642930189468747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 156 (v := 28373421608669479896139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 62 (v := 37818154574408770323531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 37 (v := 47262887540148060750923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 168 (v := 151154950163280255452235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 136 (v := 160599683129019545879627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 162 (v := 170044416094758836307019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 148 (v := 179489149060498126734411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 67 (v := 188933882026237417161803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 80 (v := 198378614991976707589195) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)])]
theorem walked : RowMask.check 39222711451608613963 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39222711451608613963) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39222711451608613963 keys moves eq walked)
end FjordLeaf0x57
namespace FjordLeaf0x58
def keys : List Nat := [40375632956215460939, 2401558874391038067787, 4762742115825860674635, 7123925357260683281483, 9485108598695505888331, 11846291840130328495179, 18929841564434796315723, 21291024805869618922571, 23652208047304441529419, 28374574530174086743115, 30735757771608909349963, 37819307495913377170507, 40180490737348199777355, 42541673978783022384203, 47264040461652667597899, 49625223703087490204747, 151156103084784862299211, 160600836050524152726603, 170045569016263443153995, 179490301982002733581387, 188935034947742024008779, 198379767913481314436171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 179 (v := 40375632956215460939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 116 (v := 2401558874391038067787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 66 (v := 4762742115825860674635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 12 (v := 7123925357260683281483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 13 (v := 9485108598695505888331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 13 (v := 11846291840130328495179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 37 (v := 18929841564434796315723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 159 (v := 21291024805869618922571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 166 (v := 23652208047304441529419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 2 (v := 28374574530174086743115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 21 (v := 30735757771608909349963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 106 (v := 37819307495913377170507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 173 (v := 40180490737348199777355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 187 (v := 42541673978783022384203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 66 (v := 47264040461652667597899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 33 (v := 49625223703087490204747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 29 (v := 151156103084784862299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 177 (v := 160600836050524152726603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 10 (v := 170045569016263443153995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 181 (v := 179490301982002733581387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 110 (v := 188935034947742024008779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 106 (v := 198379767913481314436171) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)])]
theorem walked : RowMask.check 40375632956215460939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40375632956215460939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40375632956215460939 keys moves eq walked)
end FjordLeaf0x58
namespace FjordLeaf0x59
def keys : List Nat := [46140240479249695819, 18935606171957830550603, 37825072103436411405387, 151161867692307896534091, 188940799555265058243659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 78 (v := 46140240479249695819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 116 (v := 18935606171957830550603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 177 (v := 37825072103436411405387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 116 (v := 151161867692307896534091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 176 (v := 188940799555265058243659) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46140240479249695819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46140240479249695819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46140240479249695819 keys moves eq walked)
end FjordLeaf0x59
namespace FjordLeaf0x60
def keys : List Nat := [47293161983856542795, 2408476403418679149643, 4769659644853501756491, 9492026127723146970187, 14214392610592792183883, 18936759093462437397579, 21297942334897260004427, 23659125576332082611275, 28381492059201727824971, 33103858542071373038667, 37826225024941018252363, 40187408266375840859211, 42548591507810663466059, 47270957990680308679755, 51993324473549953893451, 151163020613812503381067, 155885387096682148594763, 160607753579551793808459, 165330120062421439022155, 188941952476769665090635, 193664318959639310304331]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 108 (v := 47293161983856542795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 175 (v := 2408476403418679149643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 126 (v := 4769659644853501756491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 82 (v := 9492026127723146970187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 56 (v := 14214392610592792183883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 143 (v := 18936759093462437397579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 12 (v := 21297942334897260004427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 15 (v := 23659125576332082611275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 50 (v := 28381492059201727824971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 68 (v := 33103858542071373038667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 9 (v := 37826225024941018252363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 9 (v := 40187408266375840859211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 40 (v := 42548591507810663466059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 106 (v := 47270957990680308679755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 88 (v := 51993324473549953893451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 144 (v := 151163020613812503381067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 121 (v := 155885387096682148594763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 11 (v := 160607753579551793808459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 172 (v := 165330120062421439022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 7 (v := 188941952476769665090635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 180 (v := 193664318959639310304331) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (2688, [(0, 10), (1, 9), (2, 7), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)]), (2752, [(0, 10), (1, 9), (2, 7), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)])]
theorem walked : RowMask.check 47293161983856542795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47293161983856542795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47293161983856542795 keys moves eq walked)
end FjordLeaf0x60
namespace FjordLeaf0x61
def keys : List Nat := [48446083488463389771, 4770812566358108603467, 9493179049227753817163, 18937912014967044244555, 28382644980706334671947, 37827377946445625099339, 47272110912184915526731, 151164173535317110228043, 160608906501056400655435]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 128 (v := 48446083488463389771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 138 (v := 4770812566358108603467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 99 (v := 9493179049227753817163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 160 (v := 18937912014967044244555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 64 (v := 28382644980706334671947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 25 (v := 37827377946445625099339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 117 (v := 47272110912184915526731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 162 (v := 151164173535317110228043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 23 (v := 160608906501056400655435) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(11, 12)]), (2560, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (7, 12), (8, 11), (9, 11)]), (2688, [(0, 10), (1, 9), (2, 7), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)])]
theorem walked : RowMask.check 48446083488463389771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48446083488463389771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48446083488463389771 keys moves eq walked)
end FjordLeaf0x61
namespace FjordLeaf0x62
def keys : List Nat := [49599004993070236747, 2410782246427892843595, 9494331970732360664139, 11855515212167183270987, 18939064936471651091531, 21300248177906473698379, 28383797902210941518923, 30744981143645764125771, 37828530867950231946315, 40189714109385054553163, 47273263833689522373707, 49634447075124344980555, 151165326456821717075019, 160610059422561007502411]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 148 (v := 49599004993070236747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 4 (v := 2410782246427892843595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 115 (v := 9494331970732360664139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 68 (v := 11855515212167183270987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 175 (v := 18939064936471651091531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 23 (v := 21300248177906473698379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 77 (v := 28383797902210941518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 49 (v := 30744981143645764125771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 41 (v := 37828530867950231946315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 18 (v := 40189714109385054553163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 128 (v := 47273263833689522373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 58 (v := 49634447075124344980555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 181 (v := 151165326456821717075019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 37 (v := 160610059422561007502411) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (10, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (2560, [(0, 10), (1, 9), (2, 11), (3, 4), (4, 7), (5, 7), (6, 8), (7, 12), (8, 11), (9, 11)]), (2688, [(0, 10), (1, 9), (2, 7), (3, 11), (4, 11), (5, 11), (6, 12), (9, 10)])]
theorem walked : RowMask.check 49599004993070236747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49599004993070236747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49599004993070236747 keys moves eq walked)
end FjordLeaf0x62
