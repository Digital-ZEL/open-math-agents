import Batch004
import Batch005
import Batch012
import Batch015
import Batch021
import Batch025
import Batch027
import Batch031
import Batch032
import Batch038
import Batch042
import Batch045
import Batch049
import Batch054
import Batch055
import Batch058
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch070
import Batch073
import Batch074
import Batch078
import Batch083
import Batch085
import Batch088
import Batch092
import Batch096
import Batch099
import Batch102
import Batch106
import Batch108
import Batch113
import Batch119
import Batch120
import Batch128
import Batch132
import Batch137
import Batch141
import Batch145
import Batch165
import Batch166
import Batch175
import Batch179
import Batch180
import Batch185
import Batch196
import Batch197
import Batch201
import Batch203
import Batch205
import Batch233
import Batch240
import Batch242
import Batch245
import Batch247
import Batch250
import Batch251
import Batch253
import Batch255
import Batch258
import Batch259
import Batch261
import Batch262
import Batch263
import Batch264
import Batch284
import Batch287
import Batch290
import Batch291
import Batch292
import Batch294
import Batch297
import Batch305
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf2x22
def keys : List Nat := [9246754530853848139, 18898712686009434702923, 37788178617488015557707, 75567110480445177267275, 151124974206359500686411, 188903906069316662395979, 226682837932273824105547]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 92 (v := 9246754530853848139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 153 (v := 18898712686009434702923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 57 (v := 37788178617488015557707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 102 (v := 75567110480445177267275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 2 (v := 151124974206359500686411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 39 (v := 188903906069316662395979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 4 (v := 226682837932273824105547) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(1280, [(11, 12)])]
theorem walked : RowMask.check 9246754530853848139 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9246754530853848139) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9246754530853848139 keys moves eq walked)
end EmberLeaf2x22
namespace EmberLeaf2x23
def keys : List Nat := [9534984907005559883, 599830795265711211595, 1190126605624416863307, 2370718226341828166731, 3551309847059239470155, 4731901467776650773579, 5912493088494062077003, 7093084709211473380427, 8273676329928884683851, 9454267950646295987275, 10634859571363707290699, 11815451192081118594123, 12996042812798529897547, 14176634433515941200971, 15357226054233352504395, 16537817674950763807819, 17718409295668175111243, 18899000916385586414667, 19489296726744292066379, 21260184157820409021515, 23621367399255231628363, 25982550640690054235211, 28343733882124876842059, 30704917123559699448907, 33066100364994522055755, 35427283606429344662603, 37788466847864167269451, 38378762658222872921163, 38969058468581578572875, 42510833330733812483147, 43691424951451223786571, 47233199813603457696843, 51955566296473102910539, 75567398710821328979019, 77928581952256151585867, 80289765193690974192715, 82650948435125796799563, 94456864642299909833803, 96818047883734732440651, 99179231125169555047499, 101540414366604377654347, 151125262436735652398155, 152305854057453063701579, 153486445678170475005003, 154667037298887886308427, 155847628919605297611851, 157028220540322708915275, 158208812161040120218699, 159389403781757531522123, 160569995402474942825547, 161750587023192354128971, 162931178643909765432395, 164111770264627176735819, 165292361885344588039243, 166472953506061999342667, 167653545126779410646091, 168834136747496821949515, 188904194299692814107723, 190084785920410225411147, 193626560782562459321419, 194807152403279870624843, 198348927265432104535115, 203071293748301749748811, 226683126162649975817291, 229044309404084798424139, 231405492645519621030987, 233766675886954443637835]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 118 (v := 9534984907005559883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 89 (v := 599830795265711211595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 94 (v := 1190126605624416863307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 73 (v := 2370718226341828166731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 82 (v := 3551309847059239470155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 173 (v := 4731901467776650773579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 53 (v := 5912493088494062077003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 5 (v := 7093084709211473380427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 144 (v := 8273676329928884683851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 90 (v := 9454267950646295987275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 132 (v := 10634859571363707290699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 189 (v := 11815451192081118594123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 57 (v := 12996042812798529897547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 112 (v := 14176634433515941200971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 34 (v := 15357226054233352504395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 156 (v := 16537817674950763807819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 50 (v := 17718409295668175111243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 172 (v := 18899000916385586414667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 111 (v := 19489296726744292066379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 27 (v := 21260184157820409021515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 41 (v := 23621367399255231628363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 140 (v := 25982550640690054235211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 53 (v := 28343733882124876842059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 154 (v := 30704917123559699448907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 60 (v := 33066100364994522055755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 176 (v := 35427283606429344662603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 81 (v := 37788466847864167269451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 52 (v := 38378762658222872921163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 62 (v := 38969058468581578572875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 82 (v := 42510833330733812483147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 30 (v := 43691424951451223786571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 126 (v := 47233199813603457696843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 98 (v := 51955566296473102910539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 125 (v := 75567398710821328979019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 74 (v := 77928581952256151585867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 147 (v := 80289765193690974192715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 91 (v := 82650948435125796799563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 181 (v := 94456864642299909833803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 82 (v := 96818047883734732440651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 44 (v := 99179231125169555047499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 60 (v := 101540414366604377654347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 26 (v := 151125262436735652398155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 156 (v := 152305854057453063701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 184 (v := 153486445678170475005003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch245.checked 41 (v := 154667037298887886308427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 112 (v := 155847628919605297611851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 89 (v := 157028220540322708915275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 141 (v := 158208812161040120218699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 1 (v := 159389403781757531522123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 87 (v := 160569995402474942825547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 151 (v := 161750587023192354128971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 177 (v := 162931178643909765432395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 7 (v := 164111770264627176735819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 17 (v := 165292361885344588039243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 27 (v := 166472953506061999342667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 127 (v := 167653545126779410646091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 17 (v := 168834136747496821949515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 62 (v := 188904194299692814107723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 135 (v := 190084785920410225411147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 178 (v := 193626560782562459321419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 33 (v := 194807152403279870624843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 107 (v := 198348927265432104535115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 9 (v := 203071293748301749748811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 26 (v := 226683126162649975817291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 116 (v := 229044309404084798424139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 96 (v := 231405492645519621030987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 66 (v := 233766675886954443637835) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (56, [(11, 12)]), (136, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (296, [(11, 12)]), (392, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (648, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (720, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (2704, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2768, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 9534984907005559883 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9534984907005559883) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9534984907005559883 keys moves eq walked)
end EmberLeaf2x23
namespace EmberLeaf2x24
def keys : List Nat := [10399676035460695115, 2371582917470283301963, 4732766158905105908811, 9455132641774751122507, 14177499124644396336203, 18899865607514041549899, 21261048848948864156747, 23622232090383686763595, 28344598573253331977291, 33066965056122977190987, 37789331538992622404683, 42511698021862267618379, 47234064504731912832075, 51956430987601558045771, 75568263401949784114251, 77929446643384606721099, 80290629884819429327947, 94457729333428364969035, 99180095816298010182731, 151126127127864107533387, 155848493610733752747083, 160570860093603397960779, 165293226576473043174475, 188905058990821269242955, 193627425473690914456651, 198349791956560559670347, 226683990853778430952523, 231406357336648076166219]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 185 (v := 10399676035460695115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 138 (v := 2371582917470283301963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 38 (v := 4732766158905105908811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 143 (v := 9455132641774751122507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 144 (v := 14177499124644396336203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 25 (v := 18899865607514041549899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 65 (v := 21261048848948864156747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 75 (v := 23622232090383686763595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 85 (v := 28344598573253331977291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 70 (v := 33066965056122977190987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 143 (v := 37789331538992622404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 134 (v := 42511698021862267618379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 166 (v := 47234064504731912832075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 113 (v := 51956430987601558045771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 182 (v := 75568263401949784114251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 97 (v := 77929446643384606721099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 5 (v := 80290629884819429327947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 20 (v := 94457729333428364969035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 67 (v := 99180095816298010182731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 91 (v := 151126127127864107533387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 169 (v := 155848493610733752747083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 139 (v := 160570860093603397960779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 47 (v := 165293226576473043174475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 122 (v := 188905058990821269242955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 37 (v := 193627425473690914456651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 147 (v := 198349791956560559670347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 83 (v := 226683990853778430952523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 145 (v := 231406357336648076166219) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10399676035460695115 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10399676035460695115) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10399676035460695115 keys moves eq walked)
end EmberLeaf2x24
namespace EmberLeaf2x25
def keys : List Nat := [10687906411612406859, 600983716770318058571, 1191279527129023710283, 2371871147846435013707, 2962166958205140665419, 3552462768563846317131, 4733054389281257620555, 5913646009998668923979, 7094237630716080227403, 8274829251433491530827, 9455420872150902834251, 10045716682509608485963, 10636012492868314137675, 11816604113585725441099, 12997195734303136744523, 14177787355020548047947, 15358378975737959351371, 16538970596455370654795, 17719562217172781958219, 18900153837890193261643, 19490449648248898913355, 21261337079325015868491, 21851632889683721520203, 23622520320759838475339, 25983703562194661082187, 28344886803629483689035, 28935182613988189340747, 30706070045064306295883, 33067253286499128902731, 35428436527933951509579, 37789619769368774116427, 38379915579727479768139, 38970211390086185419851, 42511986252238419330123, 43692577872955830633547, 47234352735108064543819, 47824648545466770195531, 51956719217977709757515, 75568551632325935825995, 77929734873760758432843, 80290918115195581039691, 82652101356630403646539, 94458017563804516680779, 99180384046674161894475, 151126415358240259245131, 152307006978957670548555, 155848781841109904458827, 157029373461827315762251, 160571148323979549672523, 161751739944696960975947, 165293514806849194886219, 166474106427566606189643, 188905347221197420954699, 193627713704067066168395, 198350080186936711382091, 226684279084154582664267, 231406645567024227877963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 8 (v := 10687906411612406859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 96 (v := 600983716770318058571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 139 (v := 1191279527129023710283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 153 (v := 2371871147846435013707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 137 (v := 2962166958205140665419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 99 (v := 3552462768563846317131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 50 (v := 4733054389281257620555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 68 (v := 5913646009998668923979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 41 (v := 7094237630716080227403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 154 (v := 8274829251433491530827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 157 (v := 9455420872150902834251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 67 (v := 10045716682509608485963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 140 (v := 10636012492868314137675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 36 (v := 11816604113585725441099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 65 (v := 12997195734303136744523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 152 (v := 14177787355020548047947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 40 (v := 15358378975737959351371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 176 (v := 16538970596455370654795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 54 (v := 17719562217172781958219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 36 (v := 18900153837890193261643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 118 (v := 19490449648248898913355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 77 (v := 21261337079325015868491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 57 (v := 21851632889683721520203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 83 (v := 23622520320759838475339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 151 (v := 25983703562194661082187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 96 (v := 28344886803629483689035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 167 (v := 28935182613988189340747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 171 (v := 30706070045064306295883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 74 (v := 33067253286499128902731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 181 (v := 35428436527933951509579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 156 (v := 37789619769368774116427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 59 (v := 38379915579727479768139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 80 (v := 38970211390086185419851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 145 (v := 42511986252238419330123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 38 (v := 43692577872955830633547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 177 (v := 47234352735108064543819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 31 (v := 47824648545466770195531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 121 (v := 51956719217977709757515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 1 (v := 75568551632325935825995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 103 (v := 77929734873760758432843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 15 (v := 80290918115195581039691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 103 (v := 82652101356630403646539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 27 (v := 94458017563804516680779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 73 (v := 99180384046674161894475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 104 (v := 151126415358240259245131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 169 (v := 152307006978957670548555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 180 (v := 155848781841109904458827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 100 (v := 157029373461827315762251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 151 (v := 160571148323979549672523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 157 (v := 161751739944696960975947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 54 (v := 165293514806849194886219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 31 (v := 166474106427566606189643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 132 (v := 188905347221197420954699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 45 (v := 193627713704067066168395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 155 (v := 198350080186936711382091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 92 (v := 226684279084154582664267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 154 (v := 231406645567024227877963) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (424, [(11, 12)]), (536, [(11, 12)]), (656, [(0, 9), (1, 10), (2, 12), (3, 12), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (664, [(11, 12)]), (720, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)]), (1312, [(0, 8), (1, 9), (2, 12), (3, 4), (4, 9), (5, 11), (6, 10), (7, 11), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 8), (1, 9), (2, 12), (3, 4), (4, 9), (5, 11), (6, 10), (7, 11), (9, 12), (10, 12), (11, 12)]), (2576, [(0, 9), (1, 8), (2, 12), (3, 5), (4, 12), (5, 10), (6, 11), (7, 12), (8, 9)]), (2640, [(0, 9), (1, 8), (2, 12), (3, 5), (4, 12), (5, 10), (6, 11), (7, 12), (8, 9)]), (2704, [(0, 9), (1, 8), (2, 12), (3, 5), (4, 12), (5, 10), (6, 11), (7, 12), (8, 9)]), (2752, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (9, 11), (10, 12), (11, 12)]), (2768, [(0, 9), (1, 2), (2, 12), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10687906411612406859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10687906411612406859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10687906411612406859 keys moves eq walked)
end EmberLeaf2x25
