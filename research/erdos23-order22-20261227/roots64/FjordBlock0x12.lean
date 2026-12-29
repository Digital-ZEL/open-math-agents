import Batch002
import Batch003
import Batch012
import Batch014
import Batch020
import Batch026
import Batch027
import Batch030
import Batch031
import Batch037
import Batch041
import Batch045
import Batch048
import Batch054
import Batch055
import Batch058
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch072
import Batch078
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch111
import Batch112
import Batch119
import Batch120
import Batch122
import Batch125
import Batch127
import Batch132
import Batch133
import Batch135
import Batch137
import Batch141
import Batch142
import Batch144
import Batch164
import Batch174
import Batch175
import Batch178
import Batch179
import Batch185
import Batch196
import Batch201
import Batch202
import Batch205
import Batch231
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch252
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch276
import Batch282
import Batch283
import Batch287
import Batch288
import Batch289
import Batch290
import Batch292
import Batch294
import Batch303
import Batch304
import Batch309
import Batch311
import Batch313
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x10
def keys : List Nat := [4058605561099781195, 1184650226278511084619, 2365241846995922388043, 3545833467713333691467, 4726425088430744994891, 5907016709148156298315, 7087608329865567601739, 8268199950582978905163, 9448791571300390208587, 10629383192017801512011, 11809974812735212815435, 12990566433452624118859, 18893524537039680635979, 21254707778474503242827, 23615891019909325849675, 25977074261344148456523, 28338257502778971063371, 30699440744213793670219, 37782990468518261490763, 38963582089235672794187, 40144173709953084097611, 41324765330670495401035, 42505356951387906704459, 43685948572105318007883, 44866540192822729311307, 47227723434257551918155, 48408315054974963221579, 49588906675692374525003, 75561922331475423200331, 77923105572910245807179, 80284288814345068414027, 82645472055779891020875, 94451388262954004055115, 96812571504388826661963, 99173754745823649268811, 101534937987258471875659, 151119786057389746619467, 160564519023129037046859, 170009251988868327474251, 179453984954607617901643, 188898717920346908329035, 198343450886086198756427, 226677649783304070038603, 245567115714782650893387]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 159 (v := 4058605561099781195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 136 (v := 1184650226278511084619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 67 (v := 2365241846995922388043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 178 (v := 3545833467713333691467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 185 (v := 4726425088430744994891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 161 (v := 5907016709148156298315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 80 (v := 7087608329865567601739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 86 (v := 8268199950582978905163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 103 (v := 9448791571300390208587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 48 (v := 10629383192017801512011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 65 (v := 11809974812735212815435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 11 (v := 12990566433452624118859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 53 (v := 18893524537039680635979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 50 (v := 21254707778474503242827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 86 (v := 23615891019909325849675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 60 (v := 25977074261344148456523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 123 (v := 28338257502778971063371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 85 (v := 30699440744213793670219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 168 (v := 37782990468518261490763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 19 (v := 38963582089235672794187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 42 (v := 40144173709953084097611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 120 (v := 41324765330670495401035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 116 (v := 42505356951387906704459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 8 (v := 43685948572105318007883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 73 (v := 44866540192822729311307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 3 (v := 47227723434257551918155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 67 (v := 48408315054974963221579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 109 (v := 49588906675692374525003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 36 (v := 75561922331475423200331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 185 (v := 77923105572910245807179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 190 (v := 80284288814345068414027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 48 (v := 82645472055779891020875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 24 (v := 94451388262954004055115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 29 (v := 96812571504388826661963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 149 (v := 99173754745823649268811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 39 (v := 101534937987258471875659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 83 (v := 151119786057389746619467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 63 (v := 160564519023129037046859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 172 (v := 170009251988868327474251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 147 (v := 179453984954607617901643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 156 (v := 188898717920346908329035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 91 (v := 198343450886086198756427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 139 (v := 226677649783304070038603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 113 (v := 245567115714782650893387) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (624, [(11, 12)]), (688, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)])]
theorem walked : RowMask.check 4058605561099781195 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4058605561099781195) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4058605561099781195 keys moves eq walked)
end FjordLeaf0x10
namespace FjordLeaf0x11
def keys : List Nat := [4635066313403204683, 9449368032052693632075, 18894100997791984059467, 37783566929270564914251, 75562498792227726623819, 94451964723706307478603, 151120362518142050042955, 170009828449620630897739, 188899294381099211752523, 226678226244056373462091, 245567692175534954316875]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 12 (v := 4635066313403204683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 133 (v := 9449368032052693632075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 95 (v := 18894100997791984059467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 16 (v := 37783566929270564914251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 73 (v := 75562498792227726623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 40 (v := 94451964723706307478603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 127 (v := 151120362518142050042955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 22 (v := 170009828449620630897739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 4 (v := 188899294381099211752523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 176 (v := 226678226244056373462091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 129 (v := 245567692175534954316875) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)])]
theorem walked : RowMask.check 4635066313403204683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635066313403204683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635066313403204683 keys moves eq walked)
end FjordLeaf0x11
namespace FjordLeaf0x12
def keys : List Nat := [4923296689554916427, 595219107048260568139, 1185514917406966219851, 2366106538124377523275, 3546698158841788826699, 4727289779559200130123, 5907881400276611433547, 7088473020994022736971, 8269064641711434040395, 9449656262428845343819, 10039952072787550995531, 10630247883146256647243, 11810839503863667950667, 12991431124581079254091, 14172022745298490557515, 15352614366015901860939, 16533205986733313164363, 17713797607450724467787, 18894389228168135771211, 19484685038526841422923, 21255572469602958378059, 23616755711037780984907, 25977938952472603591755, 28339122193907426198603, 30700305435342248805451, 37783855159646716625995, 38374150970005422277707, 38964446780364127929419, 40145038401081539232843, 41325630021798950536267, 42506221642516361839691, 43686813263233773143115, 44867404883951184446539, 46047996504668595749963, 47228588125386007053387, 48409179746103418356811, 49589771366820829660235, 50770362987538240963659, 75562787022603878335563, 77923970264038700942411, 80285153505473523549259, 82646336746908346156107, 94452252954082459190347, 96813436195517281797195, 99174619436952104404043, 101535802678386927010891, 151120650748518201754699, 152301242369235613058123, 153481833989953024361547, 154662425610670435664971, 155843017231387846968395, 157023608852105258271819, 158204200472822669575243, 159384792093540080878667, 170010116679996782609483, 172371299921431605216331, 174732483162866427823179, 177093666404301250430027, 188899582611475363464267, 190080174232192774767691, 191260765852910186071115, 192441357473627597374539, 193621949094345008677963, 194802540715062419981387, 195983132335779831284811, 197163723956497242588235, 226678514474432525173835, 229039697715867347780683, 231400880957302170387531, 233762064198736992994379, 245567980405911106028619, 247929163647345928635467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 40 (v := 4923296689554916427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 65 (v := 595219107048260568139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 164 (v := 1185514917406966219851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 89 (v := 2366106538124377523275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 9 (v := 3546698158841788826699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 21 (v := 4727289779559200130123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 187 (v := 5907881400276611433547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 101 (v := 7088473020994022736971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 107 (v := 8269064641711434040395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 148 (v := 9449656262428845343819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 56 (v := 10039952072787550995531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 60 (v := 10630247883146256647243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 79 (v := 11810839503863667950667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 21 (v := 12991431124581079254091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 33 (v := 14172022745298490557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 2 (v := 15352614366015901860939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 108 (v := 16533205986733313164363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 38 (v := 17713797607450724467787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 122 (v := 18894389228168135771211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 96 (v := 19484685038526841422923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 68 (v := 21255572469602958378059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 108 (v := 23616755711037780984907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 76 (v := 25977938952472603591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 137 (v := 28339122193907426198603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 94 (v := 30700305435342248805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 42 (v := 37783855159646716625995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 29 (v := 38374150970005422277707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 26 (v := 38964446780364127929419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 54 (v := 40145038401081539232843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 124 (v := 41325630021798950536267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 141 (v := 42506221642516361839691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 12 (v := 43686813263233773143115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 85 (v := 44867404883951184446539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 57 (v := 46047996504668595749963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 16 (v := 47228588125386007053387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 70 (v := 48409179746103418356811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 116 (v := 49589771366820829660235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 92 (v := 50770362987538240963659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 96 (v := 75562787022603878335563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 0 (v := 77923970264038700942411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 21 (v := 80285153505473523549259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 55 (v := 82646336746908346156107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 54 (v := 94452252954082459190347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 34 (v := 96813436195517281797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 162 (v := 99174619436952104404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 43 (v := 101535802678386927010891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 154 (v := 151120650748518201754699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 119 (v := 152301242369235613058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 110 (v := 153481833989953024361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 23 (v := 154662425610670435664971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 2 (v := 155843017231387846968395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 63 (v := 157023608852105258271819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 96 (v := 158204200472822669575243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 177 (v := 159384792093540080878667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 48 (v := 170010116679996782609483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 169 (v := 172371299921431605216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 148 (v := 174732483162866427823179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 119 (v := 177093666404301250430027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 28 (v := 188899582611475363464267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 119 (v := 190080174232192774767691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 67 (v := 191260765852910186071115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 64 (v := 192441357473627597374539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 84 (v := 193621949094345008677963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 21 (v := 194802540715062419981387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 104 (v := 195983132335779831284811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 189 (v := 197163723956497242588235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 6 (v := 226678514474432525173835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 82 (v := 229039697715867347780683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 8 (v := 231400880957302170387531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 47 (v := 233762064198736992994379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 143 (v := 245567980405911106028619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 39 (v := 247929163647345928635467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (480, [(0, 7), (3, 12), (4, 10), (5, 11), (9, 12)]), (536, [(11, 12)]), (552, [(11, 12)]), (568, [(11, 12)]), (648, [(11, 12)]), (664, [(11, 12)]), (680, [(11, 12)]), (696, [(11, 12)]), (704, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (720, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (736, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (752, [(0, 7), (1, 2), (3, 12), (4, 10), (5, 11), (8, 9), (9, 12)]), (3392, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10), (9, 10), (10, 11), (11, 12)]), (3424, [(0, 10), (1, 3), (2, 12), (3, 7), (5, 9), (6, 11), (7, 11), (8, 10)])]
theorem walked : RowMask.check 4923296689554916427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923296689554916427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923296689554916427 keys moves eq walked)
end FjordLeaf0x12
