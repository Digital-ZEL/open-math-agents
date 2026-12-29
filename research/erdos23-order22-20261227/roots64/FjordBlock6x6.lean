import Batch000
import Batch001
import Batch011
import Batch013
import Batch018
import Batch019
import Batch025
import Batch026
import Batch029
import Batch036
import Batch040
import Batch044
import Batch045
import Batch046
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch067
import Batch069
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch109
import Batch110
import Batch118
import Batch121
import Batch125
import Batch126
import Batch131
import Batch132
import Batch135
import Batch141
import Batch144
import Batch146
import Batch155
import Batch158
import Batch160
import Batch161
import Batch162
import Batch171
import Batch177
import Batch183
import Batch186
import Batch192
import Batch205
import Batch209
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch226
import Batch227
import Batch229
import Batch242
import Batch246
import Batch251
import Batch253
import Batch259
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch280
import Batch281
import Batch288
import Batch289
import Batch292
import Batch293
import Batch296
import Batch297
import Batch300
import Batch301
import Batch302
import Batch310
import Batch313
import Batch315
import Batch316
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import Batch327
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf6x5
def keys : List Nat := [866451862675555403, 591162262221381207115, 1181458072580086858827, 1771753882938792510539, 2362049693297498162251, 2952345503656203813963, 3542641314014909465675, 4723232934732320769099, 5313528745091026420811, 5903824555449732072523, 7084416176167143375947, 7674711986525849027659, 8265007796884554679371, 9445599417601965982795, 10626191038319377286219, 11806782659036788589643, 12987374279754199893067, 14167965900471611196491, 15348557521189022499915, 16529149141906433803339, 17709740762623845106763, 28335065349080546837579, 29515656969797958141003, 30696248590515369444427, 31876840211232780747851, 33057431831950192051275, 34238023452667603354699, 35418615073385014658123, 36599206694102425961547, 37779798314819837264971, 38370094125178542916683, 40140981556254659871819, 40731277366613365523531, 42502164797689482478667, 43092460608048188130379, 44863348039124305085515, 45453643849483010737227, 47224531280559127692363, 49585714521993950299211, 51946897763428772906059, 54308081004863595512907, 66113997212037708547147, 68475180453472531153995, 70836363694907353760843, 73197546936342176367691, 75558730177776998974539, 76149025988135704626251, 80281096660646644188235, 80871392471005349839947, 85003463143516289401931, 89725829626385934615627, 103892929074994870256715, 108615295557864515470411, 113337662040734160684107, 113927957851092866335819, 118060028523603805897803, 118650324333962511549515, 122782395006473451111499, 127504761489343096325195, 141671860937952031966283, 146394227420821677179979, 151116593903691322393675, 153477777145126145000523, 155838960386560967607371, 158200143627995790214219, 160561326869430612821067, 162922510110865435427915, 165283693352300258034763, 167644876593735080641611, 179450792800909193675851, 181811976042344016282699, 184173159283778838889547, 186534342525213661496395, 188895525766648484103243, 191256709008083306710091, 193617892249518129316939, 195979075490952951923787, 198340258732387774530635, 200701441973822597137483, 203062625215257419744331, 205423808456692242351179, 217229724663866355385419, 219590907905301177992267, 221952091146736000599115, 224313274388170823205963, 226674457629605645812811, 231396824112475291026507, 236119190595344936240203, 240841557078214581453899, 255008656526823517094987, 259731023009693162308683, 264453389492562807522379, 269175755975432452736075, 273898122458302097949771, 278620488941171743163467, 292787588389780678804555]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 171 (v := 866451862675555403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch011.checked 182 (v := 591162262221381207115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 129 (v := 1181458072580086858827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 19 (v := 1771753882938792510539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 168 (v := 2362049693297498162251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 80 (v := 2952345503656203813963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 34 (v := 3542641314014909465675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 53 (v := 4723232934732320769099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 48 (v := 5313528745091026420811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 179 (v := 5903824555449732072523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 55 (v := 7084416176167143375947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 101 (v := 7674711986525849027659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 0 (v := 8265007796884554679371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 170 (v := 9445599417601965982795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 124 (v := 10626191038319377286219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 53 (v := 11806782659036788589643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 139 (v := 12987374279754199893067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 52 (v := 14167965900471611196491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 125 (v := 15348557521189022499915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 188 (v := 16529149141906433803339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 187 (v := 17709740762623845106763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 50 (v := 28335065349080546837579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 2 (v := 29515656969797958141003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 132 (v := 30696248590515369444427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 97 (v := 31876840211232780747851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 94 (v := 33057431831950192051275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 107 (v := 34238023452667603354699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 79 (v := 35418615073385014658123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 105 (v := 36599206694102425961547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 65 (v := 37779798314819837264971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 158 (v := 38370094125178542916683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 93 (v := 40140981556254659871819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 41 (v := 40731277366613365523531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 89 (v := 42502164797689482478667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 105 (v := 43092460608048188130379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 163 (v := 44863348039124305085515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 11 (v := 45453643849483010737227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 165 (v := 47224531280559127692363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 183 (v := 49585714521993950299211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 150 (v := 51946897763428772906059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 170 (v := 54308081004863595512907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 170 (v := 66113997212037708547147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 127 (v := 68475180453472531153995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 0 (v := 70836363694907353760843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 97 (v := 73197546936342176367691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 120 (v := 75558730177776998974539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 38 (v := 76149025988135704626251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 153 (v := 80281096660646644188235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 24 (v := 80871392471005349839947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 150 (v := 85003463143516289401931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 156 (v := 89725829626385934615627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 128 (v := 103892929074994870256715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 67 (v := 108615295557864515470411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 30 (v := 113337662040734160684107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 59 (v := 113927957851092866335819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 132 (v := 118060028523603805897803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 61 (v := 118650324333962511549515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 161 (v := 122782395006473451111499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 103 (v := 127504761489343096325195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 74 (v := 141671860937952031966283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 157 (v := 146394227420821677179979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 107 (v := 151116593903691322393675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 24 (v := 153477777145126145000523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 27 (v := 155838960386560967607371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 69 (v := 158200143627995790214219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 139 (v := 160561326869430612821067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 97 (v := 162922510110865435427915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 101 (v := 165283693352300258034763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 107 (v := 167644876593735080641611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 81 (v := 179450792800909193675851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 144 (v := 181811976042344016282699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 145 (v := 184173159283778838889547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 124 (v := 186534342525213661496395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 68 (v := 188895525766648484103243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 16 (v := 191256709008083306710091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 152 (v := 193617892249518129316939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 91 (v := 195979075490952951923787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 69 (v := 198340258732387774530635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 7 (v := 200701441973822597137483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 146 (v := 203062625215257419744331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 65 (v := 205423808456692242351179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 37 (v := 217229724663866355385419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 13 (v := 219590907905301177992267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 70 (v := 221952091146736000599115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 130 (v := 224313274388170823205963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 35 (v := 226674457629605645812811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 80 (v := 231396824112475291026507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 153 (v := 236119190595344936240203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 191 (v := 240841557078214581453899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 93 (v := 255008656526823517094987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 132 (v := 259731023009693162308683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 51 (v := 264453389492562807522379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 66 (v := 269175755975432452736075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 59 (v := 273898122458302097949771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 15 (v := 278620488941171743163467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 171 (v := 292787588389780678804555) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (88, [(11, 12)]), (120, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2336, [(7, 8)]), (2368, [(7, 8)]), (2400, [(7, 8)]), (2816, [(7, 8)]), (2848, [(7, 8)]), (2880, [(7, 8)]), (2912, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 866451862675555403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 866451862675555403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 866451862675555403 keys moves eq walked)
end FjordLeaf6x5
namespace FjordLeaf6x6
def keys : List Nat := [1154682238827267147, 2362337923673649873995, 4723521165108472480843, 9445887647978117694539, 14168254130847762908235, 28335353579456698549323, 33057720062326343763019, 37780086545195988976715, 42502453028065634190411, 47224819510935279404107, 51947185993804924617803, 66114285442413860258891, 70836651925283505472587, 75559018408153150686283, 80281384891022795899979, 85003751373892441113675, 89726117856762086327371, 103893217305371021968459, 108615583788240667182155, 113337950271110312395851, 118060316753979957609547, 122782683236849602823243, 127505049719719248036939, 141672149168328183678027, 146394515651197828891723, 151116882134067474105419, 155839248616937119319115, 160561615099806764532811, 165283981582676409746507, 179451081031285345387595, 184173447514154990601291, 188895813997024635814987, 193618180479894281028683, 198340546962763926242379, 203062913445633571456075, 217230012894242507097163, 221952379377112152310859, 226674745859981797524555, 231397112342851442738251, 236119478825721087951947, 240841845308590733165643, 255008944757199668806731, 259731311240069314020427, 264453677722938959234123, 269176044205808604447819, 273898410688678249661515, 278620777171547894875211, 292787876620156830516299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 4 (v := 1154682238827267147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 1 (v := 2362337923673649873995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 75 (v := 4723521165108472480843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 191 (v := 9445887647978117694539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 68 (v := 14168254130847762908235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 69 (v := 28335353579456698549323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 109 (v := 33057720062326343763019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 83 (v := 37780086545195988976715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 104 (v := 42502453028065634190411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 181 (v := 47224819510935279404107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 158 (v := 51947185993804924617803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 178 (v := 66114285442413860258891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 5 (v := 70836651925283505472587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 141 (v := 75559018408153150686283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 171 (v := 80281384891022795899979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 166 (v := 85003751373892441113675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 165 (v := 89726117856762086327371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 140 (v := 103893217305371021968459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 75 (v := 108615583788240667182155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 41 (v := 113337950271110312395851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 141 (v := 118060316753979957609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 169 (v := 122782683236849602823243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 106 (v := 127505049719719248036939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 78 (v := 141672149168328183678027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 160 (v := 146394515651197828891723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 131 (v := 151116882134067474105419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 49 (v := 155839248616937119319115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 159 (v := 160561615099806764532811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 117 (v := 165283981582676409746507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 99 (v := 179451081031285345387595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 158 (v := 184173447514154990601291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 86 (v := 188895813997024635814987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 167 (v := 193618180479894281028683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 85 (v := 198340546962763926242379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 153 (v := 203062913445633571456075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch300.checked 45 (v := 217230012894242507097163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch301.checked 75 (v := 221952379377112152310859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 55 (v := 226674745859981797524555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 96 (v := 231397112342851442738251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 169 (v := 236119478825721087951947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 8 (v := 240841845308590733165643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 105 (v := 255008944757199668806731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 137 (v := 259731311240069314020427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 62 (v := 264453677722938959234123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 75 (v := 269176044205808604447819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 67 (v := 273898410688678249661515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 18 (v := 278620777171547894875211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch327.checked 175 (v := 292787876620156830516299) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (736, [(11, 12)]), (768, [(7, 8)]), (800, [(11, 12)]), (832, [(7, 8)]), (864, [(11, 12)]), (928, [(11, 12)]), (992, [(11, 12)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (2816, [(7, 8)]), (2880, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3840, [(7, 8)]), (3904, [(7, 8)]), (4032, [(0, 12), (1, 7), (2, 8), (3, 9), (4, 6), (5, 10), (6, 11), (8, 12), (9, 12), (10, 12)])]
theorem walked : RowMask.check 1154682238827267147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1154682238827267147) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1154682238827267147 keys moves eq walked)
end FjordLeaf6x6
