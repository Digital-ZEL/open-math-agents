import Batch004
import Batch005
import Batch015
import Batch016
import Batch021
import Batch022
import Batch027
import Batch032
import Batch042
import Batch049
import Batch050
import Batch055
import Batch059
import Batch074
import Batch080
import Batch083
import Batch085
import Batch096
import Batch100
import Batch102
import Batch103
import Batch113
import Batch114
import Batch128
import Batch129
import Batch137
import Batch138
import Batch165
import Batch166
import Batch172
import Batch173
import Batch175
import Batch177
import Batch179
import Batch180
import Batch185
import Batch188
import Batch191
import Batch192
import Batch197
import Batch200
import Batch201
import Batch206
import Batch208
import Batch213
import Batch221
import Batch233
import Batch234
import Batch243
import Batch247
import Batch248
import Batch251
import Batch255
import Batch284
import Batch285
import Batch291
import Batch294
import Batch305
import Batch306
import Batch309
import Batch311
import Batch313
import Batch314
import Batch324
import Batch326
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf4x12
def keys : List Nat := [10376596458556032075, 2371559837893378638923, 4732743079328201245771, 9455109562197846459467, 18899842527937136886859, 21261025769371959493707, 28344575493676427314251, 37789308459415717741643, 42511674942285362955339, 47234041425155008169035, 75568240322372879451211, 77929423563807702058059, 80290606805242524664907, 85012973288112169878603, 94457706253851460305995, 103902439219590750733387, 113347172185330041160779, 122791905151069331588171, 151126104048287202870347, 155848470531156848084043, 160570837014026493297739, 188905035911244364579915, 193627402394114009793611, 198349768876983655007307, 226683967774201526289483, 231406334257071171503179, 236128700739940816716875, 264462899637158687999051, 273907632602897978426443]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 157 (v := 10376596458556032075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 112 (v := 2371559837893378638923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 12 (v := 4732743079328201245771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 124 (v := 9455109562197846459467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 6 (v := 18899842527937136886859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 46 (v := 21261025769371959493707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 74 (v := 28344575493676427314251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 118 (v := 37789308459415717741643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 111 (v := 42511674942285362955339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 153 (v := 47234041425155008169035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 159 (v := 75568240322372879451211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 87 (v := 77929423563807702058059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 177 (v := 80290606805242524664907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 4 (v := 85012973288112169878603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 9 (v := 94457706253851460305995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 109 (v := 103902439219590750733387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 53 (v := 113347172185330041160779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 136 (v := 122791905151069331588171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 64 (v := 151126104048287202870347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 143 (v := 155848470531156848084043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 121 (v := 160570837014026493297739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 98 (v := 188905035911244364579915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 14 (v := 193627402394114009793611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 134 (v := 198349768876983655007307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 60 (v := 226683967774201526289483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 125 (v := 231406334257071171503179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 126 (v := 236128700739940816716875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 30 (v := 264462899637158687999051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 161 (v := 273907632602897978426443) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1120, [(11, 12)]), (1184, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(11, 12)]), (1312, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(11, 12)]), (1440, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10376596458556032075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10376596458556032075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10376596458556032075 keys moves eq walked)
end DeltaLeaf4x12
namespace DeltaLeaf4x13
def keys : List Nat := [10953057210859455563, 1191544677928270758987, 2372136298645682062411, 3552727919363093365835, 4733319540080504669259, 7094502781515327276107, 9455686022950149882955, 10636277643667561186379, 11816869264384972489803, 18900418988689440310347, 20081010609406851613771, 21261602230124262917195, 22442193850841674220619, 28345151954428730737739, 29525743575146142041163, 30706335195863553344587, 37789884920168021165131, 42512251403037666378827, 47234617885907311592523, 75568816783125182874699, 76749408403842594178123, 77930000024560005481547, 79110591645277416784971, 80291183265994828088395, 82652366507429650695243, 85013549748864473302091, 86194141369581884605515, 87374732990299295908939, 94458282714603763729483, 95638874335321175032907, 96819465956038586336331, 103903015680343054156875, 105083607301060465460299, 106264198921777876763723, 113347748646082344584267, 122792481611821635011659, 151126680509039506293835, 155849046991909151507531, 160571413474778796721227, 188905612371996668003403, 193627978854866313217099, 198350345337735958430795, 226684544234953829712971, 231406910717823474926667, 236129277200693120140363, 264463476097910991422539, 273908209063650281849931]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 12 (v := 10953057210859455563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 143 (v := 1191544677928270758987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 157 (v := 2372136298645682062411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 103 (v := 3552727919363093365835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 52 (v := 4733319540080504669259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 43 (v := 7094502781515327276107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 160 (v := 9455686022950149882955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 143 (v := 10636277643667561186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 39 (v := 11816869264384972489803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 40 (v := 18900418988689440310347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 20 (v := 20081010609406851613771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 81 (v := 21261602230124262917195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 170 (v := 22442193850841674220619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 99 (v := 28345151954428730737739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 128 (v := 29525743575146142041163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 174 (v := 30706335195863553344587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 160 (v := 37789884920168021165131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 147 (v := 42512251403037666378827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 180 (v := 47234617885907311592523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 4 (v := 75568816783125182874699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch172.checked 189 (v := 76749408403842594178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 105 (v := 77930000024560005481547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 26 (v := 79110591645277416784971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 17 (v := 80291183265994828088395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 104 (v := 82652366507429650695243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 13 (v := 85013549748864473302091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 5 (v := 86194141369581884605515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 191 (v := 87374732990299295908939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 29 (v := 94458282714603763729483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 55 (v := 95638874335321175032907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 92 (v := 96819465956038586336331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 115 (v := 103903015680343054156875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 95 (v := 105083607301060465460299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 183 (v := 106264198921777876763723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 79 (v := 113347748646082344584267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 143 (v := 122792481611821635011659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 108 (v := 151126680509039506293835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 182 (v := 155849046991909151507531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 154 (v := 160571413474778796721227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 136 (v := 188905612371996668003403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 47 (v := 193627978854866313217099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 158 (v := 198350345337735958430795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 95 (v := 226684544234953829712971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 156 (v := 231406910717823474926667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch314.checked 135 (v := 236129277200693120140363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 52 (v := 264463476097910991422539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch326.checked 166 (v := 273908209063650281849931) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3264, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3648, [(0, 6), (5, 12), (11, 12)]), (3776, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10953057210859455563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10953057210859455563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10953057210859455563 keys moves eq walked)
end DeltaLeaf4x13
namespace DeltaLeaf4x14
def keys : List Nat := [13835360972376573003, 9458568326711667000395, 18903301292450957427787, 28348034258190247855179, 37792767223929538282571, 47237500189668828709963, 75571699086886699992139, 85016432052625990419531, 94461165018365280846923, 113350630949843861701707, 122795363915583152129099, 151129562812801023411275, 188908494675758185120843, 226687426538715346830411, 264466358401672508539979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 137 (v := 13835360972376573003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 74 (v := 9458568326711667000395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 117 (v := 18903301292450957427787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 162 (v := 28348034258190247855179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 76 (v := 37792767223929538282571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 62 (v := 47237500189668828709963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 106 (v := 75571699086886699992139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 48 (v := 85016432052625990419531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 88 (v := 94461165018365280846923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 160 (v := 113350630949843861701707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 172 (v := 122795363915583152129099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 32 (v := 151129562812801023411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 42 (v := 188908494675758185120843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 5 (v := 226687426538715346830411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 119 (v := 264466358401672508539979) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(1408, [(11, 12)])]
theorem walked : RowMask.check 13835360972376573003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13835360972376573003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13835360972376573003 keys moves eq walked)
end DeltaLeaf4x14
namespace DeltaLeaf4x15
def keys : List Nat := [14411821724679996491, 1195003442442091299915, 2375595063159502603339, 4736778304594325210187, 7097961546029147817035, 9459144787463970423883, 10639736408181381727307, 11820328028898793030731, 18903877753203260851275, 20084469373920672154699, 21265060994638083458123, 28348610718942551278667, 29529202339659962582091, 30709793960377373885515, 37793343684681841706059, 42515710167551486919755, 47238076650421132133451, 75572275547639003415627, 76752867168356414719051, 77933458789073826022475, 80294642030508648629323, 82655825271943471236171, 85017008513378293843019, 86197600134095705146443, 87378191754813116449867, 94461741479117584270411, 95642333099834995573835, 96822924720552406877259, 103906474444856874697803, 106267657686291697304651, 113351207410596165125195, 122795940376335455552587, 151130139273553326834763, 153491322514988149441611, 155852505756422972048459, 158213688997857794655307, 188909071136510488544331, 226688002999467650253899, 229049186240902472860747, 231410369482337295467595, 233771552723772118074443, 264466934862424811963467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 186 (v := 14411821724679996491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch016.checked 15 (v := 1195003442442091299915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 56 (v := 2375595063159502603339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 148 (v := 4736778304594325210187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 115 (v := 7097961546029147817035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 102 (v := 9459144787463970423883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 168 (v := 10639736408181381727307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 114 (v := 11820328028898793030731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 143 (v := 18903877753203260851275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 53 (v := 20084469373920672154699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 133 (v := 21265060994638083458123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 179 (v := 28348610718942551278667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 138 (v := 29529202339659962582091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 18 (v := 30709793960377373885515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 123 (v := 37793343684681841706059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 36 (v := 42515710167551486919755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 90 (v := 47238076650421132133451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 143 (v := 75572275547639003415627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 45 (v := 76752867168356414719051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 139 (v := 77933458789073826022475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 97 (v := 80294642030508648629323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 127 (v := 82655825271943471236171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch188.checked 61 (v := 85017008513378293843019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 18 (v := 86197600134095705146443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 10 (v := 87378191754813116449867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 107 (v := 94461741479117584270411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 75 (v := 95642333099834995573835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 111 (v := 96822924720552406877259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch206.checked 133 (v := 103906474444856874697803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch208.checked 186 (v := 106267657686291697304651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 191 (v := 113351207410596165125195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch221.checked 185 (v := 122795940376335455552587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 81 (v := 151130139273553326834763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 64 (v := 153491322514988149441611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 19 (v := 155852505756422972048459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 176 (v := 158213688997857794655307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch285.checked 88 (v := 188909071136510488544331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 39 (v := 226688002999467650253899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 143 (v := 229049186240902472860747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 178 (v := 231410369482337295467595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 77 (v := 233771552723772118074443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 143 (v := 264466934862424811963467) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1072, [(11, 12)]), (1200, [(11, 12)]), (1216, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1248, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1376, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (1424, [(11, 12)]), (1456, [(11, 12)]), (1472, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1504, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1600, [(0, 6), (5, 12), (11, 12)]), (1728, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12)]), (3648, [(0, 6), (5, 12), (11, 12)])]
theorem walked : RowMask.check 14411821724679996491 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14411821724679996491) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14411821724679996491 keys moves eq walked)
end DeltaLeaf4x15
