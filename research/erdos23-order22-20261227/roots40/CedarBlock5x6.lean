import Batch001
import Batch002
import Batch012
import Batch018
import Batch019
import Batch025
import Batch028
import Batch030
import Batch036
import Batch039
import Batch040
import Batch041
import Batch044
import Batch047
import Batch048
import Batch057
import Batch063
import Batch068
import Batch094
import Batch095
import Batch101
import Batch102
import Batch105
import Batch108
import Batch118
import Batch125
import Batch131
import Batch135
import Batch136
import Batch142
import Batch145
import Batch147
import Batch156
import Batch158
import Batch160
import Batch161
import Batch216
import Batch217
import Batch220
import Batch226
import Batch227
import Batch230
import Batch246
import Batch254
import Batch262
import Batch275
import Batch276
import Batch280
import Batch293
import Batch294
import Batch296
import Batch300
import Batch301
import Batch328
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x5
def keys : List Nat := [2018388204863915083, 592314198563569566795, 1772905819280980870219, 2363201629639686521931, 2953497439998392173643, 4134089060715803477067, 4724384871074509128779, 5314680681433214780491, 6495272302150626083915, 7085568112509331735627, 7675863922868037387339, 9446751353944154342475, 11807934595378976949323, 14169117836813799556171, 16530301078248622163019, 28336217285422735197259, 30697400526857557804107, 33058583768292380410955, 35419767009727203017803, 38371246061520731276363, 40732429302955553883211, 43093612544390376490059, 45454795785825199096907, 47225683216901316052043, 49586866458336138658891, 51948049699770961265739, 54309232941205783872587, 66115149148379896906827, 68476332389814719513675, 70837515631249542120523, 73198698872684364727371, 113929109787435054695499, 116290293028869877302347, 118651476270304699909195, 121012659511739522516043, 141673012874294220325963, 144034196115729042932811, 146395379357163865539659, 151117745840033510753355, 155840112322903155967051, 160562478805772801180747, 165284845288642446394443, 179451944737251382035531, 184174311220121027249227, 198341410668729962890315, 203063777151599608104011, 217230876600208543745099, 221953243083078188958795, 292788740326122867164235]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 135 (v := 2018388204863915083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 23 (v := 592314198563569566795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 31 (v := 1772905819280980870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 112 (v := 2363201629639686521931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 105 (v := 2953497439998392173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 130 (v := 4134089060715803477067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 6 (v := 4724384871074509128779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 67 (v := 5314680681433214780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 139 (v := 6495272302150626083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 138 (v := 7085568112509331735627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 111 (v := 7675863922868037387339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 102 (v := 9446751353944154342475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 126 (v := 11807934595378976949323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 149 (v := 14169117836813799556171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 54 (v := 16530301078248622163019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 158 (v := 28336217285422735197259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 189 (v := 30697400526857557804107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 160 (v := 33058583768292380410955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 122 (v := 35419767009727203017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 187 (v := 38371246061520731276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 49 (v := 40732429302955553883211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 117 (v := 43093612544390376490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 18 (v := 45454795785825199096907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 65 (v := 47225683216901316052043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 37 (v := 49586866458336138658891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 7 (v := 51948049699770961265739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 6 (v := 54309232941205783872587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 21 (v := 66115149148379896906827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 151 (v := 68476332389814719513675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 35 (v := 70837515631249542120523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 118 (v := 73198698872684364727371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 68 (v := 113929109787435054695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 79 (v := 116290293028869877302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 65 (v := 118651476270304699909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 132 (v := 121012659511739522516043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 95 (v := 141673012874294220325963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 127 (v := 144034196115729042932811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 179 (v := 146395379357163865539659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 68 (v := 151117745840033510753355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 170 (v := 155840112322903155967051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 68 (v := 160562478805772801180747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 3 (v := 165284845288642446394443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 186 (v := 179451944737251382035531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 15 (v := 184174311220121027249227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 158 (v := 198341410668729962890315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 190 (v := 203063777151599608104011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 79 (v := 217230876600208543745099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 100 (v := 221953243083078188958795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 0 (v := 292788740326122867164235) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(3, 4), (7, 9), (8, 10)]), (48, [(3, 4), (7, 9), (8, 10)]), (80, [(3, 4), (7, 9), (8, 10)]), (112, [(3, 4), (7, 9), (8, 10)]), (120, [(11, 12)]), (144, [(3, 4), (7, 9), (8, 10)]), (176, [(3, 4), (7, 9), (8, 10)]), (208, [(3, 4), (7, 9), (8, 10)]), (240, [(3, 4), (7, 9), (8, 10)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (400, [(3, 4), (7, 9), (8, 10)]), (432, [(3, 4), (7, 9), (8, 10)]), (464, [(3, 4), (7, 9), (8, 10)]), (496, [(3, 4), (7, 9), (8, 10)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(3, 4), (7, 9), (8, 10)]), (608, [(3, 4), (7, 9), (8, 10)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1024, [(9, 10)]), (1032, [(9, 10)]), (1056, [(9, 10)]), (1064, [(9, 10)]), (1088, [(9, 10)]), (1096, [(9, 10)]), (1120, [(9, 10)]), (1128, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(9, 10)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(3, 4), (7, 9), (8, 10)]), (1632, [(3, 4), (7, 9), (8, 10)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(3, 4), (7, 9), (8, 10)]), (1728, [(3, 4), (7, 9), (8, 10)]), (1760, [(3, 4), (7, 9), (8, 10)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(7, 8)]), (2016, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 5), (5, 6), (6, 10), (8, 12), (9, 12), (10, 12), (11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2560, [(3, 4), (7, 9), (8, 10)]), (2624, [(3, 4), (7, 9), (8, 10)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3072, [(9, 10)]), (3136, [(9, 10)]), (3200, [(9, 10)]), (3264, [(9, 10)]), (3328, [(9, 10)]), (3392, [(9, 10)]), (3456, [(9, 10)]), (3520, [(9, 10)]), (3584, [(3, 4), (7, 9), (8, 10)]), (3648, [(3, 4), (7, 9), (8, 10)]), (3712, [(3, 4), (7, 9), (8, 10)]), (3776, [(3, 4), (7, 9), (8, 10)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 2018388204863915083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2018388204863915083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2018388204863915083 keys moves eq walked)
end CedarLeaf5x5
namespace CedarLeaf5x6
def keys : List Nat := [3459540085622473803, 2364642781520445080651, 7087009264390090294347, 9448192505824912901195, 11809375747259735508043, 28337658437303493755979, 30698841678738316362827, 47227124368782074610763, 49588307610216897217611, 66116590300260655465547, 68477773541695478072395, 141674454026174978884683, 144035637267609801491531, 151119186991914269312075, 160563919957653559739467, 179453385889132140594251, 198342851820610721449035, 217232317752089302303819, 292790181478003625722955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 68 (v := 3459540085622473803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 180 (v := 2364642781520445080651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 8 (v := 7087009264390090294347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 22 (v := 9448192505824912901195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 187 (v := 11809375747259735508043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 56 (v := 28337658437303493755979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 39 (v := 30698841678738316362827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 139 (v := 47227124368782074610763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 73 (v := 49588307610216897217611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 65 (v := 66116590300260655465547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 175 (v := 68477773541695478072395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 124 (v := 141674454026174978884683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 128 (v := 144035637267609801491531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 187 (v := 151119186991914269312075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 175 (v := 160563919957653559739467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 80 (v := 179453385889132140594251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 36 (v := 198342851820610721449035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 119 (v := 217232317752089302303819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch328.checked 29 (v := 292790181478003625722955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(5, 6)]), (480, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(5, 6)]), (608, [(11, 12)]), (704, [(5, 6)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(11, 12)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(11, 12)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(11, 12)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(11, 12)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1504, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(5, 6)]), (1632, [(11, 12)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(3, 4), (7, 9), (8, 10)]), (1728, [(5, 6)]), (1760, [(11, 12)]), (1792, [(7, 8)]), (1824, [(7, 8)]), (1856, [(7, 8)]), (1888, [(11, 12)]), (1984, [(5, 6)]), (2016, [(11, 12)]), (2304, [(7, 8)]), (2560, [(3, 4), (7, 9), (8, 10)]), (2816, [(7, 8)]), (3072, [(9, 10)]), (3200, [(9, 10)]), (3328, [(9, 10)]), (3456, [(9, 10)]), (3584, [(3, 4), (7, 9), (8, 10)]), (3712, [(3, 4), (7, 9), (8, 10)]), (3840, [(7, 8)])]
theorem walked : RowMask.check 3459540085622473803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459540085622473803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459540085622473803 keys moves eq walked)
end CedarLeaf5x6
