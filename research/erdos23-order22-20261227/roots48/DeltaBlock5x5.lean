import Batch000
import Batch001
import Batch013
import Batch018
import Batch019
import Batch026
import Batch029
import Batch037
import Batch040
import Batch045
import Batch046
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch070
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch110
import Batch121
import Batch126
import Batch132
import Batch133
import Batch162
import Batch163
import Batch174
import Batch177
import Batch178
import Batch185
import Batch186
import Batch191
import Batch192
import Batch194
import Batch205
import Batch208
import Batch209
import Batch211
import Batch216
import Batch217
import Batch220
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch253
import Batch254
import Batch258
import Batch261
import Batch263
import Batch275
import Batch278
import Batch279
import Batch281
import Batch289
import Batch290
import Batch302
import Batch310
import Batch313
import Batch314
import Batch316
import Batch320
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x3
def keys : List Nat := [1153793968707142731, 2362337035403529749579, 4723520276838352356427, 9445886759707997570123, 14168253242577642783819, 28335352691186578424907, 33057719174056223638603, 37780085656925868852299, 42502452139795514065995, 75559017519883030561867, 80281384002752675775563, 85003750485622320989259, 89726116968491966202955, 103893216417100901844043, 108615582899970547057739, 113337949382840192271435, 118060315865709837485131, 151116881245797353981003, 155839247728666999194699, 160561614211536644408395, 165283980694406289622091, 179451080143015225263179, 184173446625884870476875, 188895813108754515690571, 193618179591624160904267, 226674744971711677400139, 231397111454581322613835, 236119477937450967827531, 240841844420320613041227, 255008943868929548682315, 264453676834668839109707, 269176043317538484323403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch000.checked 190 (v := 1153793968707142731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 187 (v := 2362337035403529749579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 69 (v := 4723520276838352356427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 186 (v := 9445886759707997570123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 65 (v := 14168253242577642783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 65 (v := 28335352691186578424907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 106 (v := 33057719174056223638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 79 (v := 37780085656925868852299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 100 (v := 42502452139795514065995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 136 (v := 75559017519883030561867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 166 (v := 80281384002752675775563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 161 (v := 85003750485622320989259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 163 (v := 89726116968491966202955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 136 (v := 103893216417100901844043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 73 (v := 108615582899970547057739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 37 (v := 113337949382840192271435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 137 (v := 118060315865709837485131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 125 (v := 151116881245797353981003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 43 (v := 155839247728666999194699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 154 (v := 160561614211536644408395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 114 (v := 165283980694406289622091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 95 (v := 179451080143015225263179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 155 (v := 184173446625884870476875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 82 (v := 188895813108754515690571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 163 (v := 193618179591624160904267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 50 (v := 226674744971711677400139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 91 (v := 231397111454581322613835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 164 (v := 236119477937450967827531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 6 (v := 240841844420320613041227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 101 (v := 255008943868929548682315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 58 (v := 264453676834668839109707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 71 (v := 269176043317538484323403) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(11, 12)]), (320, [(7, 8)]), (352, [(11, 12)]), (416, [(11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(11, 12)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1504, [(11, 12)]), (1568, [(11, 12)]), (1632, [(11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)])]
theorem walked : RowMask.check 1153793968707142731 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1153793968707142731) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1153793968707142731 keys moves eq walked)
end DeltaLeaf5x3
namespace DeltaLeaf5x4
def keys : List Nat := [1442024344858854475, 1182033645062270157899, 2362625265779681461323, 3543216886497092764747, 4723808507214504068171, 5904400127931915371595, 7084991748649326675019, 8265583369366737978443, 9446174990084149281867, 10626766610801560585291, 11807358231518971888715, 12987949852236383192139, 14168541472953794495563, 15349133093671205798987, 16529724714388617102411, 17710316335106028405835, 28335640921562730136651, 29516232542280141440075, 30696824162997552743499, 31877415783714964046923, 33058007404432375350347, 34238599025149786653771, 35419190645867197957195, 37780373887302020564043, 40141557128736843170891, 42502740370171665777739, 44863923611606488384587, 75559305750259182273611, 77920488991694004880459, 80281672233128827487307, 82642855474563650094155, 85004038715998472701003, 87365221957433295307851, 89726405198868117914699, 92087588440302940521547, 103893504647477053555787, 106254687888911876162635, 108615871130346698769483, 113338237613216343983179, 115699420854651166590027, 151117169476173505692747, 152297761096890916996171, 155839535959043150906443, 157020127579760562209867, 160561902441912796120139, 161742494062630207423563, 165284268924782441333835, 166464860545499852637259, 179451368373391376974923, 180631959994108788278347, 184173734856261022188619, 188896101339130667402315, 193618467822000312616011, 226675033202087829111883, 231397399684957474325579, 236119766167827119539275, 240842132650696764752971, 255009232099305700394059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 52 (v := 1442024344858854475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 146 (v := 1182033645062270157899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 46 (v := 2362625265779681461323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 50 (v := 3543216886497092764747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 119 (v := 4723808507214504068171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 1 (v := 5904400127931915371595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 75 (v := 7084991748649326675019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 12 (v := 8265583369366737978443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 33 (v := 9446174990084149281867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 137 (v := 10626766610801560585291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 70 (v := 11807358231518971888715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 149 (v := 12987949852236383192139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 96 (v := 14168541472953794495563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 134 (v := 15349133093671205798987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 15 (v := 16529724714388617102411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 4 (v := 17710316335106028405835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 98 (v := 28335640921562730136651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 11 (v := 29516232542280141440075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 147 (v := 30696824162997552743499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 105 (v := 31877415783714964046923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 125 (v := 33058007404432375350347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 114 (v := 34238599025149786653771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 96 (v := 35419190645867197957195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 119 (v := 37780373887302020564043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 104 (v := 40141557128736843170891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 134 (v := 42502740370171665777739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 173 (v := 44863923611606488384587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 179 (v := 75559305750259182273611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 117 (v := 77920488991694004880459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 9 (v := 80281672233128827487307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 5 (v := 82642855474563650094155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 178 (v := 85004038715998472701003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 133 (v := 87365221957433295307851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 177 (v := 89726405198868117914699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 141 (v := 92087588440302940521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 150 (v := 103893504647477053555787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 156 (v := 106254687888911876162635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 83 (v := 108615871130346698769483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 63 (v := 113338237613216343983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 170 (v := 115699420854651166590027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 179 (v := 151117169476173505692747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 48 (v := 152297761096890916996171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 93 (v := 155839535959043150906443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 22 (v := 157020127579760562209867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 1 (v := 160561902441912796120139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 111 (v := 161742494062630207423563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 145 (v := 165284268924782441333835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 12 (v := 166464860545499852637259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 128 (v := 179451368373391376974923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 38 (v := 180631959994108788278347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 174 (v := 184173734856261022188619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 122 (v := 188896101339130667402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 5 (v := 193618467822000312616011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 93 (v := 226675033202087829111883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 126 (v := 231397399684957474325579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 181 (v := 236119766167827119539275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 19 (v := 240842132650696764752971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 115 (v := 255009232099305700394059) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (496, [(0, 12), (1, 6), (2, 7), (3, 8), (8, 12), (9, 12), (10, 12), (11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (1600, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (2304, [(7, 8)]), (2320, [(7, 8)]), (2368, [(7, 8)]), (2384, [(7, 8)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (8, 12), (9, 12), (10, 11), (11, 12)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3584, [(0, 3), (1, 9), (2, 10), (4, 6), (5, 11), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1442024344858854475 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1442024344858854475) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1442024344858854475 keys moves eq walked)
end DeltaLeaf5x4
namespace DeltaLeaf5x5
def keys : List Nat := [1730254721010566219, 1182321875438421869643, 2362913496155833173067, 3543505116873244476491, 4724096737590655779915, 5904688358308067083339, 7085279979025478386763, 9446463220460300993611, 10627054841177712297035, 11807646461895123600459, 14168829703329946207307, 15349421324047357510731, 16530012944764768814155, 28335929151938881848395, 29516520772656293151819, 30697112393373704455243, 33058295634808527062091, 34238887255525938365515, 35419478876243349668939, 37780662117678172275787, 40141845359112994882635, 42503028600547817489483, 44864211841982640096331, 75559593980635333985355, 77920777222070156592203, 80281960463504979199051, 82643143704939801805899, 85004326946374624412747, 87365510187809447019595, 89726693429244269626443, 92087876670679092233291, 103893792877853205267531, 106254976119288027874379, 108616159360722850481227, 113338525843592495694923, 115699709085027318301771, 118060892326462140908619, 120422075567896963515467, 151117457706549657404491, 155839824189419302618187, 160562190672288947831883, 165284557155158593045579, 179451656603767528686667, 184174023086637173900363, 188896389569506819114059, 193618756052376464327755, 226675321432463980823627, 231397687915333626037323, 236120054398203271251019, 240842420881072916464715, 255009520329681852105803, 264454253295421142533195, 269176619778290787746891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 85 (v := 1730254721010566219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 179 (v := 1182321875438421869643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 77 (v := 2362913496155833173067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 81 (v := 3543505116873244476491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 150 (v := 4724096737590655779915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 27 (v := 5904688358308067083339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 104 (v := 7085279979025478386763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 62 (v := 9446463220460300993611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 155 (v := 10627054841177712297035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 96 (v := 11807646461895123600459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 117 (v := 14168829703329946207307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 146 (v := 15349421324047357510731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 34 (v := 16530012944764768814155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 123 (v := 28335929151938881848395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 22 (v := 29516520772656293151819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 168 (v := 30697112393373704455243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 139 (v := 33058295634808527062091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 120 (v := 34238887255525938365515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 109 (v := 35419478876243349668939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 148 (v := 37780662117678172275787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 127 (v := 40141845359112994882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 160 (v := 42503028600547817489483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 1 (v := 44864211841982640096331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 14 (v := 75559593980635333985355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 127 (v := 77920777222070156592203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 33 (v := 80281960463504979199051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 13 (v := 82643143704939801805899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 191 (v := 85004326946374624412747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 139 (v := 87365510187809447019595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 185 (v := 89726693429244269626443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 145 (v := 92087876670679092233291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 160 (v := 103893792877853205267531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 160 (v := 106254976119288027874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 89 (v := 108616159360722850481227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 78 (v := 113338525843592495694923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 174 (v := 115699709085027318301771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 169 (v := 118060892326462140908619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 100 (v := 120422075567896963515467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 20 (v := 151117457706549657404491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 124 (v := 155839824189419302618187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 30 (v := 160562190672288947831883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 166 (v := 165284557155158593045579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 153 (v := 179451656603767528686667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 188 (v := 184174023086637173900363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 151 (v := 188896389569506819114059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 31 (v := 193618756052376464327755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 119 (v := 226675321432463980823627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 147 (v := 231397687915333626037323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 2 (v := 236120054398203271251019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 27 (v := 240842420881072916464715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 125 (v := 255009520329681852105803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 95 (v := 264454253295421142533195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 96 (v := 269176619778290787746891) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(11, 12)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(7, 8)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (2304, [(7, 8)]), (2368, [(7, 8)]), (3328, [(7, 8)]), (3392, [(7, 8)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)])]
theorem walked : RowMask.check 1730254721010566219 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1730254721010566219) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1730254721010566219 keys moves eq walked)
end DeltaLeaf5x5
