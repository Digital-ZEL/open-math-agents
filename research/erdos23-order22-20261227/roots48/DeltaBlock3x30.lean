import Batch006
import Batch007
import Batch008
import Batch009
import Batch017
import Batch024
import Batch028
import Batch033
import Batch034
import Batch039
import Batch051
import Batch052
import Batch056
import Batch065
import Batch066
import Batch067
import Batch075
import Batch076
import Batch080
import Batch089
import Batch091
import Batch097
import Batch098
import Batch101
import Batch116
import Batch117
import Batch130
import Batch150
import Batch154
import Batch167
import Batch168
import Batch169
import Batch173
import Batch176
import Batch177
import Batch181
import Batch182
import Batch184
import Batch197
import Batch198
import Batch200
import Batch204
import Batch215
import Batch219
import Batch225
import Batch235
import Batch236
import Batch237
import Batch244
import Batch249
import Batch256
import Batch257
import Batch262
import Batch267
import Batch268
import Batch273
import Batch277
import Batch285
import Batch291
import Batch298
import Batch299
import Batch306
import Batch307
import Batch308
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf3x24
def keys : List Nat := [18451541794321007691, 75576315267708644426827, 151134178993622967845963, 226692042719537291265099]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 123 (v := 18451541794321007691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 50 (v := 75576315267708644426827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 2 (v := 151134178993622967845963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 127 (v := 226692042719537291265099) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18451541794321007691 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18451541794321007691) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18451541794321007691 keys moves eq walked)
end DeltaLeaf3x24
namespace DeltaLeaf3x25
def keys : List Nat := [20757384803534701643, 4743123867673179915339, 9465490350542825129035, 18910223316282115556427, 28354956282021405983819, 75578621110717858120779, 80300987593587503334475, 94468087042196438975563, 151136484836632181539915, 160581217802371471967307, 170025950768110762394699, 179470683733850052822091, 226694348562546504959051, 245583814494025085813835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 71 (v := 20757384803534701643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 122 (v := 4743123867673179915339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 65 (v := 9465490350542825129035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 68 (v := 18910223316282115556427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 118 (v := 28354956282021405983819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 180 (v := 75578621110717858120779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 45 (v := 80300987593587503334475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 179 (v := 94468087042196438975563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 137 (v := 151136484836632181539915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 146 (v := 160581217802371471967307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 123 (v := 170025950768110762394699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 34 (v := 179470683733850052822091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 56 (v := 226694348562546504959051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 93 (v := 245583814494025085813835) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (1344, [(11, 12)])]
theorem walked : RowMask.check 20757384803534701643 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20757384803534701643) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20757384803534701643 keys moves eq walked)
end DeltaLeaf3x25
namespace DeltaLeaf3x26
def keys : List Nat := [27674913831175783499, 18917140845309756638283, 75585538639745499202635, 94475004571224080057419, 151143402365659822621771, 226701266091574146040907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 65 (v := 27674913831175783499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 41 (v := 18917140845309756638283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 152 (v := 75585538639745499202635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 86 (v := 94475004571224080057419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 116 (v := 151143402365659822621771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 13 (v := 226701266091574146040907) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 27674913831175783499 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27674913831175783499) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 27674913831175783499 keys moves eq walked)
end DeltaLeaf3x26
namespace DeltaLeaf3x27
def keys : List Nat := [29980756840389477451, 9474713722579679904843, 18919446688318970332235, 28364179654058260759627, 75587844482754712896587, 94477310414233293751371, 151145708208669036315723, 160590441174408326743115, 226703571934583359734859]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 100 (v := 29980756840389477451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 29 (v := 9474713722579679904843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 75 (v := 18919446688318970332235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 45 (v := 28364179654058260759627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 179 (v := 75587844482754712896587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 101 (v := 94477310414233293751371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 149 (v := 151145708208669036315723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 41 (v := 160590441174408326743115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 38 (v := 226703571934583359734859) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)])]
theorem walked : RowMask.check 29980756840389477451 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29980756840389477451) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29980756840389477451 keys moves eq walked)
end DeltaLeaf3x27
namespace DeltaLeaf3x28
def keys : List Nat := [36898285868030559307, 75594762011782353978443, 151152625737696677397579]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 173 (v := 36898285868030559307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 58 (v := 75594762011782353978443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 26 (v := 151152625737696677397579) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36898285868030559307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36898285868030559307) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36898285868030559307 keys moves eq walked)
end DeltaLeaf3x28
namespace DeltaLeaf3x29
def keys : List Nat := [37474746620333982795, 1218066367337745286219, 2398657988055156589643, 4759841229489979196491, 9482207712359624410187, 14204574195229269623883, 18926940678098914837579, 23649307160968560051275, 28371673643838205264971, 37816406609577495692363, 42538773092447140906059, 56705872541056076547147, 61428239023925721760843, 75595338472534657401931, 76775930093252068705355, 77956521713969480008779, 80317704955404302615627, 94484804404013238256715, 99207170886882883470411, 113374270335491819111499, 118096636818361464325195, 132263736266970399966283, 136986102749840045179979, 151153202198448980821067, 153514385439883803427915, 155875568681318626034763, 160597935164188271248459, 165320301647057916462155, 170042668129927561675851, 174765034612797206889547, 179487401095666852103243, 188932134061406142530635, 193654500544275787744331, 207821599992884723385419, 212543966475754368599115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 29 (v := 37474746620333982795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 33 (v := 1218066367337745286219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 12 (v := 2398657988055156589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 123 (v := 4759841229489979196491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 91 (v := 9482207712359624410187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 164 (v := 14204574195229269623883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 115 (v := 18926940678098914837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 100 (v := 23649307160968560051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 100 (v := 28371673643838205264971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 181 (v := 37816406609577495692363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 112 (v := 42538773092447140906059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 54 (v := 56705872541056076547147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 61 (v := 61428239023925721760843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 87 (v := 75595338472534657401931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 148 (v := 76775930093252068705355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 46 (v := 77956521713969480008779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 23 (v := 80317704955404302615627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 130 (v := 94484804404013238256715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 22 (v := 99207170886882883470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 14 (v := 113374270335491819111499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 154 (v := 118096636818361464325195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 8 (v := 132263736266970399966283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 180 (v := 136986102749840045179979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 74 (v := 151153202198448980821067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 4 (v := 153514385439883803427915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 28 (v := 155875568681318626034763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 72 (v := 160597935164188271248459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 130 (v := 165320301647057916462155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 90 (v := 170042668129927561675851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 113 (v := 174765034612797206889547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 98 (v := 179487401095666852103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 189 (v := 188932134061406142530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 115 (v := 193654500544275787744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 104 (v := 207821599992884723385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch299.checked 141 (v := 212543966475754368599115) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1296, [(11, 12)]), (1312, [(4, 5), (11, 12)]), (1328, [(11, 12)]), (1360, [(11, 12)]), (1376, [(4, 5), (11, 12)]), (1392, [(11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2336, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (2464, [(4, 5), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2528, [(4, 5), (11, 12)])]
theorem walked : RowMask.check 37474746620333982795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37474746620333982795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37474746620333982795 keys moves eq walked)
end DeltaLeaf3x29
namespace DeltaLeaf3x30
def keys : List Nat := [38627668124940829771, 1219219288842352133195, 3580402530277174740043, 4760994150994586043467, 5941585771711997346891, 9483360633864231257163, 10663952254581642560587, 14205727116733876470859, 15386318737451287774283, 18928093599603521684555, 20108685220320932987979, 23650460082473166898251, 24831051703190578201675, 28372826565342812111947, 29553418186060223415371, 37817559531082102539339, 42539926013951747753035, 56707025462560683394123, 61429391945430328607819, 75596491394039264248907, 76777083014756675552331, 79138266256191498159179, 80318857876908909462603, 81499449497626320766027, 94485957325517845103691, 95666548946235256407115, 99208323808387490317387, 100388915429104901620811, 113375423256996425958475, 118097789739866071172171, 132264889188475006813259, 136987255671344652026955, 151154355119953587668043, 155876721602823232881739, 160599088085692878095435, 165321454568562523309131, 170043821051432168522827, 174766187534301813736523, 179488554017171458950219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 87 (v := 38627668124940829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 67 (v := 1219219288842352133195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 78 (v := 3580402530277174740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 174 (v := 4760994150994586043467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 47 (v := 5941585771711997346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 130 (v := 9483360633864231257163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 99 (v := 10663952254581642560587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 3 (v := 14205727116733876470859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 109 (v := 15386318737451287774283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 160 (v := 18928093599603521684555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 146 (v := 20108685220320932987979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 137 (v := 23650460082473166898251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 94 (v := 24831051703190578201675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 134 (v := 28372826565342812111947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 35 (v := 29553418186060223415371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 32 (v := 37817559531082102539339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 149 (v := 42539926013951747753035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 70 (v := 56707025462560683394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 72 (v := 61429391945430328607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 124 (v := 75596491394039264248907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 169 (v := 76777083014756675552331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 51 (v := 79138266256191498159179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 56 (v := 80318857876908909462603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 109 (v := 81499449497626320766027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 150 (v := 94485957325517845103691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 116 (v := 95666548946235256407115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 37 (v := 99208323808387490317387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 191 (v := 100388915429104901620811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 40 (v := 113375423256996425958475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 173 (v := 118097789739866071172171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 13 (v := 132264889188475006813259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 185 (v := 136987255671344652026955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 131 (v := 151154355119953587668043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 78 (v := 155876721602823232881739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 106 (v := 160599088085692878095435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 158 (v := 165321454568562523309131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 134 (v := 170043821051432168522827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 147 (v := 174766187534301813736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 127 (v := 179488554017171458950219) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(32, [(4, 5)]), (96, [(4, 5)]), (112, [(11, 12)]), (160, [(4, 5)]), (176, [(11, 12)]), (224, [(4, 5)]), (240, [(11, 12)]), (288, [(4, 5)]), (304, [(11, 12)]), (352, [(4, 5)]), (368, [(11, 12)]), (416, [(4, 5)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(4, 5)]), (496, [(11, 12)]), (1056, [(4, 5)]), (1120, [(4, 5)]), (1136, [(11, 12)]), (1312, [(4, 5)]), (1328, [(11, 12)]), (1376, [(4, 5)]), (1392, [(11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2624, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2816, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)]), (2880, [(0, 9), (1, 4), (2, 5), (4, 7), (5, 12), (6, 9), (7, 11), (8, 11), (9, 12), (10, 12)])]
theorem walked : RowMask.check 38627668124940829771 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38627668124940829771) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38627668124940829771 keys moves eq walked)
end DeltaLeaf3x30
