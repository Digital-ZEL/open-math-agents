import Batch003
import Batch012
import Batch015
import Batch020
import Batch025
import Batch027
import Batch031
import Batch038
import Batch041
import Batch045
import Batch048
import Batch049
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch072
import Batch073
import Batch078
import Batch082
import Batch085
import Batch087
import Batch092
import Batch095
import Batch099
import Batch102
import Batch112
import Batch119
import Batch120
import Batch127
import Batch128
import Batch132
import Batch137
import Batch164
import Batch175
import Batch179
import Batch185
import Batch196
import Batch201
import Batch203
import Batch205
import Batch231
import Batch232
import Batch240
import Batch242
import Batch247
import Batch250
import Batch251
import Batch266
import Batch271
import Batch272
import Batch273
import Batch274
import Batch283
import Batch287
import Batch290
import Batch292
import Batch304
import Batch311
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x14
def keys : List Nat := [5499759640881595467, 595795569999587247179, 1186091380358292898891, 2366683001075704202315, 2956978811434409854027, 3547274621793115505739, 4727866242510526809163, 5908457863227938112587, 7089049483945349416011, 8269641104662760719435, 9450232725380172022859, 11811415966814994629707, 14172599208249817236555, 16533782449684639843403, 18894965691119462450251, 19485261501478168101963, 21256148932554285057099, 21846444742912990708811, 23617332173989107663947, 25978515415423930270795, 28339698656858752877643, 30700881898293575484491, 37784431622598043305035, 38374727432956748956747, 42506798105467688518731, 47229164588337333732427, 75563363485555205014603, 77924546726990027621451, 80285729968424850228299, 82646913209859672835147, 151121227211469528433739, 153482410452904351040587, 155843593694339173647435, 158204776935773996254283, 170010693142948109288523, 172371876384382931895371, 174733059625817754502219, 177094242867252577109067, 188900159074426690143307, 193622525557296335357003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 75 (v := 5499759640881595467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 74 (v := 595795569999587247179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 5 (v := 1186091380358292898891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 124 (v := 2366683001075704202315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 129 (v := 2956978811434409854027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 19 (v := 3547274621793115505739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 52 (v := 4727866242510526809163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 4 (v := 5908457863227938112587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 128 (v := 7089049483945349416011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 116 (v := 8269641104662760719435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 174 (v := 9450232725380172022859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 105 (v := 11811415966814994629707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 50 (v := 14172599208249817236555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 119 (v := 16533782449684639843403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 156 (v := 18894965691119462450251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 102 (v := 19485261501478168101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 99 (v := 21256148932554285057099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 52 (v := 21846444742912990708811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 136 (v := 23617332173989107663947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 96 (v := 25978515415423930270795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 161 (v := 28339698656858752877643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 111 (v := 30700881898293575484491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 74 (v := 37784431622598043305035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 38 (v := 38374727432956748956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 169 (v := 42506798105467688518731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 40 (v := 47229164588337333732427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 129 (v := 75563363485555205014603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 15 (v := 77924546726990027621451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 50 (v := 80285729968424850228299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 66 (v := 82646913209859672835147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 189 (v := 151121227211469528433739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 145 (v := 153482410452904351040587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 33 (v := 155843593694339173647435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 123 (v := 158204776935773996254283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 82 (v := 170010693142948109288523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 8 (v := 172371876384382931895371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 175 (v := 174733059625817754502219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 139 (v := 177094242867252577109067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 60 (v := 188900159074426690143307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 111 (v := 193622525557296335357003) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (56, [(11, 12)]), (136, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (144, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (152, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (168, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (176, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (184, [(11, 12)]), (208, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (240, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (392, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (424, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (528, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (536, [(0, 3), (1, 3), (2, 10), (3, 11), (4, 6), (5, 12), (7, 11), (8, 10), (9, 12), (10, 11)]), (592, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 9), (9, 10), (10, 11), (11, 12)]), (648, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (656, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (664, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 8), (5, 12), (6, 8), (8, 10), (9, 11), (10, 12), (11, 12)]), (1280, [(0, 10), (1, 4), (2, 3), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (11, 12)]), (1312, [(0, 10), (1, 4), (2, 3), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (11, 12)]), (1344, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (1376, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 12), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (11, 12)]), (3072, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3104, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3136, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3168, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3360, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3392, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)]), (3424, [(0, 10), (1, 3), (2, 4), (3, 7), (4, 9), (5, 12), (6, 11), (7, 10), (8, 10), (10, 12)])]
theorem walked : RowMask.check 5499759640881595467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5499759640881595467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5499759640881595467 keys moves eq walked)
end EmberLeaf2x14
namespace EmberLeaf2x15
def keys : List Nat := [5787990017033307211, 2366971231451855914059, 4728154472886678520907, 9450520955756323734603, 11811704197191146341451, 14172887438625968948299, 18895253921495614161995, 21256437162930436768843, 23617620404365259375691, 28339986887234904589387, 37784719852974195016779, 42507086335843840230475, 47229452818713485444171, 75563651715931356726347, 77924834957366179333195, 80286018198801001940043, 94453117647409937581131, 96814300888844760187979, 99175484130279582794827, 151121515441845680145483, 155843881924715325359179, 170010981373324261000267, 174733347856193906213963, 188900447304802841855051, 193622813787672487068747, 226679379167760003564619, 231401745650629648778315, 245568845099238584419403, 250291211582108229633099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 105 (v := 5787990017033307211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 154 (v := 2366971231451855914059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 81 (v := 4728154472886678520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 2 (v := 9450520955756323734603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 124 (v := 11811704197191146341451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 64 (v := 14172887438625968948299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 184 (v := 18895253921495614161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 126 (v := 21256437162930436768843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 162 (v := 23617620404365259375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 176 (v := 28339986887234904589387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 100 (v := 37784719852974195016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 1 (v := 42507086335843840230475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 56 (v := 47229452818713485444171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 155 (v := 75563651715931356726347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 27 (v := 77924834957366179333195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 74 (v := 80286018198801001940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 94 (v := 94453117647409937581131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 48 (v := 96814300888844760187979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 1 (v := 99175484130279582794827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 26 (v := 151121515441845680145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 61 (v := 155843881924715325359179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 110 (v := 170010981373324261000267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 8 (v := 174733347856193906213963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 86 (v := 188900447304802841855051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 135 (v := 193622813787672487068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 63 (v := 226679379167760003564619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 58 (v := 231401745650629648778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 181 (v := 245568845099238584419403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 167 (v := 250291211582108229633099) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)])]
theorem walked : RowMask.check 5787990017033307211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5787990017033307211) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5787990017033307211 keys moves eq walked)
end EmberLeaf2x15
namespace EmberLeaf2x16
def keys : List Nat := [6076220393185018955, 596372030751890670667, 1186667841110596322379, 2367259461828007625803, 2957555272186713277515, 3547851082545418929227, 4728442703262830232651, 5909034323980241536075, 7089625944697652839499, 8270217565415064142923, 9450809186132475446347, 10041104996491181098059, 10631400806849886749771, 11811992427567298053195, 12992584048284709356619, 14173175669002120660043, 15353767289719531963467, 16534358910436943266891, 17714950531154354570315, 18895542151871765873739, 19485837962230471525451, 21256725393306588480587, 21847021203665294132299, 23617908634741411087435, 25979091876176233694283, 28340275117611056301131, 28930570927969761952843, 30701458359045878907979, 37785008083350346728523, 38375303893709052380235, 38965599704067758031947, 42507374566219991942219, 43687966186937403245643, 47229741049089637155915, 75563939946307508438091, 77925123187742331044939, 80286306429177153651787, 82647489670611976258635, 94453405877786089292875, 96814589119220911899723, 99175772360655734506571, 101536955602090557113419, 151121803672221831857227, 152302395292939243160651, 155844170155091477070923, 157024761775808888374347, 170011269603700412712011, 174733636086570057925707, 188900735535178993566795, 190081327155896404870219, 193623102018048638780491, 194803693638766050083915, 226679667398136155276363, 231402033881005800490059, 245569133329614736131147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 118 (v := 6076220393185018955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 79 (v := 596372030751890670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 14 (v := 1186667841110596322379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 167 (v := 2367259461828007625803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 133 (v := 2957555272186713277515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 28 (v := 3547851082545418929227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 93 (v := 4728442703262830232651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 11 (v := 5909034323980241536075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 137 (v := 7089625944697652839499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 123 (v := 8270217565415064142923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 11 (v := 9450809186132475446347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 65 (v := 10041104996491181098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 89 (v := 10631400806849886749771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 133 (v := 11811992427567298053195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 31 (v := 12992584048284709356619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 69 (v := 14173175669002120660043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 10 (v := 15353767289719531963467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 123 (v := 16534358910436943266891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 43 (v := 17714950531154354570315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 5 (v := 18895542151871765873739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 104 (v := 19485837962230471525451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 137 (v := 21256725393306588480587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 54 (v := 21847021203665294132299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 172 (v := 23617908634741411087435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 103 (v := 25979091876176233694283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 184 (v := 28340275117611056301131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 165 (v := 28930570927969761952843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 116 (v := 30701458359045878907979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 113 (v := 37785008083350346728523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 43 (v := 38375303893709052380235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 40 (v := 38965599704067758031947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 12 (v := 42507374566219991942219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 18 (v := 43687966186937403245643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 64 (v := 47229741049089637155915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 165 (v := 75563939946307508438091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 30 (v := 77925123187742331044939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 83 (v := 80286306429177153651787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 70 (v := 82647489670611976258635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 102 (v := 94453405877786089292875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 51 (v := 96814589119220911899723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 8 (v := 99175772360655734506571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 51 (v := 101536955602090557113419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 39 (v := 151121803672221831857227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 132 (v := 152302395292939243160651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 72 (v := 155844170155091477070923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 73 (v := 157024761775808888374347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 123 (v := 170011269603700412712011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 17 (v := 174733636086570057925707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 98 (v := 188900735535178993566795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 126 (v := 190081327155896404870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 145 (v := 193623102018048638780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 26 (v := 194803693638766050083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 71 (v := 226679667398136155276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 66 (v := 231402033881005800490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 189 (v := 245569133329614736131147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 10), (6, 10), (8, 11), (9, 12)]), (184, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (648, [(0, 7), (1, 10), (2, 12), (3, 12), (4, 10), (5, 11), (6, 9), (7, 12), (8, 12), (9, 10), (10, 11)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (3392, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6076220393185018955 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076220393185018955) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076220393185018955 keys moves eq walked)
end EmberLeaf2x16
