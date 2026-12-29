import Batch009
import Batch010
import Batch017
import Batch024
import Batch028
import Batch034
import Batch035
import Batch039
import Batch043
import Batch052
import Batch053
import Batch056
import Batch060
import Batch076
import Batch077
import Batch080
import Batch084
import Batch086
import Batch098
import Batch099
import Batch101
import Batch104
import Batch117
import Batch130
import Batch150
import Batch169
import Batch170
import Batch173
import Batch174
import Batch176
import Batch182
import Batch184
import Batch186
import Batch198
import Batch199
import Batch200
import Batch201
import Batch215
import Batch225
import Batch237
import Batch238
import Batch244
import Batch257
import Batch260
import Batch268
import Batch269
import Batch271
import Batch277
import Batch279
import Batch286
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x31
def keys : List Nat := [39204128877244253259, 4761570611746889466955, 9483937094616534680651, 18928670060355825108043, 28373403026095115535435, 37818135991834405962827, 56707601923312986817611, 75597067854791567672395, 80319434337661212886091, 94486533786270148527179, 113375999717748729381963, 132265465649227310236747, 151154931580705891091531, 160599664546445181518923, 170044397512184471946315, 179489130477923762373707, 188933863443663052801099, 207823329375141633655883]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 107 (v := 39204128877244253259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 191 (v := 4761570611746889466955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 144 (v := 9483937094616534680651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 173 (v := 18928670060355825108043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 145 (v := 28373403026095115535435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 46 (v := 37818135991834405962827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 75 (v := 56707601923312986817611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 141 (v := 75597067854791567672395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 69 (v := 80319434337661212886091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 160 (v := 94486533786270148527179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 54 (v := 113375999717748729381963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 15 (v := 132265465649227310236747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 150 (v := 151154931580705891091531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 120 (v := 160599664546445181518923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 147 (v := 170044397512184471946315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 138 (v := 179489130477923762373707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 51 (v := 188933863443663052801099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 122 (v := 207823329375141633655883) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)]), (1856, [(11, 12)])]
theorem walked : RowMask.check 39204128877244253259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39204128877244253259) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39204128877244253259 keys moves eq walked)
end DeltaLeaf3x31
namespace DeltaLeaf3x32
def keys : List Nat := [39780589629547676747, 1220372210346958980171, 2400963831064370283595, 4762147072499192890443, 5942738693216604193867, 7123330313934015497291, 9484513555368838104139, 10665105176086249407563, 11845696796803660710987, 18929246521108128531531, 20109838141825539834955, 21290429762542951138379, 28373979486847418958923, 29554571107564830262347, 30735162728282241565771, 37818712452586709386315, 42541078935456354600011, 56708178384065290241099, 75597644315543871095883, 76778235936261282399307, 77958827556978693702731, 80320010798413516309579, 82681194039848338916427, 94487110247022451950667, 95667701867739863254091, 96848293488457274557515, 113376576178501032805451, 132266042109979613660235, 151155508041458194515019, 153516691282893017121867, 160600241007197484942411, 162961424248632307549259, 170044973972936775369803, 172406157214371597976651, 179489706938676065797195, 181850890180110888404043, 188934439904415356224587, 207823905835893937079371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 143 (v := 39780589629547676747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 84 (v := 1220372210346958980171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 80 (v := 2400963831064370283595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 33 (v := 4762147072499192890443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 64 (v := 5942738693216604193867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 170 (v := 7123330313934015497291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 176 (v := 9484513555368838104139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 107 (v := 10665105176086249407563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 175 (v := 11845696796803660710987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 9 (v := 18929246521108128531531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 154 (v := 20109838141825539834955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 138 (v := 21290429762542951138379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 170 (v := 28373979486847418958923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 43 (v := 29554571107564830262347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 7 (v := 30735162728282241565771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 77 (v := 37818712452586709386315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 162 (v := 42541078935456354600011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 87 (v := 56708178384065290241099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 163 (v := 75597644315543871095883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 182 (v := 76778235936261282399307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 82 (v := 77958827556978693702731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 89 (v := 80320010798413516309579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 10 (v := 82681194039848338916427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 171 (v := 94487110247022451950667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 123 (v := 95667701867739863254091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 152 (v := 96848293488457274557515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 69 (v := 113376576178501032805451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 18 (v := 132266042109979613660235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 185 (v := 151155508041458194515019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 43 (v := 153516691282893017121867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 151 (v := 160600241007197484942411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 127 (v := 162961424248632307549259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 174 (v := 170044973972936775369803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 94 (v := 172406157214371597976651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 161 (v := 179489706938676065797195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 49 (v := 181850890180110888404043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 81 (v := 188934439904415356224587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 134 (v := 207823905835893937079371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1072, [(11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 39780589629547676747 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39780589629547676747) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39780589629547676747 keys moves eq walked)
end DeltaLeaf3x32
namespace DeltaLeaf3x33
def keys : List Nat := [40933511134154523723, 1221525131851565827147, 3582708373286388433995, 4763299994003799737419, 5943891614721211040843, 9485666476873444951115, 10666258097590856254539, 18930399442612735378507, 20110991063330146681931, 22472174304764969288779, 28375132408352025805899, 29555724029069437109323, 37819865374091316233291, 42542231856960961446987, 56709331305569897088075, 75598797237048477942859, 76779388857765889246283, 80321163719918123156555, 81501755340635534459979, 94488263168527058797643, 95668854789244470101067, 113377729100005639652427, 132267195031484220507211, 151156660962962801361995, 160601393928702091789387, 170046126894441382216779, 179490859860180672644171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 184 (v := 40933511134154523723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 108 (v := 1221525131851565827147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 89 (v := 3582708373286388433995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 70 (v := 4763299994003799737419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 88 (v := 5943891614721211040843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 17 (v := 9485666476873444951115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 118 (v := 10666258097590856254539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 41 (v := 18930399442612735378507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 170 (v := 20110991063330146681931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 36 (v := 22472174304764969288779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 6 (v := 28375132408352025805899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 47 (v := 29555724029069437109323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 108 (v := 37819865374091316233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 189 (v := 42542231856960961446987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 100 (v := 56709331305569897088075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 189 (v := 75598797237048477942859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 2 (v := 76779388857765889246283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 109 (v := 80321163719918123156555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 127 (v := 81501755340635534459979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 185 (v := 94488263168527058797643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 129 (v := 95668854789244470101067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 86 (v := 113377729100005639652427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 22 (v := 132267195031484220507211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 34 (v := 151156660962962801361995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 181 (v := 160601393928702091789387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 14 (v := 170046126894441382216779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 185 (v := 179490859860180672644171) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (160, [(4, 5)]), (176, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1056, [(4, 5)]), (1072, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (1120, [(4, 5)]), (1136, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (1312, [(4, 5)]), (1328, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 40933511134154523723 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40933511134154523723) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40933511134154523723 keys moves eq walked)
end DeltaLeaf3x33
namespace DeltaLeaf3x34
def keys : List Nat := [46121657904885335115, 18935587589383466189899, 37825053520862047044683, 75603985383819208754251, 94493451315297789609035, 113382917246776370463819, 151161849109733532173387, 188940780972690693882955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 69 (v := 46121657904885335115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 109 (v := 18935587589383466189899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 171 (v := 37825053520862047044683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 70 (v := 75603985383819208754251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 50 (v := 94493451315297789609035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 138 (v := 113382917246776370463819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 107 (v := 151161849109733532173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 170 (v := 188940780972690693882955) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1792, [(11, 12)])]
theorem walked : RowMask.check 46121657904885335115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46121657904885335115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46121657904885335115 keys moves eq walked)
end DeltaLeaf3x34
