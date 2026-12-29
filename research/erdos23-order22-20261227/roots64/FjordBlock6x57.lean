import Batch009
import Batch012
import Batch017
import Batch024
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch098
import Batch101
import Batch103
import Batch105
import Batch107
import Batch108
import Batch109
import Batch116
import Batch117
import Batch124
import Batch130
import Batch134
import Batch139
import Batch140
import Batch144
import Batch146
import Batch147
import Batch157
import Batch159
import Batch161
import Batch162
import Batch169
import Batch171
import Batch182
import Batch189
import Batch194
import Batch207
import Batch210
import Batch215
import Batch219
import Batch222
import Batch224
import Batch227
import Batch228
import Batch237
import Batch241
import Batch243
import Batch245
import Batch249
import Batch250
import Batch252
import Batch253
import Batch257
import Batch259
import Batch260
import Batch261
import Batch262
import Batch263
import Batch264
import Batch277
import Batch278
import Batch279
import Batch280
import Batch285
import Batch286
import Batch288
import Batch291
import Batch292
import Batch295
import Batch296
import Batch297
import Batch300
import Batch301
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x56
def keys : List Nat := [37183479257791235147, 627479289616496886859, 1217775099975202538571, 2398366720692613841995, 3578958341410025145419, 4759549962127436448843, 5940141582844847752267, 7120733203562259055691, 8301324824279670359115, 9481916444997081662539, 10662508065714492965963, 11843099686431904269387, 13023691307149315572811, 14204282927866726876235, 15384874548584138179659, 16565466169301549483083, 17746057790018960786507, 28371382376475662517323, 29551973997193073820747, 30732565617910485124171, 31913157238627896427595, 33093748859345307731019, 34274340480062719034443, 35454932100780130337867, 36635523721497541641291, 37816115342214952944715, 40177298583649775551563, 42538481825084598158411, 44899665066519420765259, 47260848307954243372107, 49622031549389065978955, 51983214790823888585803, 54344398032258711192651, 66150314239432824226891, 68511497480867646833739, 70872680722302469440587, 73233863963737292047435, 75595047205172114654283, 76185343015530820305995, 80317413688041759867979, 85039780170911405081675, 89762146653781050295371, 103929246102389985936459, 108651612585259631150155, 113373979068129276363851, 118096345550998921577547, 122818712033868566791243, 127541078516738212004939, 141708177965347147646027, 146430544448216792859723, 151152910931086438073419, 152333502551803849376843, 153514094172521260680267, 154694685793238671983691, 155875277413956083287115, 157055869034673494590539, 158236460655390905893963, 159417052276108317197387, 160597643896825728500811, 161778235517543139804235, 162958827138260551107659, 164139418758977962411083, 165320010379695373714507, 166500602000412785017931, 167681193621130196321355, 168861785241847607624779, 179487109828304309355595, 180667701449021720659019, 181848293069739131962443, 183028884690456543265867, 184209476311173954569291, 185390067931891365872715, 186570659552608777176139, 187751251173326188479563, 188931842794043599782987, 191293026035478422389835, 193654209276913244996683, 196015392518348067603531, 198376575759782890210379, 200737759001217712817227, 203098942242652535424075, 205460125484087358030923, 217266041691261471065163, 219627224932696293672011, 221988408174131116278859, 224349591415565938885707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 16 (v := 37183479257791235147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 178 (v := 627479289616496886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 20 (v := 1217775099975202538571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 0 (v := 2398366720692613841995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 64 (v := 3578958341410025145419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 111 (v := 4759549962127436448843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 35 (v := 5940141582844847752267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 120 (v := 7120733203562259055691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 43 (v := 8301324824279670359115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 81 (v := 9481916444997081662539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 89 (v := 10662508065714492965963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 135 (v := 11843099686431904269387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 146 (v := 13023691307149315572811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 158 (v := 14204282927866726876235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 102 (v := 15384874548584138179659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 105 (v := 16565466169301549483083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 83 (v := 17746057790018960786507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 92 (v := 28371382376475662517323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 26 (v := 29551973997193073820747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 176 (v := 30732565617910485124171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 25 (v := 31913157238627896427595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 17 (v := 33093748859345307731019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 24 (v := 34274340480062719034443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 69 (v := 35454932100780130337867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 153 (v := 36635523721497541641291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 170 (v := 37816115342214952944715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 122 (v := 40177298583649775551563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 102 (v := 42538481825084598158411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 135 (v := 44899665066519420765259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 183 (v := 47260848307954243372107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 0 (v := 49622031549389065978955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 57 (v := 51983214790823888585803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 139 (v := 54344398032258711192651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 168 (v := 66150314239432824226891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 127 (v := 68511497480867646833739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 23 (v := 70872680722302469440587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 12 (v := 73233863963737292047435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 76 (v := 75595047205172114654283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 92 (v := 76185343015530820305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 13 (v := 80317413688041759867979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 96 (v := 85039780170911405081675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 17 (v := 89762146653781050295371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 112 (v := 103929246102389985936459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 71 (v := 108651612585259631150155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 5 (v := 113373979068129276363851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 147 (v := 118096345550998921577547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 98 (v := 122818712033868566791243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 43 (v := 127541078516738212004939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 60 (v := 141708177965347147646027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 91 (v := 146430544448216792859723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 61 (v := 151152910931086438073419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch241.checked 68 (v := 152333502551803849376843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 184 (v := 153514094172521260680267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 96 (v := 154694685793238671983691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 16 (v := 155875277413956083287115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 158 (v := 157055869034673494590539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 56 (v := 158236460655390905893963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 38 (v := 159417052276108317197387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 62 (v := 160597643896825728500811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 8 (v := 161778235517543139804235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 97 (v := 162958827138260551107659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 28 (v := 164139418758977962411083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 124 (v := 165320010379695373714507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 50 (v := 166500602000412785017931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 166 (v := 167681193621130196321355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 27 (v := 168861785241847607624779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 90 (v := 179487109828304309355595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 85 (v := 180667701449021720659019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 31 (v := 181848293069739131962443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 97 (v := 183028884690456543265867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 56 (v := 184209476311173954569291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 98 (v := 185390067931891365872715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 146 (v := 186570659552608777176139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 166 (v := 187751251173326188479563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 178 (v := 188931842794043599782987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 169 (v := 191293026035478422389835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 106 (v := 193654209276913244996683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 152 (v := 196015392518348067603531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 38 (v := 198376575759782890210379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 82 (v := 200737759001217712817227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 31 (v := 203098942242652535424075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 75 (v := 205460125484087358030923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 153 (v := 217266041691261471065163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 39 (v := 219627224932696293672011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 108 (v := 221988408174131116278859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 133 (v := 224349591415565938885707) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (72, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (520, [(11, 12)]), (552, [(11, 12)]), (584, [(11, 12)]), (616, [(11, 12)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1096, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1544, [(11, 12)]), (1608, [(11, 12)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2336, [(7, 8)]), (2352, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2400, [(7, 8)]), (2416, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)])]
theorem walked : RowMask.check 37183479257791235147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37183479257791235147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37183479257791235147 keys moves eq walked)
end FjordLeaf6x56
namespace FjordLeaf6x57
def keys : List Nat := [39201091890853217355, 4761567574760498431051, 9483934057630143644747, 28373399989108724499531, 37818132954848014926923, 47262865920587305354315, 66152331852065886209099, 75597064817805176636491, 80319431300674821850187, 85041797783544467063883, 103931263715023047918667, 113375996680762338346059, 122820729646501628773451, 141710195577980209628235, 151154928543719500055627, 160599661509458790483019, 179489127440937371337803, 188933860406676661765195, 198378593372415952192587, 217268059303894533047371]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 104 (v := 39201091890853217355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 188 (v := 4761567574760498431051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 142 (v := 9483934057630143644747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 143 (v := 28373399989108724499531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 43 (v := 37818132954848014926923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 26 (v := 47262865920587305354315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 183 (v := 66152331852065886209099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 138 (v := 75597064817805176636491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 66 (v := 80319431300674821850187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 134 (v := 85041797783544467063883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 140 (v := 103931263715023047918667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 51 (v := 113375996680762338346059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 120 (v := 122820729646501628773451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 71 (v := 141710195577980209628235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 147 (v := 151154928543719500055627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 118 (v := 160599661509458790483019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 136 (v := 179489127440937371337803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 48 (v := 188933860406676661765195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 69 (v := 198378593372415952192587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 165 (v := 217268059303894533047371) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (704, [(11, 12)]), (768, [(7, 8)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1728, [(11, 12)]), (1792, [(7, 8)]), (1856, [(11, 12)]), (1984, [(11, 12)]), (2304, [(7, 8)]), (2816, [(7, 8)])]
theorem walked : RowMask.check 39201091890853217355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39201091890853217355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39201091890853217355 keys moves eq walked)
end FjordLeaf6x57
