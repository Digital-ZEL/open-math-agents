import Batch007
import Batch012
import Batch016
import Batch023
import Batch025
import Batch028
import Batch033
import Batch038
import Batch043
import Batch044
import Batch046
import Batch051
import Batch060
import Batch065
import Batch069
import Batch075
import Batch080
import Batch084
import Batch086
import Batch089
import Batch093
import Batch097
import Batch103
import Batch106
import Batch109
import Batch115
import Batch116
import Batch119
import Batch120
import Batch124
import Batch125
import Batch130
import Batch132
import Batch134
import Batch135
import Batch139
import Batch143
import Batch146
import Batch147
import Batch149
import Batch151
import Batch152
import Batch153
import Batch154
import Batch155
import Batch157
import Batch159
import Batch160
import Batch162
import Batch168
import Batch181
import Batch188
import Batch193
import Batch198
import Batch203
import Batch207
import Batch210
import Batch235
import Batch236
import Batch243
import Batch256
import Batch257
import Batch260
import Batch267
import Batch271
import Batch277
import Batch279
import Batch307
import Batch315
import Batch318
import Batch321
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf5x41
def keys : List Nat := [21349032974711030859, 1201940653692122334283, 2382532274409533637707, 4743715515844356244555, 5924307136561767547979, 7104898757279178851403, 9466081998714001458251, 11827265240148824065099, 14188448481583646671947, 16549631723018469278795, 18910814964453291885643, 20091406585170703189067, 21271998205888114492491, 23633181447322937099339, 25994364688757759706187, 28355547930192582313035, 30716731171627404919883, 33077914413062227526731, 35439097654497050133579, 37800280895931872740427, 38980872516649284043851, 40161464137366695347275, 42522647378801517954123, 43703238999518929257547, 44883830620236340560971, 47245013861671163167819, 49606197103105985774667, 51967380344540808381515, 54328563585975630988363, 56689746827410453595211, 57870338448127864898635, 59050930068845276202059, 61412113310280098808907, 63773296551714921415755, 66134479793149744022603, 68495663034584566629451, 70856846276019389236299, 73218029517454211843147, 75579212758889034449995, 80301579241758679663691, 85023945724628324877387, 89746312207497970091083, 94468678690367615304779, 99191045173237260518475, 103913411656106905732171, 108635778138976550945867, 151137076484803357869131, 153498259726238180475979, 160581809450542648296523, 162942992691977470903371, 170026542416281938723915, 172387725657716761330763, 179471275382021229151307, 181832458623456051758155, 226694940210717681288267, 236139673176456971715659, 245584406142196262143051, 255029139107935552570443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 110 (v := 21349032974711030859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 140 (v := 1201940653692122334283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 47 (v := 2382532274409533637707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 159 (v := 4743715515844356244555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 184 (v := 5924307136561767547979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 26 (v := 7104898757279178851403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 99 (v := 9466081998714001458251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 26 (v := 11827265240148824065099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 87 (v := 14188448481583646671947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 64 (v := 16549631723018469278795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 99 (v := 18910814964453291885643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 93 (v := 20091406585170703189067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 15 (v := 21271998205888114492491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 2 (v := 23633181447322937099339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 12 (v := 25994364688757759706187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 143 (v := 28355547930192582313035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 103 (v := 30716731171627404919883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 158 (v := 33077914413062227526731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 47 (v := 35439097654497050133579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 174 (v := 37800280895931872740427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 155 (v := 38980872516649284043851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 13 (v := 40161464137366695347275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 3 (v := 42522647378801517954123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 83 (v := 43703238999518929257547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 79 (v := 44883830620236340560971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 55 (v := 47245013861671163167819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 113 (v := 49606197103105985774667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 10 (v := 51967380344540808381515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 114 (v := 54328563585975630988363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 129 (v := 56689746827410453595211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 82 (v := 57870338448127864898635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 99 (v := 59050930068845276202059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 6 (v := 61412113310280098808907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 97 (v := 63773296551714921415755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 77 (v := 66134479793149744022603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 86 (v := 68495663034584566629451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 172 (v := 70856846276019389236299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 1 (v := 73218029517454211843147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 27 (v := 75579212758889034449995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 81 (v := 80301579241758679663691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 178 (v := 85023945724628324877387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 157 (v := 89746312207497970091083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 2 (v := 94468678690367615304779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 144 (v := 99191045173237260518475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 26 (v := 103913411656106905732171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 28 (v := 108635778138976550945867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 176 (v := 151137076484803357869131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 140 (v := 153498259726238180475979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 180 (v := 160581809450542648296523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 71 (v := 162942992691977470903371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 154 (v := 170026542416281938723915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 55 (v := 172387725657716761330763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 59 (v := 179471275382021229151307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 24 (v := 181832458623456051758155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 95 (v := 226694940210717681288267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 44 (v := 236139673176456971715659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 107 (v := 245584406142196262143051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 61 (v := 255029139107935552570443) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (560, [(11, 12)]), (624, [(11, 12)]), (816, [(11, 12)]), (848, [(11, 12)]), (880, [(11, 12)])]
theorem walked : RowMask.check 21349032974711030859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21349032974711030859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21349032974711030859 keys moves eq walked)
end FjordLeaf5x41
namespace FjordLeaf5x42
def keys : List Nat := [21637263350862742603, 611933073709568394315, 1202228884068274046027, 2382820504785685349451, 2973116315144391001163, 3563412125503096652875, 7105186987655330563147, 7695482798014036214859, 8285778608372741866571, 9466370229090153169995, 11827553470524975776843, 16549919953394620990539, 18911103194829443597387, 20091694815546854900811, 21272286436264266204235, 22452878056981677507659, 25994652919133911417931, 27175244539851322721355, 28355836160568734024779, 30717019402003556631627, 35439385884873201845323, 37800569126308024452171, 38390864936666730103883, 38981160747025435755595, 40161752367742847059019, 40752048178101552710731, 41342343988460258362443, 44884118850612492272715, 45474414660971197924427, 46064710471329903576139, 47245302092047314879563, 49606485333482137486411, 54328851816351782700107, 56690035057786605306955, 57870626678504016610379, 59051218299221427913803, 60231809919938839217227, 63773584782091073127499, 66134768023525895734347, 68495951264960718341195, 75579500989265186161739, 85024233955004476589131, 94468966920743767016523, 103913699886483057443915, 153498547956614332187723, 162943280922353622615115, 172388013888092913042507, 181832746853832203469899, 226695228441093833000011, 236139961406833123427403, 245584694372572413854795, 255029427338311704282187]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 117 (v := 21637263350862742603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 146 (v := 611933073709568394315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 147 (v := 1202228884068274046027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 54 (v := 2382820504785685349451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 153 (v := 2973116315144391001163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 18 (v := 3563412125503096652875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 33 (v := 7105186987655330563147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 136 (v := 7695482798014036214859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 14 (v := 8285778608372741866571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 106 (v := 9466370229090153169995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 33 (v := 11827553470524975776843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 66 (v := 16549919953394620990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 105 (v := 18911103194829443597387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 96 (v := 20091694815546854900811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 19 (v := 21272286436264266204235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 15 (v := 22452878056981677507659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 14 (v := 25994652919133911417931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 147 (v := 27175244539851322721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 149 (v := 28355836160568734024779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 107 (v := 30717019402003556631627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 49 (v := 35439385884873201845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 180 (v := 37800569126308024452171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 101 (v := 38390864936666730103883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 160 (v := 38981160747025435755595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 19 (v := 40161752367742847059019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 77 (v := 40752048178101552710731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 181 (v := 41342343988460258362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 83 (v := 44884118850612492272715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 29 (v := 45474414660971197924427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch135.checked 89 (v := 46064710471329903576139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 61 (v := 47245302092047314879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 119 (v := 49606485333482137486411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 116 (v := 54328851816351782700107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 132 (v := 56690035057786605306955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch151.checked 84 (v := 57870626678504016610379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 101 (v := 59051218299221427913803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch153.checked 4 (v := 60231809919938839217227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 98 (v := 63773584782091073127499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 80 (v := 66134768023525895734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 88 (v := 68495951264960718341195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 34 (v := 75579500989265186161739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 181 (v := 85024233955004476589131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 5 (v := 94468966920743767016523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 28 (v := 103913699886483057443915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 147 (v := 153498547956614332187723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 78 (v := 162943280922353622615115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 58 (v := 172388013888092913042507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 27 (v := 181832746853832203469899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 100 (v := 226695228441093833000011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 47 (v := 236139961406833123427403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 110 (v := 245584694372572413854795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 63 (v := 255029427338311704282187) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (56, [(11, 12)]), (64, [(5, 6), (10, 11)]), (72, [(5, 6), (10, 11)]), (80, [(5, 6), (10, 11)]), (88, [(5, 6), (10, 11)]), (120, [(11, 12)]), (192, [(5, 6), (10, 11)]), (320, [(5, 6), (10, 11)]), (336, [(5, 6), (10, 11)]), (448, [(5, 6), (10, 11)]), (536, [(0, 3), (1, 3), (2, 7), (3, 10), (4, 11), (5, 8), (6, 12), (7, 11), (8, 10), (9, 11), (11, 12)]), (568, [(11, 12)]), (576, [(5, 6), (10, 11)]), (584, [(5, 6), (10, 11)]), (592, [(5, 6), (10, 11)]), (600, [(5, 6), (10, 11)]), (704, [(5, 6), (10, 11)]), (832, [(5, 6), (10, 11)]), (848, [(5, 6), (10, 11)]), (960, [(5, 6), (10, 11)]), (1088, [(5, 6), (10, 11)]), (1216, [(5, 6), (10, 11)]), (1344, [(5, 6), (10, 11)]), (1472, [(5, 6), (10, 11)]), (2048, [(5, 6), (10, 11)]), (2176, [(5, 6), (10, 11)]), (2304, [(5, 6), (10, 11)]), (2432, [(5, 6), (10, 11)])]
theorem walked : RowMask.check 21637263350862742603 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21637263350862742603) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21637263350862742603 keys moves eq walked)
end FjordLeaf5x42
namespace FjordLeaf5x43
def keys : List Nat := [21925493727014454347, 2383108735161837061195, 4744291976596659668043, 7105475218031482274891, 9466658459466304881739, 11827841700901127488587, 14189024942335950095435, 18911391425205595309131, 21272574666640417915979, 23633757908075240522827, 28356124390944885736523, 30717307632379708343371, 33078490873814530950219, 37800857356684176163915, 40162040598118998770763, 42523223839553821377611, 44884407080988643984459, 47245590322423466591307, 49606773563858289198155, 51967956805293111805003, 56690323288162757018699, 59051506529597579625547, 61412689771032402232395, 66135056253902047446091, 68496239495336870052939, 70857422736771692659787, 75579789219641337873483, 80302155702510983087179, 85024522185380628300875, 89746888668250273514571, 94469255151119918728267, 99191621633989563941963, 103913988116859209155659, 108636354599728854369355, 151137652945555661292619, 160582385911294951720011, 170027118877034242147403, 179471851842773532574795, 226695516671469984711755, 236140249637209275139147, 245584982602948565566539, 255029715568687855993931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 132 (v := 21925493727014454347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 69 (v := 2383108735161837061195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 175 (v := 4744291976596659668043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 45 (v := 7105475218031482274891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 120 (v := 9466658459466304881739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 46 (v := 11827841700901127488587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 93 (v := 14189024942335950095435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 116 (v := 18911391425205595309131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 29 (v := 21272574666640417915979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 12 (v := 23633757908075240522827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch097.checked 161 (v := 28356124390944885736523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 116 (v := 30717307632379708343371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch106.checked 161 (v := 33078490873814530950219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 0 (v := 37800857356684176163915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 31 (v := 40162040598118998770763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 14 (v := 42523223839553821377611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 93 (v := 44884407080988643984459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 72 (v := 47245590322423466591307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 130 (v := 49606773563858289198155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 13 (v := 51967956805293111805003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch149.checked 136 (v := 56690323288162757018699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 105 (v := 59051506529597579625547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 8 (v := 61412689771032402232395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 85 (v := 66135056253902047446091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch159.checked 93 (v := 68496239495336870052939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch160.checked 175 (v := 70857422736771692659787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 49 (v := 75579789219641337873483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 96 (v := 80302155702510983087179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 190 (v := 85024522185380628300875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 161 (v := 89746888668250273514571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 9 (v := 94469255151119918728267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 147 (v := 99191621633989563941963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 35 (v := 103913988116859209155659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 31 (v := 108636354599728854369355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 4 (v := 151137652945555661292619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 7 (v := 160582385911294951720011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 170 (v := 170027118877034242147403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 74 (v := 179471851842773532574795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 115 (v := 226695516671469984711755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 56 (v := 236140249637209275139147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 114 (v := 245584982602948565566539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 70 (v := 255029715568687855993931) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (352, [(11, 12)]), (480, [(11, 12)]), (736, [(11, 12)]), (864, [(11, 12)]), (992, [(11, 12)])]
theorem walked : RowMask.check 21925493727014454347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21925493727014454347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21925493727014454347 keys moves eq walked)
end FjordLeaf5x43
