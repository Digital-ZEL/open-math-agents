import Batch008
import Batch009
import Batch010
import Batch024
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
import Batch089
import Batch098
import Batch107
import Batch117
import Batch130
import Batch131
import Batch140
import Batch146
import Batch168
import Batch169
import Batch170
import Batch176
import Batch181
import Batch182
import Batch186
import Batch189
import Batch192
import Batch194
import Batch198
import Batch199
import Batch201
import Batch204
import Batch207
import Batch210
import Batch215
import Batch219
import Batch220
import Batch222
import Batch224
import Batch236
import Batch237
import Batch238
import Batch249
import Batch257
import Batch262
import Batch268
import Batch269
import Batch273
import Batch277
import Batch280
import Batch286
import Batch291
import Batch295
import Batch297
import Batch307
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x22
def keys : List Nat := [25365138968414717003, 4747731621838059930699, 18914831070446995571787, 75583228864882738136139, 80305595347752383349835, 94472694796361318990923, 151141092590797061555275, 170030558522275642410059, 226698956316711384974411, 245588422248189965829195]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 31 (v := 25365138968414717003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 32 (v := 4747731621838059930699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 9 (v := 18914831070446995571787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 124 (v := 75583228864882738136139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 133 (v := 80305595347752383349835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 61 (v := 94472694796361318990923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 86 (v := 151141092590797061555275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 53 (v := 170030558522275642410059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 180 (v := 226698956316711384974411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 154 (v := 245588422248189965829195) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(11, 12)])]
theorem walked : RowMask.check 25365138968414717003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 25365138968414717003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 25365138968414717003 keys moves eq walked)
end CedarLeaf4x22
namespace CedarLeaf4x23
def keys : List Nat := [36894354014483186763, 75594758079928806605899, 151152621805843130025035]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 163 (v := 36894354014483186763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 48 (v := 75594758079928806605899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 16 (v := 151152621805843130025035) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36894354014483186763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36894354014483186763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36894354014483186763 keys moves eq walked)
end CedarLeaf4x23
namespace CedarLeaf4x24
def keys : List Nat := [38047275519090033739, 2399230516953912640587, 4760413758388735247435, 14205146724128025674827, 18927513206997670888523, 23649879689867316102219, 33094612655606606529611, 37816979138476251743307, 42539345621345896957003, 51984078587085187384395, 75595911001433413452875, 77957094242868236059723, 80318277484303058666571, 89763010450042349093963, 94485376932911994307659, 99207743415781639521355, 108652476381520929948747, 113374842864390575162443, 118097209347260220376139, 127541942312999510803531, 151153774727347736872011, 155876141210217382085707, 165320874175956672513099, 170043240658826317726795, 174765607141695962940491, 184210340107435253367883, 188932706590304898581579, 193655073073174543795275, 203099806038913834222667]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 62 (v := 38047275519090033739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 45 (v := 2399230516953912640587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 153 (v := 4760413758388735247435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 183 (v := 14205146724128025674827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 143 (v := 18927513206997670888523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 123 (v := 23649879689867316102219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 34 (v := 33094612655606606529611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 17 (v := 37816979138476251743307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 137 (v := 42539345621345896957003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 64 (v := 51984078587085187384395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 107 (v := 75595911001433413452875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 57 (v := 77957094242868236059723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 41 (v := 80318277484303058666571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 27 (v := 89763010450042349093963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 139 (v := 94485376932911994307659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 29 (v := 99207743415781639521355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 79 (v := 108652476381520929948747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 30 (v := 113374842864390575162443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 167 (v := 118097209347260220376139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 48 (v := 127541942312999510803531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 106 (v := 151153774727347736872011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 57 (v := 155876141210217382085707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 146 (v := 165320874175956672513099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 117 (v := 170043240658826317726795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 133 (v := 174765607141695962940491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 68 (v := 184210340107435253367883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 25 (v := 188932706590304898581579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 140 (v := 193655073073174543795275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 38 (v := 203099806038913834222667) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(3, 4), (6, 7)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(3, 4), (6, 7)]), (416, [(11, 12)]), (480, [(11, 12)]), (640, [(3, 4), (6, 7)]), (1120, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1408, [(3, 4), (6, 7)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (2176, [(3, 4), (6, 7)]), (2432, [(3, 4), (6, 7)]), (2688, [(3, 4), (6, 7)])]
theorem walked : RowMask.check 38047275519090033739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38047275519090033739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38047275519090033739 keys moves eq walked)
end CedarLeaf4x24
namespace CedarLeaf4x25
def keys : List Nat := [39200197023696880715, 4761566679893342094411, 9483933162762987308107, 18928666128502277735499, 37818132059980858590283, 75597063922938020299851, 80319430405807665513547, 85041796888677310727243, 94486529854416601154635, 113375995785895182009419, 151154927648852343718987, 160599660614591634146379, 170044393580330924573771, 188933859511809505428555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 98 (v := 39200197023696880715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 183 (v := 4761566679893342094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 136 (v := 9483933162762987308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 168 (v := 18928666128502277735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 38 (v := 37818132059980858590283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 132 (v := 75597063922938020299851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 63 (v := 80319430405807665513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 128 (v := 85041796888677310727243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 155 (v := 94486529854416601154635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 46 (v := 113375995785895182009419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 141 (v := 151154927648852343718987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 112 (v := 160599660614591634146379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 142 (v := 170044393580330924573771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 43 (v := 188933859511809505428555) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(3, 4), (6, 7), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(3, 4), (6, 7), (11, 12)]), (704, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(3, 4), (6, 7), (11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1664, [(3, 4), (6, 7), (11, 12)]), (1728, [(11, 12)]), (2432, [(3, 4), (6, 7), (11, 12)]), (2688, [(3, 4), (6, 7), (11, 12)])]
theorem walked : RowMask.check 39200197023696880715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39200197023696880715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39200197023696880715 keys moves eq walked)
end CedarLeaf4x25
namespace CedarLeaf4x26
def keys : List Nat := [40353118528303727691, 2401536359963126334539, 4762719601397948941387, 7123902842832771548235, 9485086084267594155083, 11846269325702416761931, 14207452567137239368779, 18929819050006884582475, 21291002291441707189323, 23652185532876529796171, 28374552015746175009867, 37819284981485465437259, 42541651464355110650955, 47264017947224755864651, 51986384430094401078347, 75598216844442627146827, 77959400085877449753675, 80320583327312272360523, 82681766568747094967371, 85042949810181917574219, 87404133051616740181067, 89765316293051562787915, 94487682775921208001611, 96848866017356030608459, 99210049258790853215307, 103932415741660498429003, 113377148707399788856395, 118099515190269434070091, 122821881673139079283787, 127544248156008724497483, 151156080570356950565963, 160600813536096240993355, 170045546501835531420747, 179490279467574821848139, 188935012433314112275531, 198379745399053402702923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 168 (v := 40353118528303727691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 105 (v := 2401536359963126334539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 56 (v := 4762719601397948941387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 1 (v := 7123902842832771548235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 5 (v := 9485086084267594155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 5 (v := 11846269325702416761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 22 (v := 14207452567137239368779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 30 (v := 18929819050006884582475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 153 (v := 21291002291441707189323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 161 (v := 23652185532876529796171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 187 (v := 28374552015746175009867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 98 (v := 37819284981485465437259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 181 (v := 42541651464355110650955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 62 (v := 47264017947224755864651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 76 (v := 51986384430094401078347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 176 (v := 75598216844442627146827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 90 (v := 77959400085877449753675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 99 (v := 80320583327312272360523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 17 (v := 82681766568747094967371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 158 (v := 85042949810181917574219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 65 (v := 87404133051616740181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 44 (v := 89765316293051562787915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 178 (v := 94487682775921208001611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 155 (v := 96848866017356030608459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 47 (v := 99210049258790853215307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 155 (v := 103932415741660498429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 80 (v := 113377148707399788856395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 188 (v := 118099515190269434070091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 135 (v := 122821881673139079283787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 55 (v := 127544248156008724497483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 18 (v := 151156080570356950565963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 169 (v := 160600813536096240993355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 3 (v := 170045546501835531420747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 174 (v := 179490279467574821848139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 102 (v := 188935012433314112275531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 102 (v := 198379745399053402702923) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (352, [(11, 12)]), (416, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1440, [(3, 4), (6, 7), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 40353118528303727691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40353118528303727691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40353118528303727691 keys moves eq walked)
end CedarLeaf4x26
namespace CedarLeaf4x27
def keys : List Nat := [43811883042124268619, 4766178365911769482315, 18933277814520705123403, 37822743745999285978187, 42545110228868931191883, 75601675608956447687755, 80324042091826092901451, 94491141540435028542539, 113380607471913609397323, 118102973954783254611019, 151159539334870771106891, 170049005266349351961675, 188938471197827932816459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 39 (v := 43811883042124268619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 95 (v := 4766178365911769482315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 84 (v := 18933277814520705123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 145 (v := 37822743745999285978187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 15 (v := 42545110228868931191883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 41 (v := 75601675608956447687755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 132 (v := 80324042091826092901451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 28 (v := 94491141540435028542539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 117 (v := 113380607471913609397323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 10 (v := 118102973954783254611019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 79 (v := 151159539334870771106891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 55 (v := 170049005266349351961675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 145 (v := 188938471197827932816459) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(128, [(3, 4), (6, 7)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (384, [(3, 4), (6, 7)]), (448, [(11, 12)]), (640, [(3, 4), (6, 7)]), (704, [(11, 12)]), (1152, [(3, 4), (6, 7)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1408, [(3, 4), (6, 7)]), (1472, [(11, 12)]), (1664, [(3, 4), (6, 7)]), (1728, [(11, 12)])]
theorem walked : RowMask.check 43811883042124268619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43811883042124268619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43811883042124268619 keys moves eq walked)
end CedarLeaf4x27
