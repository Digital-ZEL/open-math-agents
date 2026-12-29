import Batch001
import Batch012
import Batch013
import Batch019
import Batch025
import Batch026
import Batch029
import Batch037
import Batch040
import Batch045
import Batch047
import Batch054
import Batch057
import Batch061
import Batch063
import Batch066
import Batch068
import Batch071
import Batch078
import Batch079
import Batch081
import Batch085
import Batch086
import Batch090
import Batch091
import Batch092
import Batch093
import Batch094
import Batch100
import Batch101
import Batch104
import Batch105
import Batch107
import Batch108
import Batch110
import Batch118
import Batch121
import Batch126
import Batch132
import Batch133
import Batch136
import Batch141
import Batch142
import Batch162
import Batch163
import Batch171
import Batch178
import Batch183
import Batch186
import Batch187
import Batch190
import Batch195
import Batch199
import Batch202
import Batch204
import Batch205
import Batch208
import Batch211
import Batch216
import Batch217
import Batch220
import Batch223
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch254
import Batch258
import Batch261
import Batch263
import Batch264
import Batch269
import Batch272
import Batch274
import Batch275
import Batch278
import Batch279
import Batch281
import Batch290
import Batch293
import Batch302
import Batch308
import Batch310
import Batch312
import Batch313
import Batch314
import Batch315
import Batch317
import Batch318
import Batch319
import Batch320
import Batch321
import Batch322
import Batch325
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf4x5
def keys : List Nat := [1442437487426733131, 591738247846132384843, 1182034058204838036555, 2362625678922249339979, 2952921489280954991691, 3543217299639660643403, 4723808920357071946827, 5904400541074483250251, 7084992161791894553675, 8265583782509305857099, 9446175403226717160523, 10036471213585422812235, 10626767023944128463947, 11807358644661539767371, 12987950265378951070795, 14168541886096362374219, 15349133506813773677643, 16529725127531184981067, 18890908368966007587915, 20071499989683418891339, 21252091610400830194763, 22432683231118241498187, 23613274851835652801611, 24793866472553064105035, 25974458093270475408459, 27155049713987886711883, 28335641334705298015307, 29516232955422709318731, 30696824576140120622155, 31877416196857531925579, 33058007817574943229003, 34238599438292354532427, 35419191059009765835851, 37780374300444588442699, 38370670110803294094411, 40141557541879411049547, 42502740783314233656395, 44863924024749056263243, 47225107266183878870091, 47815403076542584521803, 49586290507618701476939, 75559306163401750152267, 76149601973760455803979, 76739897784119161455691, 80281672646271395365963, 81462264266988806669387, 85004039129141040579659, 85594334939499746231371, 86184630749858451883083, 94448772094880331007051, 95629363715597742310475, 99171138577749976220747, 100351730198467387524171, 103893505060619621434443, 105074096681337032737867, 113338238026358911861835, 113928533836717617513547, 118060604509228557075531, 122782970992098202289227, 123373266802456907940939, 151117169889316073571403, 152297761510033484874827, 155839536372185718785099, 157020127992903130088523, 160561902855055363998795, 161742494475772775302219, 165284269337925009212491, 166464860958642420515915, 170006635820794654426187, 171187227441512065729611, 174729002303664299639883, 175909593924381710943307, 179451368786533944853579, 180631960407251356157003, 184173735269403590067275, 188896101752273235280971, 193618468235142880494667, 198340834718012525708363, 226675033615230396990539, 227855625235947808293963, 231397400098100042204235, 232577991718817453507659, 236119766580969687417931, 237300358201687098721355, 245564499546708977845323, 246745091167426389148747, 250286866029578623059019, 251467457650296034362443, 255009232512448268272715, 256189824133165679576139, 264453965478187558700107, 269176331961057203913803, 273898698443926849127499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 53 (v := 1442437487426733131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 7 (v := 591738247846132384843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 147 (v := 1182034058204838036555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 47 (v := 2362625678922249339979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 95 (v := 2952921489280954991691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 51 (v := 3543217299639660643403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 120 (v := 4723808920357071946827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 2 (v := 5904400541074483250251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 76 (v := 7084992161791894553675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch045.checked 13 (v := 8265583782509305857099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 34 (v := 9446175403226717160523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 42 (v := 10036471213585422812235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 138 (v := 10626767023944128463947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 71 (v := 11807358644661539767371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 150 (v := 12987950265378951070795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 97 (v := 14168541886096362374219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 135 (v := 15349133506813773677643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 16 (v := 16529725127531184981067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 40 (v := 18890908368966007587915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 186 (v := 20071499989683418891339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 116 (v := 21252091610400830194763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 86 (v := 22432683231118241498187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 158 (v := 23613274851835652801611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 105 (v := 24793866472553064105035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 181 (v := 25974458093270475408459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 105 (v := 27155049713987886711883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 99 (v := 28335641334705298015307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 12 (v := 29516232955422709318731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 148 (v := 30696824576140120622155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 106 (v := 31877416196857531925579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 126 (v := 33058007817574943229003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 115 (v := 34238599438292354532427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 97 (v := 35419191059009765835851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 120 (v := 37780374300444588442699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 172 (v := 38370670110803294094411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 105 (v := 40141557541879411049547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 135 (v := 42502740783314233656395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 174 (v := 44863924024749056263243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 15 (v := 47225107266183878870091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 18 (v := 47815403076542584521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 2 (v := 49586290507618701476939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 180 (v := 75559306163401750152267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 44 (v := 76149601973760455803979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 147 (v := 76739897784119161455691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 10 (v := 80281672646271395365963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 79 (v := 81462264266988806669387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 179 (v := 85004039129141040579659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 97 (v := 85594334939499746231371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 134 (v := 86184630749858451883083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 99 (v := 94448772094880331007051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 159 (v := 95629363715597742310475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 85 (v := 99171138577749976220747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 111 (v := 100351730198467387524171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 151 (v := 103893505060619621434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 56 (v := 105074096681337032737867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 64 (v := 113338238026358911861835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 64 (v := 113928533836717617513547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 159 (v := 118060604509228557075531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 177 (v := 122782970992098202289227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 30 (v := 123373266802456907940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 180 (v := 151117169889316073571403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 49 (v := 152297761510033484874827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 94 (v := 155839536372185718785099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 23 (v := 157020127992903130088523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 2 (v := 160561902855055363998795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 112 (v := 161742494475772775302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 146 (v := 165284269337925009212491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 13 (v := 166464860958642420515915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 162 (v := 170006635820794654426187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 160 (v := 171187227441512065729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 82 (v := 174729002303664299639883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 7 (v := 175909593924381710943307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 129 (v := 179451368786533944853579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 39 (v := 180631960407251356157003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 175 (v := 184173735269403590067275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 123 (v := 188896101752273235280971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 6 (v := 193618468235142880494667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 111 (v := 198340834718012525708363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 94 (v := 226675033615230396990539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 131 (v := 227855625235947808293963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 127 (v := 231397400098100042204235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 157 (v := 232577991718817453507659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 182 (v := 236119766580969687417931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch315.checked 94 (v := 237300358201687098721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 0 (v := 245564499546708977845323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 188 (v := 246745091167426389148747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 110 (v := 250286866029578623059019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 34 (v := 251467457650296034362443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 116 (v := 255009232512448268272715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch321.checked 85 (v := 256189824133165679576139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 84 (v := 264453965478187558700107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 91 (v := 269176331961057203913803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 75 (v := 273898698443926849127499) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (56, [(11, 12)]), (152, [(11, 12)]), (168, [(11, 12)]), (184, [(11, 12)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (552, [(11, 12)]), (680, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(11, 12)]), (1176, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2512, [(0, 12), (1, 6), (2, 7), (3, 8), (5, 11), (9, 12), (10, 11), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3280, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 1442437487426733131 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1442437487426733131) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1442437487426733131 keys moves eq walked)
end FjordLeaf4x5
namespace FjordLeaf4x6
def keys : List Nat := [1730667863578444875, 1182322288580989748299, 2362913909298401051723, 3543505530015812355147, 4724097150733223658571, 5904688771450634961995, 7085280392168046265419, 9446463633602868872267, 10627055254320280175691, 11807646875037691479115, 14168830116472514085963, 15349421737189925389387, 16530013357907336692811, 18891196599342159299659, 20071788220059570603083, 21252379840776981906507, 23613563082211804513355, 24794154702929215816779, 25974746323646627120203, 28335929565081449727051, 29516521185798861030475, 30697112806516272333899, 33058296047951094940747, 34238887668668506244171, 35419479289385917547595, 37780662530820740154443, 40141845772255562761291, 42503029013690385368139, 44864212255125207974987, 47225395496560030581835, 49586578737994853188683, 75559594393777901864011, 76740186014495313167435, 80281960876647547077707, 81462552497364958381131, 85004327359517192291403, 86184918980234603594827, 94449060325256482718795, 95629651945973894022219, 99171426808126127932491, 100352018428843539235915, 103893793290995773146187, 105074384911713184449611, 113338526256735063573579, 118060892739604708787275, 122783259222474354000971, 151117458119692225283147, 155839824602561870496843, 160562191085431515710539, 165284557568301160924235, 170006924051170806137931, 174729290534040451351627, 179451657016910096565323, 184174023499779741779019, 188896389982649386992715, 193618756465519032206411, 198341122948388677420107, 226675321845606548702283, 231397688328476193915979, 236120054811345839129675, 245564787777085129557067, 250287154259954774770763, 255009520742824419984459, 264454253708563710411851, 269176620191433355625547, 273898986674303000839243]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 87 (v := 1730667863578444875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 180 (v := 1182322288580989748299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 79 (v := 2362913909298401051723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 82 (v := 3543505530015812355147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 152 (v := 4724097150733223658571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 28 (v := 5904688771450634961995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 106 (v := 7085280392168046265419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 64 (v := 9446463633602868872267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 156 (v := 10627055254320280175691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 98 (v := 11807646875037691479115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 119 (v := 14168830116472514085963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 147 (v := 15349421737189925389387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 36 (v := 16530013357907336692811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 67 (v := 18891196599342159299659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 13 (v := 20071788220059570603083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 139 (v := 21252379840776981906507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 179 (v := 23613563082211804513355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 118 (v := 24794154702929215816779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 6 (v := 25974746323646627120203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 125 (v := 28335929565081449727051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 23 (v := 29516521185798861030475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 170 (v := 30697112806516272333899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 141 (v := 33058296047951094940747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 121 (v := 34238887668668506244171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 111 (v := 35419479289385917547595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 149 (v := 37780662530820740154443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 128 (v := 40141845772255562761291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 161 (v := 42503029013690385368139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 2 (v := 44864212255125207974987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 37 (v := 47225395496560030581835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 20 (v := 49586578737994853188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 16 (v := 75559594393777901864011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 164 (v := 76740186014495313167435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 35 (v := 80281960876647547077707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 91 (v := 81462552497364958381131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 1 (v := 85004327359517192291403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 139 (v := 86184918980234603594827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 114 (v := 94449060325256482718795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 168 (v := 95629651945973894022219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 95 (v := 99171426808126127932491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 116 (v := 100352018428843539235915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 162 (v := 103893793290995773146187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 60 (v := 105074384911713184449611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 79 (v := 113338526256735063573579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 170 (v := 118060892739604708787275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 184 (v := 122783259222474354000971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 22 (v := 151117458119692225283147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 126 (v := 155839824602561870496843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 32 (v := 160562191085431515710539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 168 (v := 165284557568301160924235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 189 (v := 170006924051170806137931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 103 (v := 174729290534040451351627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 155 (v := 179451657016910096565323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 190 (v := 184174023499779741779019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 152 (v := 188896389982649386992715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 32 (v := 193618756465519032206411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 133 (v := 198341122948388677420107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 121 (v := 226675321845606548702283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 149 (v := 231397688328476193915979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 4 (v := 236120054811345839129675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 13 (v := 245564787777085129557067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 119 (v := 250287154259954774770763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 127 (v := 255009520742824419984459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 96 (v := 264454253708563710411851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 97 (v := 269176620191433355625547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 82 (v := 273898986674303000839243) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (176, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (432, [(11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3520, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (3776, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 1730667863578444875 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1730667863578444875) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1730667863578444875 keys moves eq walked)
end FjordLeaf4x6
