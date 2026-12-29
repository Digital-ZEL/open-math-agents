import Batch006
import Batch008
import Batch022
import Batch023
import Batch034
import Batch042
import Batch043
import Batch052
import Batch060
import Batch069
import Batch074
import Batch076
import Batch083
import Batch084
import Batch089
import Batch092
import Batch093
import Batch098
import Batch103
import Batch109
import Batch115
import Batch123
import Batch134
import Batch147
import Batch149
import Batch150
import Batch152
import Batch154
import Batch155
import Batch157
import Batch159
import Batch168
import Batch176
import Batch181
import Batch185
import Batch189
import Batch192
import Batch198
import Batch201
import Batch203
import Batch205
import Batch207
import Batch209
import Batch214
import Batch217
import Batch220
import Batch224
import Batch225
import Batch227
import Batch234
import Batch236
import Batch248
import Batch257
import Batch285
import Batch308
import Batch312
import Batch315
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf0x17
def keys : List Nat := [17294880169904866379, 2378478121604727473227, 7100844604474372686923, 16545577570213663114315, 18906760811648485721163, 21267944053083308328011, 25990310535952953541707, 35435043501692243969099, 37796226743127066575947, 40157409984561889182795, 44879776467431534396491, 54324509433170824823883, 56685692674605647430731, 59046875916040470037579, 63769242398910115251275, 113354090469041389995083, 115715273710476212601931, 120437640193345857815627, 132243556400519970849867, 134604739641954793456715, 151133022331998551704651, 188911954194955713414219, 264469817920870036833355]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 89 (v := 17294880169904866379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 125 (v := 2378478121604727473227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 141 (v := 7100844604474372686923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 15 (v := 16545577570213663114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 178 (v := 18906760811648485721163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 158 (v := 21267944053083308328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 175 (v := 25990310535952953541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 7 (v := 35435043501692243969099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 15 (v := 37796226743127066575947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 122 (v := 40157409984561889182795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 26 (v := 44879776467431534396491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 81 (v := 54324509433170824823883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 84 (v := 56685692674605647430731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 77 (v := 59046875916040470037579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 86 (v := 63769242398910115251275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 56 (v := 113354090469041389995083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 39 (v := 115715273710476212601931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 119 (v := 120437640193345857815627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 178 (v := 132243556400519970849867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 106 (v := 134604739641954793456715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 167 (v := 151133022331998551704651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 161 (v := 188911954194955713414219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 183 (v := 264469817920870036833355) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (128, [(6, 7)]), (160, [(6, 7)]), (192, [(5, 6)]), (320, [(5, 6)]), (384, [(6, 7)]), (416, [(6, 7)]), (448, [(5, 6)]), (576, [(5, 6)]), (640, [(6, 7)]), (672, [(6, 7)]), (704, [(5, 6)]), (832, [(5, 6)]), (896, [(6, 7)]), (928, [(6, 7)]), (960, [(5, 6)]), (1024, [(9, 10)]), (1056, [(9, 10)]), (1088, [(9, 10)]), (1120, [(9, 10)]), (1152, [(9, 10)]), (1184, [(9, 10)]), (1216, [(9, 10)]), (1248, [(9, 10)]), (1280, [(9, 10)]), (1312, [(9, 10)]), (1344, [(9, 10)]), (1376, [(9, 10)]), (1408, [(9, 10)]), (1440, [(9, 10)]), (1472, [(9, 10)]), (1600, [(5, 6)]), (1664, [(6, 7)]), (1696, [(6, 7)]), (1728, [(5, 6)]), (1856, [(5, 6)]), (1920, [(6, 7)]), (3072, [(9, 10)])]
theorem walked : RowMask.check 17294880169904866379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 17294880169904866379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 17294880169904866379 keys moves eq walked)
end BirchLeaf0x17
namespace BirchLeaf0x18
def keys : List Nat := [27671173711366489163, 18917137105189947343947, 56696068968147109053515, 75585534899625689908299, 94475000831104270763083, 151143398625540013327435, 226701262351454336746571]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 63 (v := 27671173711366489163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 40 (v := 18917137105189947343947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 186 (v := 56696068968147109053515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 150 (v := 75585534899625689908299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 85 (v := 94475000831104270763083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 114 (v := 151143398625540013327435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 11 (v := 226701262351454336746571) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (1536, [(8, 9)]), (1792, [(11, 12)])]
theorem walked : RowMask.check 27671173711366489163 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27671173711366489163) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27671173711366489163 keys moves eq walked)
end BirchLeaf0x18
namespace BirchLeaf0x19
def keys : List Nat := [28824095215973336139, 2390007336650795942987, 4751190578085618549835, 18918290026694554190923, 21279473268129376797771, 23640656509564199404619, 56697221889651715900491, 59058405131086538507339, 61419588372521361114187, 75586687821130296755275, 77947871062565119362123, 80309054303999941968971, 94476153752608877610059, 96837336994043700216907, 99198520235478522823755, 132255085615566039319627, 151144551547044620174411, 155866918029914265388107, 226702415272958943593547, 231424781755828588807243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 88 (v := 28824095215973336139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 149 (v := 2390007336650795942987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 60 (v := 4751190578085618549835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 63 (v := 18918290026694554190923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 88 (v := 21279473268129376797771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 71 (v := 23640656509564199404619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 12 (v := 56697221889651715900491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 133 (v := 59058405131086538507339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 42 (v := 61419588372521361114187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 170 (v := 75586687821130296755275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 30 (v := 77947871062565119362123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 158 (v := 80309054303999941968971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 97 (v := 94476153752608877610059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 142 (v := 96837336994043700216907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 190 (v := 99198520235478522823755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 190 (v := 132255085615566039319627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 138 (v := 151144551547044620174411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 188 (v := 155866918029914265388107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 31 (v := 226702415272958943593547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 115 (v := 231424781755828588807243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(6, 7)]), (160, [(11, 12)]), (192, [(5, 6), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(6, 7)]), (416, [(11, 12)]), (448, [(5, 6), (11, 12)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(11, 12)]), (640, [(8, 9)]), (672, [(11, 12)]), (704, [(8, 9)]), (736, [(11, 12)]), (864, [(11, 12)]), (896, [(6, 7)]), (928, [(11, 12)]), (960, [(5, 6), (11, 12)]), (992, [(11, 12)]), (1120, [(11, 12)]), (1152, [(6, 7)]), (1184, [(11, 12)]), (1216, [(5, 6), (11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1408, [(6, 7)]), (1440, [(11, 12)]), (1472, [(5, 6), (11, 12)]), (1504, [(11, 12)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(11, 12)]), (1664, [(8, 9)]), (1696, [(11, 12)]), (1728, [(8, 9)]), (1760, [(11, 12)]), (1824, [(11, 12)]), (1856, [(5, 6), (11, 12)]), (1888, [(11, 12)]), (1920, [(6, 7)]), (1952, [(11, 12)]), (1984, [(5, 6), (11, 12)]), (2176, [(6, 7)]), (2240, [(5, 6), (11, 12)]), (3200, [(6, 7)]), (3264, [(5, 6), (11, 12)])]
theorem walked : RowMask.check 28824095215973336139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 28824095215973336139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 28824095215973336139 keys moves eq walked)
end BirchLeaf0x19
namespace BirchLeaf0x20
def keys : List Nat := [31129938225187030091, 2392313179660009636939, 7114679662529654850635, 9475862903964477457483, 11837046145399300064331, 18920595869703767884875, 21281779111138590491723, 26004145594008235705419, 28365328835443058312267, 30726512076877880919115, 56699527732660929594443, 59060710974095752201291, 63783077456965397414987, 66144260698400220021835, 68505443939835042628683, 75588993664139510449227, 77950176905574333056075, 82672543388443978269771, 85033726629878800876619, 87394909871313623483467, 94478459595618091304011, 96839642837052913910859, 101562009319922559124555, 103923192561357381731403, 106284375802792204338251, 132257391458575253013579, 134618574700010075620427, 141702124424314543440971, 151146857390053833868363, 160591590355793124295755, 226704721115968157287499, 236149454081707447714891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 112 (v := 31129938225187030091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 164 (v := 2392313179660009636939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 101 (v := 7114679662529654850635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 40 (v := 9475862903964477457483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 112 (v := 11837046145399300064331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 87 (v := 18920595869703767884875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 100 (v := 21281779111138590491723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 38 (v := 26004145594008235705419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 55 (v := 28365328835443058312267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 157 (v := 30726512076877880919115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 32 (v := 56699527732660929594443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 141 (v := 59060710974095752201291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 112 (v := 63783077456965397414987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 138 (v := 66144260698400220021835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 113 (v := 68505443939835042628683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 191 (v := 75588993664139510449227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 34 (v := 77950176905574333056075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 177 (v := 82672543388443978269771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 63 (v := 85033726629878800876619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 44 (v := 87394909871313623483467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 109 (v := 94478459595618091304011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 144 (v := 96839642837052913910859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 84 (v := 101562009319922559124555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 79 (v := 103923192561357381731403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 11 (v := 106284375802792204338251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 2 (v := 132257391458575253013579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 107 (v := 134618574700010075620427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 46 (v := 141702124424314543440971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 161 (v := 151146857390053833868363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 52 (v := 160591590355793124295755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 50 (v := 226704721115968157287499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 78 (v := 236149454081707447714891) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(5, 6)]), (192, [(5, 6)]), (224, [(11, 12)]), (320, [(5, 6)]), (448, [(5, 6)]), (480, [(11, 12)]), (512, [(8, 9)]), (544, [(8, 9)]), (576, [(8, 9)]), (608, [(8, 9)]), (640, [(8, 9)]), (672, [(8, 9)]), (704, [(8, 9)]), (736, [(11, 12)]), (832, [(5, 6)]), (960, [(5, 6)]), (1088, [(5, 6)]), (1216, [(5, 6)]), (1248, [(11, 12)]), (1344, [(5, 6)]), (1472, [(5, 6)]), (1536, [(8, 9)]), (1568, [(8, 9)]), (1600, [(8, 9)]), (1632, [(8, 9)]), (1664, [(8, 9)]), (1696, [(8, 9)]), (1728, [(8, 9)]), (1856, [(5, 6)])]
theorem walked : RowMask.check 31129938225187030091 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 31129938225187030091) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 31129938225187030091 keys moves eq walked)
end BirchLeaf0x20
