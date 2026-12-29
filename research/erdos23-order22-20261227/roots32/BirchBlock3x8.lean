import Batch001
import Batch002
import Batch003
import Batch013
import Batch014
import Batch019
import Batch020
import Batch026
import Batch029
import Batch040
import Batch047
import Batch048
import Batch054
import Batch057
import Batch058
import Batch061
import Batch071
import Batch072
import Batch079
import Batch081
import Batch082
import Batch085
import Batch094
import Batch095
import Batch100
import Batch101
import Batch102
import Batch104
import Batch110
import Batch111
import Batch112
import Batch121
import Batch122
import Batch136
import Batch142
import Batch163
import Batch164
import Batch171
import Batch178
import Batch195
import Batch196
import Batch199
import Batch230
import Batch231
import Batch240
import Batch246
import Batch254
import Batch255
import Batch258
import Batch264
import Batch265
import Batch266
import Batch269
import Batch275
import Batch276
import Batch278
import Batch281
import Batch282
import Batch283
import Batch293
import Batch294
import Batch302
import Batch303
import Batch308
import Batch310
import Batch317
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf3x4
def keys : List Nat := [1465096223052465227, 1182056716940463768651, 2362648337657875072075, 3543239958375286375499, 4723831579092697678923, 7085014820527520285771, 9446198061962342892619, 10626789682679754196043, 11807381303397165499467, 12987972924114576802891, 18890931027701633320011, 20071522648419044623435, 21252114269136455926859, 22432705889853867230283, 28335663993440923747403, 29516255614158335050827, 30696847234875746354251, 31877438855593157657675, 37780396959180214174795, 40141580200615036781643, 47225129924919504602187, 49586313166354327209035, 75559328822137375884363, 76739920442854787187787, 80281695305007021098059, 94448794753615956739147, 95629386374333368042571, 151117192548051699303499, 152297784168769110606923, 155839559030921344517195, 160561925513790989730891, 161742517134508401034315, 170006658479530280158283, 171187250100247691461707, 179451391445269570585675, 180631983065986981889099, 188896124411008861013067, 198340857376748151440459, 226675056273966022722635, 227855647894683434026059, 231397422756835667936331, 245564522205444603577419, 246745113826162014880843]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 75 (v := 1465096223052465227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch013.checked 169 (v := 1182056716940463768651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 68 (v := 2362648337657875072075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 72 (v := 3543239958375286375499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 142 (v := 4723831579092697678923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 97 (v := 7085014820527520285771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 55 (v := 9446198061962342892619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 150 (v := 10626789682679754196043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 90 (v := 11807381303397165499467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 159 (v := 12987972924114576802891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 58 (v := 18890931027701633320011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 6 (v := 20071522648419044623435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 132 (v := 21252114269136455926859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 93 (v := 22432705889853867230283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 117 (v := 28335663993440923747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 18 (v := 29516255614158335050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 163 (v := 30696847234875746354251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 111 (v := 31877438855593157657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 141 (v := 37780396959180214174795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 122 (v := 40141580200615036781643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 33 (v := 47225129924919504602187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 17 (v := 49586313166354327209035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 6 (v := 75559328822137375884363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 157 (v := 76739920442854787187787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 26 (v := 80281695305007021098059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 108 (v := 94448794753615956739147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 162 (v := 95629386374333368042571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 10 (v := 151117192548051699303499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 71 (v := 152297784168769110606923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 116 (v := 155839559030921344517195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 23 (v := 160561925513790989730891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 124 (v := 161742517134508401034315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 180 (v := 170006658479530280158283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 172 (v := 171187250100247691461707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 147 (v := 179451391445269570585675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 45 (v := 180631983065986981889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 144 (v := 188896124411008861013067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 129 (v := 198340857376748151440459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 111 (v := 226675056273966022722635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch308.checked 140 (v := 227855647894683434026059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 140 (v := 231397422756835667936331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 8 (v := 245564522205444603577419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 190 (v := 246745113826162014880843) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 3), (1, 6), (2, 8), (3, 10), (4, 11), (5, 10), (6, 12), (7, 12), (9, 11), (11, 12)])]
theorem walked : RowMask.check 1465096223052465227 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1465096223052465227) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1465096223052465227 keys moves eq walked)
end BirchLeaf3x4
namespace BirchLeaf3x5
def keys : List Nat := [1753326599204176971, 1182344947316615480395, 2362936568034026783819, 3543528188751438087243, 4724119809468849390667, 7085303050903671997515, 9446486292338494604363, 10627077913055905907787, 11807669533773317211211, 18891219258077785031755, 20071810878795196335179, 21252402499512607638603, 28335952223817075459147, 29516543844534486762571, 30697135465251898065995, 37780685189556365886539, 40141868430991188493387, 47225418155295656313931, 49586601396730478920779, 75559617052513527596107, 76740208673230938899531, 80281983535383172809803, 94449082983992108450891, 95629674604709519754315, 151117480778427851015243, 155839847261297496228939, 160562213744167141442635, 170006946709906431870027, 179451679675645722297419, 188896412641385012724811, 198341145607124303152203, 226675344504342174434379, 231397710987211819648075, 245564810435820755289163]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 125 (v := 1753326599204176971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 21 (v := 1182344947316615480395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 105 (v := 2362936568034026783819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch026.checked 111 (v := 3543528188751438087243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 189 (v := 4724119809468849390667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 132 (v := 7085303050903671997515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 95 (v := 9446486292338494604363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 172 (v := 10627077913055905907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 120 (v := 11807669533773317211211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 96 (v := 18891219258077785031755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 32 (v := 20071810878795196335179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 158 (v := 21252402499512607638603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 151 (v := 28335952223817075459147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch100.checked 35 (v := 29516543844534486762571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 184 (v := 30697135465251898065995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch110.checked 183 (v := 37780685189556365886539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 144 (v := 40141868430991188493387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 61 (v := 47225418155295656313931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 33 (v := 49586601396730478920779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 45 (v := 75559617052513527596107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 188 (v := 76740208673230938899531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 63 (v := 80281983535383172809803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 129 (v := 94449082983992108450891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 176 (v := 95629674604709519754315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 59 (v := 151117480778427851015243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 162 (v := 155839847261297496228939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 62 (v := 160562213744167141442635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 25 (v := 170006946709906431870027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 180 (v := 179451679675645722297419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch281.checked 182 (v := 188896412641385012724811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 155 (v := 198341145607124303152203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 150 (v := 226675344504342174434379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 177 (v := 231397710987211819648075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 28 (v := 245564810435820755289163) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(176, [(11, 12)]), (192, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (224, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (352, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (480, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (576, [(0, 6), (5, 12), (10, 12), (11, 12)]), (608, [(0, 6), (5, 12), (10, 12), (11, 12)]), (704, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (736, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (1344, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2240, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2368, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (2624, [(0, 6), (5, 12), (10, 12), (11, 12)]), (2752, [(0, 6), (5, 12), (8, 12), (9, 12), (10, 12), (11, 12)]), (3392, [(0, 6), (5, 12), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 1753326599204176971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1753326599204176971) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1753326599204176971 keys moves eq walked)
end BirchLeaf3x5
namespace BirchLeaf3x6
def keys : List Nat := [2329787351507600459, 9447062753090798027851, 18891795718830088455243, 28336528684569378882635, 37781261650308669310027, 47225994616047959737419, 75560193513265831019595, 94449659444744411874379, 151118057239180154438731, 160562790204919444866123, 170007523170658735293515, 179452256136398025720907, 188896989102137316148299, 198341722067876606575691, 226675920965094477857867, 245565386896573058712651]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 190 (v := 2329787351507600459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 152 (v := 9447062753090798027851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 138 (v := 18891795718830088455243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 3 (v := 28336528684569378882635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 43 (v := 37781261650308669310027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 97 (v := 47225994616047959737419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 93 (v := 75560193513265831019595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 152 (v := 94449659444744411874379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 122 (v := 151118057239180154438731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 116 (v := 160562790204919444866123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 67 (v := 170007523170658735293515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 30 (v := 179452256136398025720907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 40 (v := 188896989102137316148299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch293.checked 189 (v := 198341722067876606575691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 6 (v := 226675920965094477857867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 51 (v := 245565386896573058712651) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 2329787351507600459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2329787351507600459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2329787351507600459 keys moves eq walked)
end BirchLeaf3x6
namespace BirchLeaf3x7
def keys : List Nat := [3482708856114447435, 2364665950290937054283, 9448215674595404874827, 11809398916030227481675, 18892948640334695302219, 21254131881769517909067, 28337681606073985729611, 30698864847508808336459, 37782414571813276157003, 40143597813248098763851, 47227147537552566584395, 49588330778987389191243, 75561346434770437866571, 94450812366249018721355, 151119210160684761285707, 160563943126424051713099, 170008676092163342140491, 179453409057902632567883, 188898142023641922995275, 198342874989381213422667, 226677073886599084704843, 245566539818077665559627]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 108 (v := 3482708856114447435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 28 (v := 2364665950290937054283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 59 (v := 9448215674595404874827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 29 (v := 11809398916030227481675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 20 (v := 18892948640334695302219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 27 (v := 21254131881769517909067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 86 (v := 28337681606073985729611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 59 (v := 30698864847508808336459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch111.checked 129 (v := 37782414571813276157003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 18 (v := 40143597813248098763851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch136.checked 165 (v := 47227147537552566584395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 89 (v := 49588330778987389191243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 187 (v := 75561346434770437866571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 5 (v := 94450812366249018721355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 34 (v := 151119210160684761285707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 19 (v := 160563943126424051713099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 140 (v := 170008676092163342140491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 110 (v := 179453409057902632567883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch282.checked 122 (v := 188898142023641922995275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 62 (v := 198342874989381213422667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 99 (v := 226677073886599084704843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 95 (v := 245566539818077665559627) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 3482708856114447435 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3482708856114447435) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3482708856114447435 keys moves eq walked)
end BirchLeaf3x7
namespace BirchLeaf3x8
def keys : List Nat := [4635630360721294411, 9449368596100011721803, 18894101561839302149195, 37783567493317883003979, 75562499356275044713547, 94451965287753625568331, 151120363082189368132683, 170009829013667948987467, 188899294945146529842251, 226678226808103691551819, 245567692739582272406603]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 16 (v := 4635630360721294411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 135 (v := 9449368596100011721803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 99 (v := 18894101561839302149195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 20 (v := 37783567493317883003979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 77 (v := 75562499356275044713547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 44 (v := 94451965287753625568331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 131 (v := 151120363082189368132683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 26 (v := 170009829013667948987467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 8 (v := 188899294945146529842251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 180 (v := 226678226808103691551819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 133 (v := 245567692739582272406603) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (640, [(11, 12)])]
theorem walked : RowMask.check 4635630360721294411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4635630360721294411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4635630360721294411 keys moves eq walked)
end BirchLeaf3x8
