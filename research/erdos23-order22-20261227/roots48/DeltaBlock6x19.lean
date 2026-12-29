import Batch005
import Batch015
import Batch021
import Batch027
import Batch049
import Batch055
import Batch059
import Batch062
import Batch074
import Batch080
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch104
import Batch113
import Batch120
import Batch123
import Batch125
import Batch137
import Batch141
import Batch142
import Batch143
import Batch144
import Batch149
import Batch151
import Batch152
import Batch156
import Batch158
import Batch159
import Batch233
import Batch240
import Batch255
import Batch258
import Batch284
import Batch287
import Batch294
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x17
def keys : List Nat := [10693515979294442571, 1191285136696705745995, 2371876757414117049419, 3552468378131528352843, 9455426481718584869963, 10636018102435996173387, 11816609723153407476811, 12997201343870818780235, 18900159447457875297355, 20080751068175286600779, 21261342688892697904203, 22441934309610109207627, 28344892413197165724747, 29525484033914577028171, 30706075654631988331595, 31886667275349399635019, 37789625378936456152139, 38970216999653867455563, 40150808620371278758987, 41331400241088690062411, 47234358344675746579531, 48414949965393157882955, 49595541586110569186379, 50776133206827980489803, 56679091310415037006923, 57859682931132448310347, 59040274551849859613771, 60220866172567270917195, 66123824276154327434315, 67304415896871738737739, 68485007517589150041163, 151126420967807941280843, 152307012588525352584267, 160571153933547231708235, 161751745554264643011659, 188905352830765102990411, 190085944451482514293835, 198350085796504393417803, 199530677417221804721227]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 10 (v := 10693515979294442571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 141 (v := 1191285136696705745995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 155 (v := 2371876757414117049419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 101 (v := 3552468378131528352843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 158 (v := 9455426481718584869963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 141 (v := 10636018102435996173387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 37 (v := 11816609723153407476811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 66 (v := 12997201343870818780235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 38 (v := 18900159447457875297355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 18 (v := 20080751068175286600779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 79 (v := 21261342688892697904203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 168 (v := 22441934309610109207627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 97 (v := 28344892413197165724747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 126 (v := 29525484033914577028171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 172 (v := 30706075654631988331595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 165 (v := 31886667275349399635019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 158 (v := 37789625378936456152139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 82 (v := 38970216999653867455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 21 (v := 40150808620371278758987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 146 (v := 41331400241088690062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 178 (v := 47234358344675746579531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 86 (v := 48414949965393157882955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 188 (v := 49595541586110569186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 98 (v := 50776133206827980489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 34 (v := 56679091310415037006923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 58 (v := 57859682931132448310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 60 (v := 59040274551849859613771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 186 (v := 60220866172567270917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 160 (v := 66123824276154327434315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 85 (v := 67304415896871738737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 33 (v := 68485007517589150041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 106 (v := 151126420967807941280843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 171 (v := 152307012588525352584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 152 (v := 160571153933547231708235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 158 (v := 161751745554264643011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 134 (v := 188905352830765102990411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 144 (v := 190085944451482514293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 156 (v := 198350085796504393417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 154 (v := 199530677417221804721227) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10693515979294442571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10693515979294442571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10693515979294442571 keys moves eq walked)
end DeltaLeaf6x17
namespace DeltaLeaf6x18
def keys : List Nat := [10981746355446154315, 1191573367072857457739, 2372164987790268761163, 3552756608507680064587, 9455714712094736581707, 10636306332812147885131, 11816897953529559188555, 18900447677834027009099, 20081039298551438312523, 21261630919268849615947, 22442222539986260919371, 28345180643573317436491, 29525772264290728739915, 30706363885008140043339, 37789913609312607863883, 38970505230030019167307, 40151096850747430470731, 41331688471464841774155, 47234646575051898291275, 48415238195769309594699, 49595829816486720898123, 56679379540791188718667, 57859971161508600022091, 59040562782226011325515, 66124112506530479146059, 67304704127247890449483, 68485295747965301752907, 151126709198184092992587, 160571442163923383419979, 188905641061141254702155, 198350374026880545129547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 33 (v := 10981746355446154315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 160 (v := 1191573367072857457739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 173 (v := 2372164987790268761163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 117 (v := 3552756608507680064587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 178 (v := 9455714712094736581707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 150 (v := 10636306332812147885131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 53 (v := 11816897953529559188555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 52 (v := 18900447677834027009099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 30 (v := 20081039298551438312523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 92 (v := 21261630919268849615947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 179 (v := 22442222539986260919371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 108 (v := 28345180643573317436491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 132 (v := 29525772264290728739915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 181 (v := 30706363885008140043339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 177 (v := 37789913609312607863883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 86 (v := 38970505230030019167307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 31 (v := 40151096850747430470731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 148 (v := 41331688471464841774155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 191 (v := 47234646575051898291275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 88 (v := 48415238195769309594699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 3 (v := 49595829816486720898123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 37 (v := 56679379540791188718667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 60 (v := 57859971161508600022091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 62 (v := 59040562782226011325515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch156.checked 162 (v := 66124112506530479146059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 86 (v := 67304704127247890449483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 35 (v := 68485295747965301752907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 128 (v := 151126709198184092992587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 171 (v := 160571442163923383419979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 149 (v := 188905641061141254702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 167 (v := 198350374026880545129547) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (480, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (688, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (736, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (816, [(11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (864, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (960, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2752, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10981746355446154315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10981746355446154315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10981746355446154315 keys moves eq walked)
end DeltaLeaf6x18
namespace DeltaLeaf6x19
def keys : List Nat := [11269976731597866059, 2372453218166420472907, 11817186183905710900299, 18900735908210178720843, 21261919149645001327691, 30706652115384291755083, 37790201839688759575627, 40151385081123582182475, 49596118046862872609867, 56679667771167340430411, 59040851012602163037259]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 34 (v := 11269976731597866059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 174 (v := 2372453218166420472907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 54 (v := 11817186183905710900299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 53 (v := 18900735908210178720843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 93 (v := 21261919149645001327691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 182 (v := 30706652115384291755083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 178 (v := 37790201839688759575627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 32 (v := 40151385081123582182475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 4 (v := 49596118046862872609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 38 (v := 56679667771167340430411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 63 (v := 59040851012602163037259) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(16, [(0, 10), (1, 3), (2, 4), (3, 5), (4, 8), (5, 9), (6, 11), (7, 10), (8, 11), (9, 10), (10, 12), (11, 12)]), (48, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (128, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (144, [(0, 10), (1, 3), (2, 4), (3, 5), (4, 8), (5, 9), (6, 11), (7, 10), (8, 11), (9, 10), (10, 12), (11, 12)]), (176, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (272, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (9, 10), (10, 11), (11, 12)]), (304, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (384, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (400, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (9, 10), (10, 11), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (528, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12)]), (560, [(0, 4), (1, 4), (2, 10), (3, 11), (4, 6), (5, 12), (6, 11), (7, 12), (8, 11), (9, 10), (10, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (640, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (656, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(0, 4), (1, 10), (2, 11), (3, 4), (4, 6), (5, 12), (7, 12), (9, 10), (10, 11), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (2048, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2176, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2560, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)]), (2624, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2688, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 7)])]
theorem walked : RowMask.check 11269976731597866059 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11269976731597866059) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11269976731597866059 keys moves eq walked)
end DeltaLeaf6x19
