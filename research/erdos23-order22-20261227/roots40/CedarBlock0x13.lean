import Batch003
import Batch012
import Batch015
import Batch020
import Batch025
import Batch027
import Batch031
import Batch041
import Batch048
import Batch049
import Batch054
import Batch055
import Batch058
import Batch061
import Batch062
import Batch072
import Batch073
import Batch079
import Batch082
import Batch085
import Batch095
import Batch096
import Batch100
import Batch102
import Batch104
import Batch112
import Batch119
import Batch120
import Batch127
import Batch128
import Batch137
import Batch141
import Batch212
import Batch216
import Batch218
import Batch221
import Batch223
import Batch232
import Batch240
import Batch247
import Batch266
import Batch270
import Batch283
import Batch287
import Batch290
import Batch323
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf0x11
def keys : List Nat := [5774901428469302347, 2366958142863291909195, 4728141384298114516043, 9450507867167759729739, 11811691108602582336587, 18895240832907050157131, 21256424074341872763979, 28339973798646340584523, 37784706764385631011915, 42507073247255276225611, 47229439730124921439307, 113342570490299954431051, 118064936973169599644747, 122787303456039244858443, 151121502353257116140619, 155843868836126761354315, 170010968284735696995403, 188900434216214277850187, 193622800699083923063883, 264458297942128601269323, 269180664424998246483019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 92 (v := 5774901428469302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 141 (v := 2366958142863291909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 68 (v := 4728141384298114516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 187 (v := 9450507867167759729739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 117 (v := 11811691108602582336587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 171 (v := 18895240832907050157131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 113 (v := 21256424074341872763979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 171 (v := 28339973798646340584523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 87 (v := 37784706764385631011915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 181 (v := 42507073247255276225611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 50 (v := 47229439730124921439307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 104 (v := 113342570490299954431051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 101 (v := 118064936973169599644747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 88 (v := 122787303456039244858443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 13 (v := 151121502353257116140619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 48 (v := 155843868836126761354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 97 (v := 170010968284735696995403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 73 (v := 188900434216214277850187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 123 (v := 193622800699083923063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 104 (v := 264458297942128601269323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 146 (v := 269180664424998246483019) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 5774901428469302347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5774901428469302347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5774901428469302347 keys moves eq walked)
end CedarLeaf0x11
namespace CedarLeaf0x12
def keys : List Nat := [6063131804621014091, 596358942163326665803, 1186654752522032317515, 2367246373239443620939, 2957542183598149272651, 3547837993956854924363, 4728429614674266227787, 7089612856109088834635, 9450796097543911441483, 10041091907902617093195, 10631387718261322744907, 11811979338978734048331, 12402275149337439700043, 12992570959696145351755, 18895529063283201868875, 20076120684000613172299, 21256712304718024475723, 22437303925435435779147, 28340262029022492296267, 29520853649739903599691, 30701445270457314903115, 31882036891174726206539, 37784994994761782723659, 38375290805120488375371, 38965586615479194027083, 42507361477631427937355, 47229727960501073151051, 47820023770859778802763, 48410319581218484454475, 113342858720676106142795, 113933154531034811794507, 114523450341393517446219, 118065225203545751356491, 122787591686415396570187, 123377887496774102221899, 123968183307132807873611, 151121790583633267852363, 152302382204350679155787, 155844157066502913066059, 170011256515111848707147, 171191848135829260010571, 188900722446590429561931, 190081314067307840865355, 193623088929460074775627, 264458586172504752981067, 265639177793222164284491, 269180952655374398194763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 114 (v := 6063131804621014091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 77 (v := 596358942163326665803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 10 (v := 1186654752522032317515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 163 (v := 2367246373239443620939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 131 (v := 2957542183598149272651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 24 (v := 3547837993956854924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 89 (v := 4728429614674266227787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 133 (v := 7089612856109088834635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 8 (v := 9450796097543911441483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 63 (v := 10041091907902617093195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 86 (v := 10631387718261322744907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 130 (v := 11811979338978734048331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 109 (v := 12402275149337439700043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 28 (v := 12992570959696145351755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 1 (v := 18895529063283201868875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 131 (v := 20076120684000613172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 133 (v := 21256712304718024475723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 129 (v := 22437303925435435779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 181 (v := 28340262029022492296267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 93 (v := 29520853649739903599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 114 (v := 30701445270457314903115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 154 (v := 31882036891174726206539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 109 (v := 37784994994761782723659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 41 (v := 38375290805120488375371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 38 (v := 38965586615479194027083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 8 (v := 42507361477631427937355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 61 (v := 47229727960501073151051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 29 (v := 47820023770859778802763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 73 (v := 48410319581218484454475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 115 (v := 113342858720676106142795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 87 (v := 113933154531034811794507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 127 (v := 114523450341393517446219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 109 (v := 118065225203545751356491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 92 (v := 122787591686415396570187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 35 (v := 123377887496774102221899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 45 (v := 123968183307132807873611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 35 (v := 151121790583633267852363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 128 (v := 152302382204350679155787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 69 (v := 155844157066502913066059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 119 (v := 170011256515111848707147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 11 (v := 171191848135829260010571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 95 (v := 188900722446590429561931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 124 (v := 190081314067307840865355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 142 (v := 193623088929460074775627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 112 (v := 264458586172504752981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 9 (v := 265639177793222164284491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 152 (v := 269180952655374398194763) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (184, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (536, [(11, 12)]), (664, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1040, [(9, 10)]), (1048, [(11, 12)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1160, [(9, 10)]), (1168, [(9, 10)]), (1176, [(11, 12)]), (1216, [(9, 10)]), (1560, [(11, 12)]), (1688, [(11, 12)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3088, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 6063131804621014091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6063131804621014091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6063131804621014091 keys moves eq walked)
end CedarLeaf0x12
namespace CedarLeaf0x13
def keys : List Nat := [6351362180772725835, 1186942982898184029259, 2367534603615595332683, 3548126224333006636107, 4728717845050417939531, 7089901086485240546379, 9451084327920063153227, 10631675948637474456651, 11812267569354885760075, 12992859190072297063499, 18895817293659353580619, 20076408914376764884043, 21257000535094176187467, 22437592155811587490891, 28340550259398644008011, 29521141880116055311435, 30701733500833466614859, 37785283225137934435403, 38965874845855345738827, 42507649708007579649099, 47230016190877224862795, 48410607811594636166219, 113343146951052257854539, 114523738571769669157963, 118065513433921903068235, 122787879916791548281931, 123968471537508959585355, 151122078814009419564107, 155844445296879064777803, 170011544745488000418891, 188901010676966581273675, 193623377159836226487371, 264458874402880904692811, 269181240885750549906507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 135 (v := 6351362180772725835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 30 (v := 1186942982898184029259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 179 (v := 2367534603615595332683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 43 (v := 3548126224333006636107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 109 (v := 4728717845050417939531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 148 (v := 7089901086485240546379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 23 (v := 9451084327920063153227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 100 (v := 10631675948637474456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 141 (v := 11812267569354885760075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 41 (v := 12992859190072297063499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 22 (v := 18895817293659353580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 148 (v := 20076408914376764884043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 147 (v := 21257000535094176187467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 143 (v := 22437592155811587490891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 3 (v := 28340550259398644008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 104 (v := 29521141880116055311435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 123 (v := 30701733500833466614859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 128 (v := 37785283225137934435403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 43 (v := 38965874845855345738827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 25 (v := 42507649708007579649099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 75 (v := 47230016190877224862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 75 (v := 48410607811594636166219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch212.checked 127 (v := 113343146951052257854539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 128 (v := 114523738571769669157963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 119 (v := 118065513433921903068235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 102 (v := 122787879916791548281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 46 (v := 123968471537508959585355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 56 (v := 151122078814009419564107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 88 (v := 155844445296879064777803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 140 (v := 170011544745488000418891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 112 (v := 188901010676966581273675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 157 (v := 193623377159836226487371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch323.checked 121 (v := 264458874402880904692811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 159 (v := 269181240885750549906507) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1040, [(9, 10)]), (1088, [(9, 10)]), (1152, [(9, 10)]), (1168, [(9, 10)]), (1216, [(9, 10)]), (1728, [(0, 2), (1, 6), (2, 7), (3, 9), (4, 10), (5, 7), (6, 12), (7, 12), (8, 9), (9, 10), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (3072, [(9, 10)]), (3136, [(9, 10)])]
theorem walked : RowMask.check 6351362180772725835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6351362180772725835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6351362180772725835 keys moves eq walked)
end CedarLeaf0x13
