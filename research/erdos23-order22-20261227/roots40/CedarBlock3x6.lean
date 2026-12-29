import Batch001
import Batch002
import Batch013
import Batch014
import Batch019
import Batch026
import Batch029
import Batch030
import Batch037
import Batch040
import Batch047
import Batch057
import Batch071
import Batch079
import Batch081
import Batch086
import Batch090
import Batch092
import Batch110
import Batch111
import Batch121
import Batch126
import Batch127
import Batch133
import Batch162
import Batch163
import Batch171
import Batch172
import Batch174
import Batch177
import Batch178
import Batch183
import Batch185
import Batch195
import Batch199
import Batch201
import Batch202
import Batch204
import Batch205
import Batch211
import Batch216
import Batch217
import Batch220
import Batch229
import Batch230
import Batch242
import Batch246
import Batch253
import Batch254
import Batch259
import Batch264
import Batch265
import Batch270
import Batch272
import Batch281
import Batch282
import Batch288
import Batch289
import Batch290
import Batch302
import Batch303
import Batch309
import Batch310
import Batch316
import Batch317
import Batch319
import Batch322
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x3
def keys : List Nat := [1157734618381091915, 2362340976053203698763, 4723524217488026305611, 9445890700357671519307, 18890623666096961946699, 23612990148966607160395, 37780089597575542801483, 42502456080445188015179, 75559021460532704511051, 80281387943402349724747, 94448487392011285365835, 99170853874880930579531, 113337953323489866220619, 118060319806359511434315, 151116885186447027930187, 155839251669316673143883, 160561618152186318357579, 170006351117925608784971, 174728717600795253998667, 188895817049404189639755, 193618183532273834853451, 226674748912361351349323, 231397115395230996563019, 245564214843839932204107, 250286581326709577417803, 264453680775318513058891, 269176047258188158272587]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 7 (v := 1157734618381091915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 4 (v := 2362340976053203698763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 78 (v := 4723524217488026305611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 1 (v := 9445890700357671519307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 4 (v := 18890623666096961946699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 129 (v := 23612990148966607160395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 86 (v := 37780089597575542801483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 107 (v := 42502456080445188015179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 144 (v := 75559021460532704511051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 174 (v := 80281387943402349724747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 82 (v := 94448487392011285365835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 72 (v := 99170853874880930579531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 44 (v := 113337953323489866220619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 144 (v := 118060319806359511434315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 134 (v := 151116885186447027930187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 52 (v := 155839251669316673143883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 161 (v := 160561618152186318357579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 126 (v := 170006351117925608784971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 53 (v := 174728717600795253998667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 89 (v := 188895817049404189639755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 170 (v := 193618183532273834853451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 58 (v := 226674748912361351349323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 99 (v := 231397115395230996563019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 175 (v := 245564214843839932204107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 97 (v := 250286581326709577417803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 65 (v := 264453680775318513058891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 78 (v := 269176047258188158272587) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (544, [(11, 12)]), (608, [(11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1568, [(11, 12)]), (1632, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1157734618381091915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1157734618381091915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1157734618381091915 keys moves eq walked)
end CedarLeaf3x3
namespace CedarLeaf3x4
def keys : List Nat := [1734195370684515403, 1182325816088095818827, 2362917436805507122251, 3543509057522918425675, 4724100678240329729099, 5904692298957741032523, 7085283919675152335947, 9446467161109974942795, 11807650402544797549643, 18891200126849265370187, 20071791747566676673611, 21252383368284087977035, 23613566609718910583883, 24794158230436321887307, 25974749851153733190731, 37780666058327846224971, 40141849299762668831819, 42503032541197491438667, 44864215782632314045515, 75559597921285007934539, 76740189542002419237963, 77920781162719830541387, 80281964404154653148235, 81462556024872064451659, 82643147645589475755083, 94449063852763588789323, 95629655473481000092747, 96810247094198411396171, 99171430335633234003019, 100352021956350645306443, 101532613577068056609867, 113338529784242169644107, 115699713025676992250955, 118060896267111814857803, 120422079508546637464651, 151117461647199331353675, 155839828130068976567371, 160562194612938621781067, 170006927578677912208459, 174729294061547557422155, 188896393510156493063243, 193618759993026138276939, 226675325373113654772811, 231397691855983299986507, 245564791304592235627595, 250287157787461880841291, 264454257236070816482379, 269176623718940461696075]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 96 (v := 1734195370684515403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 188 (v := 1182325816088095818827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 84 (v := 2362917436805507122251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 89 (v := 3543509057522918425675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 161 (v := 4724100678240329729099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 36 (v := 5904692298957741032523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 111 (v := 7085283919675152335947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 72 (v := 9446467161109974942795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 103 (v := 11807650402544797549643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 72 (v := 18891200126849265370187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 16 (v := 20071791747566676673611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 141 (v := 21252383368284087977035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 184 (v := 23613566609718910583883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 121 (v := 24794158230436321887307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 8 (v := 25974749851153733190731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 158 (v := 37780666058327846224971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 132 (v := 40141849299762668831819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch126.checked 170 (v := 42503032541197491438667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 6 (v := 44864215782632314045515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 23 (v := 75559597921285007934539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 170 (v := 76740189542002419237963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 129 (v := 77920781162719830541387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 42 (v := 80281964404154653148235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 97 (v := 81462556024872064451659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 15 (v := 82643147645589475755083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 119 (v := 94449063852763588789323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 171 (v := 95629655473481000092747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 2 (v := 96810247094198411396171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 100 (v := 99171430335633234003019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 119 (v := 100352021956350645306443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 31 (v := 101532613577068056609867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 88 (v := 113338529784242169644107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 175 (v := 115699713025676992250955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 179 (v := 118060896267111814857803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 101 (v := 120422079508546637464651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 30 (v := 151117461647199331353675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 134 (v := 155839828130068976567371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 39 (v := 160562194612938621781067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 1 (v := 170006927578677912208459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 107 (v := 174729294061547557422155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 159 (v := 188896393510156493063243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch290.checked 39 (v := 193618759993026138276939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 128 (v := 226675325373113654772811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 156 (v := 231397691855983299986507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 18 (v := 245564791304592235627595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 124 (v := 250287157787461880841291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 104 (v := 264454257236070816482379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 105 (v := 269176623718940461696075) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1392, [(11, 12)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1734195370684515403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1734195370684515403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1734195370684515403 keys moves eq walked)
end CedarLeaf3x4
namespace CedarLeaf3x5
def keys : List Nat := [2310656122987938891, 4724677138992633152587, 9447043621862278366283, 18891776587601568793675, 37781242519080149648459, 75560174382037311358027, 94449640313515892212811, 113339106244994473067595, 151118038107951634777163, 170007504039430215631947, 188896969970908796486731, 226675901833865958196299, 245565367765344539051083, 264454833696823119905867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 158 (v := 2310656122987938891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 26 (v := 4724677138992633152587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 123 (v := 9447043621862278366283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 112 (v := 18891776587601568793675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 18 (v := 37781242519080149648459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 71 (v := 75560174382037311358027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 142 (v := 94449640313515892212811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 123 (v := 113339106244994473067595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 90 (v := 151118038107951634777163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 41 (v := 170007504039430215631947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 15 (v := 188896969970908796486731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 176 (v := 226675901833865958196299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 41 (v := 245565367765344539051083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 137 (v := 264454833696823119905867) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2310656122987938891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2310656122987938891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2310656122987938891 keys moves eq walked)
end CedarLeaf3x5
namespace CedarLeaf3x6
def keys : List Nat := [2887116875291362379, 1183478737592702665803, 2364070358310113969227, 4725253599744936576075, 5905845220462347879499, 7086436841179759182923, 9447620082614581789771, 11808803324049404396619, 18892353048353872217163, 20072944669071283520587, 21253536289788694824011, 37781818979832453071947, 40143002221267275678795, 42504185462702098285643, 44865368704136920892491, 75560750842789614781515, 76741342463507026084939, 77921934084224437388363, 80283117325659259995211, 82644300567094082602059, 94450216774268195636299, 95630808394985606939723, 96811400015703018243147, 113339682705746776491083, 115700865947181599097931, 151118614568703938200651, 153479797810138760807499, 160563347534443228628043, 162924530775878051234891, 170008080500182519055435, 172369263741617341662283, 188897546431661099910219, 191258729673095922517067, 226676478294618261619787, 229037661536053084226635, 245565944226096842474571, 247927127467531665081419, 264455410157575423329355, 266816593399010245936203]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 26 (v := 2887116875291362379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 61 (v := 1183478737592702665803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 138 (v := 2364070358310113969227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 78 (v := 4725253599744936576075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 93 (v := 5905845220462347879499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 162 (v := 7086436841179759182923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 178 (v := 9447620082614581789771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 150 (v := 11808803324049404396619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 152 (v := 18892353048353872217163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 48 (v := 20072944669071283520587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 170 (v := 21253536289788694824011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 65 (v := 37781818979832453071947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 166 (v := 40143002221267275678795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch127.checked 29 (v := 42504185462702098285643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 34 (v := 44865368704136920892491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 117 (v := 75560750842789614781515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 17 (v := 76741342463507026084939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 145 (v := 77921934084224437388363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 95 (v := 80283117325659259995211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 29 (v := 82644300567094082602059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 165 (v := 94450216774268195636299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 186 (v := 95630808394985606939723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 10 (v := 96811400015703018243147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch211.checked 156 (v := 113339682705746776491083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 178 (v := 115700865947181599097931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 149 (v := 151118614568703938200651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 57 (v := 153479797810138760807499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 141 (v := 160563347534443228628043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 126 (v := 162924530775878051234891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 81 (v := 170008080500182519055435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 134 (v := 172369263741617341662283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 61 (v := 188897546431661099910219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 36 (v := 191258729673095922517067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 29 (v := 226676478294618261619787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 66 (v := 229037661536053084226635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 63 (v := 245565944226096842474571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 32 (v := 247927127467531665081419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch322.checked 169 (v := 264455410157575423329355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 21 (v := 266816593399010245936203) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1632, [(0, 6), (4, 12), (5, 11), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 2887116875291362379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2887116875291362379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2887116875291362379 keys moves eq walked)
end CedarLeaf3x6
