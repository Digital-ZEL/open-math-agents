import Batch007
import Batch008
import Batch023
import Batch034
import Batch043
import Batch051
import Batch052
import Batch060
import Batch065
import Batch069
import Batch075
import Batch076
import Batch084
import Batch089
import Batch093
import Batch097
import Batch098
import Batch103
import Batch139
import Batch143
import Batch146
import Batch147
import Batch157
import Batch159
import Batch189
import Batch192
import Batch193
import Batch194
import Batch198
import Batch201
import Batch203
import Batch205
import Batch207
import Batch209
import Batch227
import Batch236
import Batch248
import Batch267
import Batch268
import Batch273
import Batch318
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf5x17
def keys : List Nat := [23059205663938872395, 9467792171403229299787, 18912525137142519727179, 47246724034360391009355, 85025655897317552718923, 94470388863056843146315, 151138786657492585710667, 170028252588971166565451, 245586116314885489984587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 152 (v := 23059205663938872395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 138 (v := 9467792171403229299787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 131 (v := 18912525137142519727179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 88 (v := 47246724034360391009355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 10 (v := 85025655897317552718923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 22 (v := 94470388863056843146315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 21 (v := 151138786657492585710667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 181 (v := 170028252588971166565451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 124 (v := 245586116314885489984587) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (768, [(3, 4), (7, 9), (8, 10)]), (896, [(11, 12)]), (1024, [(3, 4), (7, 9), (8, 10)]), (1408, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1664, [(11, 12)]), (1792, [(7, 8), (11, 12)]), (1920, [(11, 12)]), (3072, [(3, 4), (7, 9), (8, 10)])]
theorem walked : RowMask.check 23059205663938872395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23059205663938872395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23059205663938872395 keys moves eq walked)
end CedarLeaf5x17
namespace CedarLeaf5x18
def keys : List Nat := [24212127168545719371, 2385395368603368326219, 4746578610038190933067, 9468945092907836146763, 11830128334342658753611, 14191311575777481360459, 18913678058647126574155, 21274861300081949181003, 23636044541516771787851, 28358411024386417001547, 47247876955864997856331, 49609060197299820463179, 51970243438734643070027, 66137342887343578711115, 85026808818822159565899, 87387992060256982172747, 89749175301691804779595, 94471541784561449993291, 96832725025996272600139, 99193908267431095206987, 103916274750300740420683, 141695206613257902130251, 151139939578997192557643, 155862306061866837771339, 170029405510475773412427, 174751771993345418626123, 245587269236390096831563, 250309635719259742045259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 6 (v := 24212127168545719371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 101 (v := 2385395368603368326219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 9 (v := 4746578610038190933067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 170 (v := 9468945092907836146763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 72 (v := 11830128334342658753611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 106 (v := 14191311575777481360459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 176 (v := 18913678058647126574155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 50 (v := 21274861300081949181003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 30 (v := 23636044541516771787851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 188 (v := 28358411024386417001547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 108 (v := 47247876955864997856331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 148 (v := 49609060197299820463179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 19 (v := 51970243438734643070027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 97 (v := 66137342887343578711115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 31 (v := 85026808818822159565899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 33 (v := 87387992060256982172747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 167 (v := 89749175301691804779595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 48 (v := 94471541784561449993291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 133 (v := 96832725025996272600139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 159 (v := 99193908267431095206987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 47 (v := 103916274750300740420683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 30 (v := 141695206613257902130251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 65 (v := 151139939578997192557643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 161 (v := 155862306061866837771339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 32 (v := 170029405510475773412427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 88 (v := 174751771993345418626123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 144 (v := 245587269236390096831563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 11 (v := 250309635719259742045259) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(3, 4), (7, 9), (8, 10)]), (608, [(11, 12)]), (736, [(11, 12)]), (768, [(3, 4), (7, 9), (8, 10)]), (800, [(3, 4), (7, 9), (8, 10)]), (832, [(3, 4), (7, 9), (8, 10)]), (864, [(11, 12)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1024, [(3, 4), (7, 9), (8, 10)]), (1056, [(3, 4), (7, 9), (8, 10)]), (1088, [(3, 4), (7, 9), (8, 10)]), (1120, [(11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(3, 4), (7, 9), (8, 10)]), (1632, [(11, 12)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(11, 12)]), (1728, [(5, 6), (11, 12)]), (1760, [(11, 12)]), (1792, [(3, 4), (7, 9), (8, 10)]), (1824, [(7, 8), (11, 12)]), (1856, [(5, 6), (7, 8), (11, 12)]), (1888, [(11, 12)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2016, [(11, 12)]), (3072, [(3, 4), (7, 9), (8, 10)]), (3136, [(3, 4), (7, 9), (8, 10)])]
theorem walked : RowMask.check 24212127168545719371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24212127168545719371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24212127168545719371 keys moves eq walked)
end CedarLeaf5x18
namespace CedarLeaf5x19
def keys : List Nat := [26517970177759413323, 2387701211612582020171, 7110067694482227233867, 9471250935917049840715, 11832434177351872447563, 16554800660221517661259, 18915983901656340268107, 21277167143091162874955, 25999533625960808088651, 28360716867395630695499, 30721900108830453302347, 47250182798874211550283, 49611366040309034157131, 54333732523178679370827, 66139648730352792405067, 68500831971787615011915, 85029114661831373259851, 87390297903266195866699, 92112664386135841080395, 94473847627570663687243, 96835030869005486294091, 101557397351875131507787, 103918580593309954114635, 106279763834744776721483, 141697512456267115824203, 144058695697701938431051, 151142245422006406251595, 170031711353484987106379, 245589575079399310525515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 50 (v := 26517970177759413323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 127 (v := 2387701211612582020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 78 (v := 7110067694482227233867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 3 (v := 9471250935917049840715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 89 (v := 11832434177351872447563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 77 (v := 16554800660221517661259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 28 (v := 18915983901656340268107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 72 (v := 21277167143091162874955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 27 (v := 25999533625960808088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 20 (v := 28360716867395630695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 142 (v := 30721900108830453302347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 125 (v := 47250182798874211550283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 158 (v := 49611366040309034157131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 124 (v := 54333732523178679370827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 111 (v := 66139648730352792405067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 103 (v := 68500831971787615011915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 45 (v := 85029114661831373259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 35 (v := 87390297903266195866699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 183 (v := 92112664386135841080395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 75 (v := 94473847627570663687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 137 (v := 96835030869005486294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 79 (v := 101557397351875131507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 61 (v := 103918580593309954114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 7 (v := 106279763834744776721483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 37 (v := 141697512456267115824203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 136 (v := 144058695697701938431051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 102 (v := 151142245422006406251595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 69 (v := 170031711353484987106379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 165 (v := 245589575079399310525515) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (512, [(3, 4), (7, 9), (8, 10)]), (544, [(3, 4), (7, 9), (8, 10)]), (576, [(5, 6)]), (608, [(3, 4), (7, 9), (8, 10)]), (704, [(5, 6)]), (768, [(3, 4), (7, 9), (8, 10)]), (800, [(3, 4), (7, 9), (8, 10)]), (832, [(5, 6)]), (864, [(3, 4), (7, 9), (8, 10)]), (960, [(5, 6)]), (992, [(11, 12)]), (1024, [(3, 4), (7, 9), (8, 10)]), (1056, [(3, 4), (7, 9), (8, 10)]), (1088, [(5, 6)]), (1120, [(3, 4), (7, 9), (8, 10)]), (1216, [(5, 6)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (1504, [(11, 12)]), (1536, [(3, 4), (7, 9), (8, 10)]), (1568, [(3, 4), (7, 9), (8, 10)]), (1600, [(5, 6)]), (1632, [(3, 4), (7, 9), (8, 10)]), (1664, [(3, 4), (7, 9), (8, 10)]), (1696, [(3, 4), (7, 9), (8, 10)]), (1728, [(5, 6)]), (1760, [(11, 12)]), (1792, [(3, 4), (7, 9), (8, 10)]), (1824, [(3, 4), (7, 9), (8, 10)]), (1856, [(5, 6)]), (1888, [(7, 8), (11, 12)]), (1984, [(5, 6)]), (3072, [(3, 4), (7, 9), (8, 10)])]
theorem walked : RowMask.check 26517970177759413323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 26517970177759413323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 26517970177759413323 keys moves eq walked)
end CedarLeaf5x19
