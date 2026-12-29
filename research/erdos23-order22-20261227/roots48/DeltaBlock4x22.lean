import Batch006
import Batch007
import Batch008
import Batch009
import Batch016
import Batch017
import Batch022
import Batch024
import Batch027
import Batch032
import Batch034
import Batch042
import Batch043
import Batch050
import Batch051
import Batch052
import Batch055
import Batch059
import Batch060
import Batch062
import Batch074
import Batch075
import Batch076
import Batch080
import Batch083
import Batch084
import Batch085
import Batch096
import Batch097
import Batch098
import Batch100
import Batch103
import Batch104
import Batch114
import Batch116
import Batch129
import Batch130
import Batch138
import Batch139
import Batch166
import Batch167
import Batch168
import Batch169
import Batch173
import Batch175
import Batch176
import Batch177
import Batch180
import Batch182
import Batch185
import Batch188
import Batch189
import Batch191
import Batch192
import Batch197
import Batch198
import Batch200
import Batch201
import Batch202
import Batch206
import Batch207
import Batch208
import Batch209
import Batch214
import Batch215
import Batch222
import Batch234
import Batch236
import Batch237
import Batch243
import Batch248
import Batch249
import Batch252
import Batch257
import Batch260
import Batch267
import Batch268
import Batch271
import Batch277
import Batch279
import Batch285
import Batch291
import Batch295
import Batch306
import Batch307
import Batch312
import Batch318
import Batch324
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x16
def keys : List Nat := [14988282476983419979, 2376171523911806026827, 4737354765346628633675, 9459721248216273847371, 11820904489651096454219, 18904454213955564274763, 21265637455390386881611, 28349187179694854702155, 30710370421129677309003, 37793920145434145129547, 42516286628303790343243, 47238653111173435556939, 75572852008391306839115, 77934035249826129445963, 80295218491260952052811, 85017584974130597266507, 87378768215565419873355, 94462317939869887693899, 96823501181304710300747, 103907050905609178121291, 113351783871348468548683, 122796516837087758976075, 151130715734305630258251, 155853082217175275471947, 188909647597262791967819, 193632014080132437181515, 226688579460219953677387, 231410945943089598891083, 264467511323177115386955]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 13 (v := 14988282476983419979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 75 (v := 2376171523911806026827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 164 (v := 4737354765346628633675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 116 (v := 9459721248216273847371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 128 (v := 11820904489651096454219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 150 (v := 18904454213955564274763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 140 (v := 21265637455390386881611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 190 (v := 28349187179694854702155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 29 (v := 30710370421129677309003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 140 (v := 37793920145434145129547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 48 (v := 42516286628303790343243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 104 (v := 47238653111173435556939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 160 (v := 75572852008391306839115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 146 (v := 77934035249826129445963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 112 (v := 80295218491260952052811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 72 (v := 85017584974130597266507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 13 (v := 87378768215565419873355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 113 (v := 94462317939869887693899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 115 (v := 96823501181304710300747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 142 (v := 103907050905609178121291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 11 (v := 113351783871348468548683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 3 (v := 122796516837087758976075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 99 (v := 151130715734305630258251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 35 (v := 155853082217175275471947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 103 (v := 188909647597262791967819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 76 (v := 193632014080132437181515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 55 (v := 226688579460219953677387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 0 (v := 231410945943089598891083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 152 (v := 264467511323177115386955) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 14988282476983419979 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14988282476983419979) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14988282476983419979 keys moves eq walked)
end DeltaLeaf4x16
namespace DeltaLeaf4x17
def keys : List Nat := [15564743229286843467, 1196156363946698146891, 2376747984664109450315, 3557339605381520753739, 4737931226098932057163, 7099114467533754664011, 9460297708968577270859, 10640889329685988574283, 11821480950403399877707, 13002072571120811181131, 18905030674707867698251, 20085622295425279001675, 21266213916142690305099, 22446805536860101608523, 28349763640447158125643, 29530355261164569429067, 30710946881881980732491, 31891538502599392035915, 37794496606186448553035, 42516863089056093766731, 47239229571925738980427, 75573428469143610262603, 76754020089861021566027, 77934611710578432869451, 79115203331295844172875, 80295794952013255476299, 82656978193448078083147, 85018161434882900689995, 86198753055600311993419, 87379344676317723296843, 88559936297035134600267, 94462894400622191117387, 95643486021339602420811, 96824077642057013724235, 98004669262774425027659, 103907627366361481544779, 105088218987078892848203, 106268810607796304151627, 113352360332100771972171, 122797093297840062399563, 151131292195057933681739, 155853658677927578895435, 188910224058015095391307, 193632590540884740605003, 226689155920972257100875, 231411522403841902314571, 264468087783929418810443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 40 (v := 15564743229286843467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 34 (v := 1196156363946698146891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 102 (v := 2376747984664109450315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 138 (v := 3557339605381520753739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 189 (v := 4737931226098932057163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 128 (v := 7099114467533754664011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 132 (v := 9460297708968577270859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 182 (v := 10640889329685988574283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 143 (v := 11821480950403399877707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 77 (v := 13002072571120811181131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 166 (v := 18905030674707867698251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 60 (v := 20085622295425279001675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 153 (v := 21266213916142690305099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 186 (v := 22446805536860101608523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 10 (v := 28349763640447158125643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 148 (v := 29530355261164569429067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 40 (v := 30710946881881980732491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 169 (v := 31891538502599392035915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 165 (v := 37794496606186448553035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 69 (v := 42516863089056093766731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 120 (v := 47239229571925738980427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 181 (v := 75573428469143610262603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 56 (v := 76754020089861021566027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 157 (v := 77934611710578432869451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 35 (v := 79115203331295844172875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 131 (v := 80295794952013255476299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 133 (v := 82656978193448078083147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 80 (v := 85018161434882900689995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 26 (v := 86198753055600311993419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 17 (v := 87379344676317723296843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 112 (v := 88559936297035134600267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 124 (v := 94462894400622191117387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 80 (v := 95643486021339602420811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 120 (v := 96824077642057013724235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 17 (v := 98004669262774425027659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 149 (v := 103907627366361481544779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 100 (v := 105088218987078892848203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 188 (v := 106268810607796304151627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 26 (v := 113352360332100771972171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 11 (v := 122797093297840062399563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 125 (v := 151131292195057933681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 59 (v := 155853658677927578895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 125 (v := 188910224058015095391307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 94 (v := 193632590540884740605003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 73 (v := 226689155920972257100875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 16 (v := 231411522403841902314571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 162 (v := 264468087783929418810443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 15564743229286843467 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15564743229286843467) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15564743229286843467 keys moves eq walked)
end DeltaLeaf4x17
namespace DeltaLeaf4x18
def keys : List Nat := [18447046990803960907, 75576310772905127380043, 151134174498819450799179, 226692038224733774218315]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 111 (v := 18447046990803960907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 38 (v := 75576310772905127380043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 182 (v := 151134174498819450799179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 115 (v := 226692038224733774218315) (by decide +kernel))
ExactSlot.empty))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 18447046990803960907 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18447046990803960907) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18447046990803960907 keys moves eq walked)
end DeltaLeaf4x18
namespace DeltaLeaf4x19
def keys : List Nat := [20752890000017654859, 9465485855739308082251, 18910218821478598509643, 28354951787217888937035, 75578616615914341073995, 85023349581653631501387, 94468082547392921928779, 103912815513132212356171]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 59 (v := 20752890000017654859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 54 (v := 9465485855739308082251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 62 (v := 18910218821478598509643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 110 (v := 28354951787217888937035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 168 (v := 75578616615914341073995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 149 (v := 85023349581653631501387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 173 (v := 94468082547392921928779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 10 (v := 103912815513132212356171) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(2048, [(0, 6), (5, 11)]), (2176, [(0, 6), (5, 11)]), (2304, [(0, 6), (5, 11)]), (2432, [(0, 6), (5, 11)]), (3072, [(0, 6), (5, 11)]), (3200, [(0, 6), (5, 11)]), (3328, [(0, 6), (5, 11)]), (3456, [(0, 6), (5, 11)])]
theorem walked : RowMask.check 20752890000017654859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20752890000017654859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20752890000017654859 keys moves eq walked)
end DeltaLeaf4x19
namespace DeltaLeaf4x20
def keys : List Nat := [23058733009231348811, 9467791698748521776203, 18912524664487812203595, 75580922458923554767947, 85025655424662845195339, 94470388390402135622731, 151138786184837878187083, 170028252116316459041867, 226696649910752201606219, 245586115842230782461003]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 151 (v := 23058733009231348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 137 (v := 9467791698748521776203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 130 (v := 18912524664487812203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 68 (v := 75580922458923554767947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 9 (v := 85025655424662845195339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 21 (v := 94470388390402135622731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 20 (v := 151138786184837878187083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 180 (v := 170028252116316459041867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 132 (v := 226696649910752201606219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 123 (v := 245586115842230782461003) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 23058733009231348811 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23058733009231348811) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23058733009231348811 keys moves eq walked)
end DeltaLeaf4x20
namespace DeltaLeaf4x21
def keys : List Nat := [36893791064513512523, 75594757516978836931659, 151152621242893160350795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 161 (v := 36893791064513512523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 46 (v := 75594757516978836931659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 14 (v := 151152621242893160350795) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36893791064513512523 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36893791064513512523) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36893791064513512523 keys moves eq walked)
end DeltaLeaf4x21
namespace DeltaLeaf4x22
def keys : List Nat := [37470251816816936011, 1218061872534228239435, 2398653493251639542859, 4759836734686462149707, 7121019976121284756555, 9482203217556107363403, 11843386458990929970251, 18926936183295397790795, 21288119424730220397643, 28371669149034688218187, 30732852390469510825035, 37816402114773978645579, 42538768597643623859275, 47261135080513269072971, 75595333977731140355147, 76775925598448551658571, 77956517219165962961995, 80317700460600785568843, 82678883702035608175691, 85040066943470430782539, 87401250184905253389387, 94484799909209721209931, 96845983150644543816779, 103929532874949011637323, 106290716116383834244171, 113374265840688302064715, 122818998806427592492107, 151153197703645463774283, 153514380945080286381131, 155875564186515108987979, 158236747427949931594827, 160597930669384754201675, 162959113910819576808523, 170042663635124044629067, 172403846876558867235915, 179487396600863335056459, 181848579842298157663307, 188932129566602625483851, 198376862532341915911243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 22 (v := 37470251816816936011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 26 (v := 1218061872534228239435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 5 (v := 2398653493251639542859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 116 (v := 4759836734686462149707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 124 (v := 7121019976121284756555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 85 (v := 9482203217556107363403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 137 (v := 11843386458990929970251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 110 (v := 18926936183295397790795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 112 (v := 21288119424730220397643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 95 (v := 28371669149034688218187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 178 (v := 30732852390469510825035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 175 (v := 37816402114773978645579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 106 (v := 42538768597643623859275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 186 (v := 47261135080513269072971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 80 (v := 75595333977731140355147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 141 (v := 76775925598448551658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 43 (v := 77956517219165962961995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 16 (v := 80317700460600785568843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 183 (v := 82678883702035608175691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 99 (v := 85040066943470430782539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 51 (v := 87401250184905253389387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 125 (v := 94484799909209721209931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 147 (v := 96845983150644543816779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 114 (v := 103929532874949011637323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 17 (v := 106290716116383834244171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 8 (v := 113374265840688302064715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 101 (v := 122818998806427592492107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 67 (v := 151153197703645463774283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 189 (v := 153514380945080286381131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 21 (v := 155875564186515108987979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 60 (v := 158236747427949931594827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 66 (v := 160597930669384754201675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 99 (v := 162959113910819576808523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 85 (v := 170042663635124044629067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 72 (v := 172403846876558867235915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 93 (v := 179487396600863335056459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 33 (v := 181848579842298157663307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 183 (v := 188932129566602625483851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 41 (v := 198376862532341915911243) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1168, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2272, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 37470251816816936011 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37470251816816936011) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37470251816816936011 keys moves eq walked)
end DeltaLeaf4x22
