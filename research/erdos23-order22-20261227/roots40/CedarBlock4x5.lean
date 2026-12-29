import Batch001
import Batch002
import Batch013
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch041
import Batch047
import Batch048
import Batch057
import Batch063
import Batch068
import Batch071
import Batch078
import Batch081
import Batch082
import Batch086
import Batch087
import Batch090
import Batch091
import Batch094
import Batch095
import Batch101
import Batch105
import Batch108
import Batch110
import Batch111
import Batch126
import Batch127
import Batch136
import Batch144
import Batch145
import Batch162
import Batch163
import Batch174
import Batch178
import Batch185
import Batch186
import Batch187
import Batch191
import Batch192
import Batch193
import Batch194
import Batch195
import Batch200
import Batch201
import Batch202
import Batch205
import Batch206
import Batch208
import Batch209
import Batch211
import Batch217
import Batch218
import Batch220
import Batch221
import Batch223
import Batch229
import Batch230
import Batch240
import Batch246
import Batch250
import Batch254
import Batch261
import Batch264
import Batch265
import Batch269
import Batch272
import Batch274
import Batch275
import Batch276
import Batch279
import Batch281
import Batch282
import Batch290
import Batch293
import Batch294
import Batch296
import Batch302
import Batch303
import Batch310
import Batch313
import Batch314
import Batch316
import Batch317
import Batch319
import Batch320
import Batch322
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf4x3
def keys : List Nat := [1442017747822642251, 1182033638465233945675, 2362625259182645249099, 3543216879900056552523, 4723808500617467855947, 5904400121334879159371, 7084991742052290462795, 9446174983487113069643, 11807358224921935676491, 14168541466356758283339, 16529724707791580890187, 18890907949226403497035, 20071499569943814800459, 21252091190661226103883, 23613274432096048710731, 24793866052813460014155, 25974457673530871317579, 28335640914965693924427, 30696824156400516531275, 33058007397835339138123, 35419190639270161744971, 37780373880704984351819, 42502740363574629565515, 47225106846444274779211, 51947473329313919992907, 75559305743662146061387, 77920488985096968668235, 80281672226531791275083, 82642855467966613881931, 85004038709401436488779, 87365221950836259095627, 89726405192271081702475, 92087588433705904309323, 94448771675140726916171, 96809954916575549523019, 99171138158010372129867, 101532321399445194736715, 103893504640880017343563, 106254687882314839950411, 108615871123749662557259, 113338237606619307770955, 118060604089488952984651, 122782970572358598198347, 127505337055228243412043, 151117169469576469480523, 152297761090293880783947, 155839535952446114694219, 157020127573163525997643, 160561902435315759907915, 165284268918185405121611, 170006635401055050335307, 171187227021772461638731, 174729001883924695549003, 175909593504642106852427, 179451368366794340762699, 184173734849663985976395, 188896101332533631190091, 193618467815403276403787, 198340834298272921617483, 203063200781142566831179, 226675033195490792899659, 231397399678360438113355, 236119766161230083327051, 240842132644099728540747, 245564499126969373754443, 250286865609839018968139, 255009232092708664181835, 264453965058447954609227, 273898698024187245036619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 51 (v := 1442017747822642251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 145 (v := 1182033638465233945675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 45 (v := 2362625259182645249099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 49 (v := 3543216879900056552523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 118 (v := 4723808500617467855947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 0 (v := 5904400121334879159371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 74 (v := 7084991742052290462795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 32 (v := 9446174983487113069643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 69 (v := 11807358224921935676491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 95 (v := 14168541466356758283339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 14 (v := 16529724707791580890187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 39 (v := 18890907949226403497035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 185 (v := 20071499569943814800459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 115 (v := 21252091190661226103883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 157 (v := 23613274432096048710731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 104 (v := 24793866052813460014155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 180 (v := 25974457673530871317579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 97 (v := 28335640914965693924427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 146 (v := 30696824156400516531275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 124 (v := 33058007397835339138123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 95 (v := 35419190639270161744971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 118 (v := 37780373880704984351819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 133 (v := 42502740363574629565515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 14 (v := 47225106846444274779211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch144.checked 172 (v := 51947473329313919992907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 178 (v := 75559305743662146061387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 116 (v := 77920488985096968668235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 8 (v := 80281672226531791275083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 4 (v := 82642855467966613881931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 177 (v := 85004038709401436488779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 132 (v := 87365221950836259095627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 176 (v := 89726405192271081702475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 140 (v := 92087588433705904309323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 98 (v := 94448771675140726916171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 186 (v := 96809954916575549523019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 84 (v := 99171138158010372129867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 26 (v := 101532321399445194736715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 149 (v := 103893504640880017343563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 155 (v := 106254687882314839950411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 82 (v := 108615871123749662557259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 62 (v := 113338237606619307770955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 158 (v := 118060604089488952984651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 176 (v := 122782970572358598198347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 112 (v := 127505337055228243412043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 178 (v := 151117169469576469480523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 47 (v := 152297761090293880783947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 92 (v := 155839535952446114694219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 21 (v := 157020127573163525997643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 0 (v := 160561902435315759907915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 144 (v := 165284268918185405121611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 161 (v := 170006635401055050335307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 159 (v := 171187227021772461638731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 81 (v := 174729001883924695549003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 6 (v := 175909593504642106852427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 127 (v := 179451368366794340762699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 173 (v := 184173734849663985976395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 121 (v := 188896101332533631190091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 4 (v := 193618467815403276403787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 110 (v := 198340834298272921617483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 166 (v := 203063200781142566831179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 92 (v := 226675033195490792899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 125 (v := 231397399678360438113355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 180 (v := 236119766161230083327051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 18 (v := 240842132644099728540747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 191 (v := 245564499126969373754443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 109 (v := 250286865609839018968139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 114 (v := 255009232092708664181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 83 (v := 264453965058447954609227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 74 (v := 273898698024187245036619) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(3, 4), (6, 7), (11, 12)]), (304, [(3, 4), (6, 7), (11, 12)]), (368, [(3, 4), (6, 7), (11, 12)]), (1504, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 5), (5, 10), (8, 12), (9, 12), (11, 12)]), (3520, [(0, 12), (1, 6), (2, 7), (3, 8), (4, 10), (5, 11), (8, 12), (9, 12)]), (3648, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)]), (3776, [(0, 3), (1, 6), (2, 9), (3, 10), (4, 10), (5, 11), (6, 12), (7, 12), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 1442017747822642251 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1442017747822642251) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1442017747822642251 keys moves eq walked)
end CedarLeaf4x3
namespace CedarLeaf4x4
def keys : List Nat := [2306708876277777483, 4724673191745922991179, 9447039674615568204875, 18891772640354858632267, 37781238571833439487051, 75560170434790601196619, 94449636366269182051403, 113339102297747762906187, 151118034160704924615755, 160562767126444215043147, 170007500092183505470539, 188896966023662086325323, 226675897886619248034891, 245565363818097828889675, 264454829749576409744459]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 145 (v := 2306708876277777483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 14 (v := 4724673191745922991179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 111 (v := 9447039674615568204875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 106 (v := 18891772640354858632267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 6 (v := 37781238571833439487051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 60 (v := 75560170434790601196619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 136 (v := 94449636366269182051403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 111 (v := 113339102297747762906187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 77 (v := 151118034160704924615755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 76 (v := 160562767126444215043147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 35 (v := 170007500092183505470539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 3 (v := 188896966023662086325323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 165 (v := 226675897886619248034891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 35 (v := 245565363818097828889675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 125 (v := 264454829749576409744459) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(3, 4), (6, 7), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (640, [(3, 4), (6, 7), (11, 12)]), (704, [(11, 12)]), (1088, [(11, 12)]), (1152, [(3, 4), (6, 7), (11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(3, 4), (6, 7), (11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (1664, [(3, 4), (6, 7), (11, 12)]), (1728, [(11, 12)]), (2432, [(3, 4), (6, 7), (11, 12)]), (2688, [(3, 4), (6, 7), (11, 12)]), (3200, [(3, 4), (6, 7), (11, 12)]), (3456, [(3, 4), (6, 7), (11, 12)]), (3712, [(3, 4), (6, 7), (11, 12)])]
theorem walked : RowMask.check 2306708876277777483 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2306708876277777483) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2306708876277777483 keys moves eq walked)
end CedarLeaf4x4
namespace CedarLeaf4x5
def keys : List Nat := [3459630380884624459, 2364642871815707231307, 4725826113250529838155, 7087009354685352445003, 9448192596120175051851, 11809375837554997658699, 14170559078989820265547, 18892925561859465479243, 21254108803294288086091, 23615292044729110692939, 28337658527598755906635, 37782391493338046334027, 42504757976207691547723, 47227124459077336761419, 51949490941946981975115, 75561323356295208043595, 77922506597730030650443, 80283689839164853257291, 85006056322034498470987, 89728422804904143684683, 94450789287773788898379, 96811972529208611505227, 99173155770643434112075, 103895522253513079325771, 113340255219252369753163, 118062621702122014966859, 122784988184991660180555, 127507354667861305394251, 151119187082209531462731, 160563920047948821890123, 170008653013688112317515, 179453385979427402744907, 188898118945166693172299, 198342851910905983599691, 226677050808123854881867, 236121783773863145309259, 245566516739602435736651, 255011249705341726164043, 264455982671081016591435, 273900715636820307018827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 69 (v := 3459630380884624459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 181 (v := 2364642871815707231307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 114 (v := 4725826113250529838155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 9 (v := 7087009354685352445003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 23 (v := 9448192596120175051851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 188 (v := 11809375837554997658699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 185 (v := 14170559078989820265547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 182 (v := 18892925561859465479243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 1 (v := 21254108803294288086091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 47 (v := 23615292044729110692939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 57 (v := 28337658527598755906635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 97 (v := 37782391493338046334027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 58 (v := 42504757976207691547723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 140 (v := 47227124459077336761419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 35 (v := 51949490941946981975115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 155 (v := 75561323356295208043595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 159 (v := 77922506597730030650443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 129 (v := 80283689839164853257291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch187.checked 66 (v := 85006056322034498470987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch193.checked 30 (v := 89728422804904143684683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 181 (v := 94450789287773788898379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 16 (v := 96811972529208611505227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 131 (v := 99173155770643434112075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 22 (v := 103895522253513079325771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 176 (v := 113340255219252369753163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 31 (v := 118062621702122014966859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 38 (v := 122784988184991660180555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 137 (v := 127507354667861305394251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 188 (v := 151119187082209531462731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 176 (v := 160563920047948821890123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 110 (v := 170008653013688112317515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 81 (v := 179453385979427402744907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 91 (v := 188898118945166693172299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 37 (v := 198342851910905983599691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 67 (v := 226677050808123854881867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 69 (v := 236121783773863145309259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 79 (v := 245566516739602435736651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 179 (v := 255011249705341726164043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 189 (v := 264455982671081016591435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 127 (v := 273900715636820307018827) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(224, [(11, 12)]), (352, [(11, 12)]), (416, [(3, 4), (6, 7), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1184, [(3, 4), (6, 7), (11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1440, [(3, 4), (6, 7), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)])]
theorem walked : RowMask.check 3459630380884624459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3459630380884624459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3459630380884624459 keys moves eq walked)
end CedarLeaf4x5
