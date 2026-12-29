import Batch003
import Batch014
import Batch015
import Batch020
import Batch027
import Batch031
import Batch041
import Batch048
import Batch049
import Batch055
import Batch058
import Batch062
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch095
import Batch100
import Batch102
import Batch104
import Batch112
import Batch122
import Batch137
import Batch142
import Batch164
import Batch172
import Batch179
import Batch196
import Batch200
import Batch231
import Batch232
import Batch240
import Batch242
import Batch247
import Batch251
import Batch266
import Batch270
import Batch271
import Batch283
import Batch288
import Batch304
import Batch308
import Batch311
import Batch317
import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group11
import Group12
import Group13
import Group15
import Group17
import Group18
import Group20
import Group23
import Group24
import Group25
import Group27
import Group28
import Group29
import Group30
import Group31
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x9
def keys : List Nat := [4923860736873006155, 1185515481454284309579, 2366107102171695613003, 3546698722889106916427, 4727290343606518219851, 7088473585041340826699, 9449656826476163433547, 10630248447193574736971, 11810840067910986040395, 12991431688628397343819, 18894389792215453860939, 20074981412932865164363, 21255573033650276467787, 22436164654367687771211, 28339122757954744288331, 29519714378672155591755, 30700305999389566895179, 31880897620106978198603, 37783855723694034715723, 40145038965128857322571, 47228588689433325143115, 49589771930868147749963, 75562787586651196425291, 76743379207368607728715, 80285154069520841638987, 94452253518129777280075, 95632845138847188583499, 151120651312565519844427, 152301242933282931147851, 153481834554000342451275, 154662426174717753754699, 155843017795435165058123, 158204201036869987664971, 170010117244044100699211, 171190708864761512002635, 172371300485478923306059, 173551892106196334609483, 188899583175522681553995, 191260766416957504160843, 226678515038479843263563, 227859106659197254566987, 245567980969958424118347, 246748572590675835421771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 14 (v := 4923860736873006155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 23 (v := 1185515481454284309579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 6 (v := 2366107102171695613003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 90 (v := 3546698722889106916427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 52 (v := 4727290343606518219851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group04.checked 75 (v := 7088473585041340826699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group05.checked 79 (v := 9449656826476163433547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 40 (v := 10630248447193574736971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 74 (v := 11810840067910986040395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 22 (v := 12991431688628397343819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 51 (v := 18894389792215453860939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 4 (v := 20074981412932865164363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 41 (v := 21255573033650276467787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 78 (v := 22436164654367687771211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 3 (v := 28339122757954744288331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 40 (v := 29519714378672155591755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 61 (v := 30700305999389566895179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 90 (v := 31880897620106978198603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group12.checked 72 (v := 37783855723694034715723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 62 (v := 40145038965128857322571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 21 (v := 47228588689433325143115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 68 (v := 49589771930868147749963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group17.checked 48 (v := 75562787586651196425291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 13 (v := 76743379207368607728715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group18.checked 88 (v := 80285154069520841638987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 50 (v := 94452253518129777280075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group20.checked 71 (v := 95632845138847188583499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 10 (v := 151120651312565519844427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 68 (v := 152301242933282931147851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 11 (v := 153481834554000342451275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 47 (v := 154662426174717753754699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 68 (v := 155843017795435165058123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group25.checked 44 (v := 158204201036869987664971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 4 (v := 170010117244044100699211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 27 (v := 171190708864761512002635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 43 (v := 172371300485478923306059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group27.checked 57 (v := 173551892106196334609483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group28.checked 60 (v := 188899583175522681553995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group29.checked 3 (v := 191260766416957504160843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 8 (v := 226678515038479843263563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group30.checked 43 (v := 227859106659197254566987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 29 (v := 245567980969958424118347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group31.checked 32 (v := 246748572590675835421771) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 4923860736873006155 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4923860736873006155) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4923860736873006155 keys moves eq walked)
end BirchLeaf3x9
namespace BirchLeaf3x10
def keys : List Nat := [5212091113024717899, 1185803711830436021323, 2366395332547847324747, 4727578573982669931595, 7088761815417492538443, 9449945056852315145291, 10630536677569726448715, 11811128298287137752139, 18894678022591605572683, 20075269643309016876107, 21255861264026428179531, 28339410988330896000075, 30700594229765718606923, 37784143954070186427467, 40145327195505009034315, 47228876919809476854859, 49590060161244299461707, 75563075817027348137035, 76743667437744759440459, 80285442299896993350731, 94452541748505928991819, 95633133369223340295243, 151120939542941671556171, 153482122784376494163019, 155843306025811316769867, 158204489267246139376715, 170010405474420252410955, 172371588715855075017803, 188899871405898833265739, 191261054647333655872587, 226678803268855994975307, 245568269200334575830091]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 69 (v := 5212091113024717899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 191 (v := 1185803711830436021323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 118 (v := 2366395332547847324747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 47 (v := 4727578573982669931595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 123 (v := 7088761815417492538443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 168 (v := 9449945056852315145291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 78 (v := 10630536677569726448715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 99 (v := 11811128298287137752139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 150 (v := 18894678022591605572683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 124 (v := 20075269643309016876107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 93 (v := 21255861264026428179531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 155 (v := 28339410988330896000075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 106 (v := 30700594229765718606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 68 (v := 37784143954070186427467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 73 (v := 40145327195505009034315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 34 (v := 47228876919809476854859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 125 (v := 49590060161244299461707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 124 (v := 75563075817027348137035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 102 (v := 76743667437744759440459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 46 (v := 80285442299896993350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 75 (v := 94452541748505928991819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 25 (v := 95633133369223340295243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 183 (v := 151120939542941671556171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 139 (v := 153482122784376494163019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 28 (v := 155843306025811316769867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 118 (v := 158204489267246139376715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 76 (v := 170010405474420252410955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 2 (v := 172371588715855075017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 54 (v := 188899871405898833265739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 86 (v := 191261054647333655872587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 34 (v := 226678803268855994975307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 162 (v := 245568269200334575830091) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2656, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3136, [(0, 6), (5, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5212091113024717899 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5212091113024717899) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5212091113024717899 keys moves eq walked)
end BirchLeaf3x10
namespace BirchLeaf3x11
def keys : List Nat := [5788551865328141387, 2366971793300150748235, 4728155034734973355083, 9450521517604618568779, 11811704759039441175627, 18895254483343908996171, 21256437724778731603019, 28339987449083199423563, 37784720414822489850955, 40145903656257312457803, 47229453380561780278347, 75563652277779651560523, 80286018760649296774219, 94453118209258232415307, 151121516003693974979659, 155843882486563620193355, 170010981935172555834443, 188900447866651136689227, 226679379729608298398795, 231401746212477943612491, 245568845661086879253579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 108 (v := 5788551865328141387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 157 (v := 2366971793300150748235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 84 (v := 4728155034734973355083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 3 (v := 9450521517604618568779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 125 (v := 11811704759039441175627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 187 (v := 18895254483343908996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 127 (v := 21256437724778731603019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 177 (v := 28339987449083199423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 103 (v := 37784720414822489850955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 97 (v := 40145903656257312457803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 57 (v := 47229453380561780278347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 158 (v := 75563652277779651560523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 77 (v := 80286018760649296774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 97 (v := 94453118209258232415307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 29 (v := 151121516003693974979659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 64 (v := 155843882486563620193355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 113 (v := 170010981935172555834443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 89 (v := 188900447866651136689227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 66 (v := 226679379729608298398795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 61 (v := 231401746212477943612491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 184 (v := 245568845661086879253579) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 5788551865328141387 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5788551865328141387) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5788551865328141387 keys moves eq walked)
end BirchLeaf3x11
namespace BirchLeaf3x12
def keys : List Nat := [6076782241479853131, 1186668402958891156555, 2367260023676302459979, 3547851644393713763403, 4728443265111125066827, 7089626506545947673675, 9450809747980770280523, 10631401368698181583947, 11811992989415592887371, 12992584610133004190795, 18895542713720060707915, 20076134334437472011339, 21256725955154883314763, 22437317575872294618187, 28340275679459351135307, 29520867300176762438731, 30701458920894173742155, 31882050541611585045579, 37785008645198641562699, 40146191886633464169547, 47229741610937931990091, 49590924852372754596939, 75563940508155803272267, 76744532128873214575691, 80286306991025448485963, 94453406439634384127051, 95633998060351795430475, 151121804234070126691403, 152302395854787537994827, 155844170716939771905099, 170011270165548707546187, 171191861786266118849611, 188900736097027288400971, 226679667959984450110539, 227860259580701861413963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 121 (v := 6076782241479853131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 17 (v := 1186668402958891156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 170 (v := 2367260023676302459979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 31 (v := 3547851644393713763403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 96 (v := 4728443265111125066827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 140 (v := 7089626506545947673675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 12 (v := 9450809747980770280523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 90 (v := 10631401368698181583947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 134 (v := 11811992989415592887371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 32 (v := 12992584610133004190795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 8 (v := 18895542713720060707915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 135 (v := 20076134334437472011339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 138 (v := 21256725955154883314763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 131 (v := 22437317575872294618187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 185 (v := 28340275679459351135307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 94 (v := 29520867300176762438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 117 (v := 30701458920894173742155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 155 (v := 31882050541611585045579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 116 (v := 37785008645198641562699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 108 (v := 40146191886633464169547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 65 (v := 47229741610937931990091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 134 (v := 49590924852372754596939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 168 (v := 75563940508155803272267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 111 (v := 76744532128873214575691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 86 (v := 80286306991025448485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 105 (v := 94453406439634384127051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 30 (v := 95633998060351795430475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 42 (v := 151121804234070126691403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 135 (v := 152302395854787537994827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 75 (v := 155844170716939771905099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 126 (v := 170011270165548707546187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 15 (v := 171191861786266118849611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 101 (v := 188900736097027288400971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 72 (v := 226679667959984450110539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 167 (v := 227860259580701861413963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (3136, [(0, 10), (1, 3), (2, 5), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (8, 11), (9, 11), (10, 12)]), (3328, [(0, 10), (1, 3), (2, 5), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (9, 12), (10, 12), (11, 12)]), (3344, [(0, 10), (1, 3), (2, 5), (3, 12), (4, 7), (5, 9), (6, 11), (7, 10), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 6076782241479853131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6076782241479853131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6076782241479853131 keys moves eq walked)
end BirchLeaf3x12
