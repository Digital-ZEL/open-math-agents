import Batch004
import Batch005
import Batch012
import Batch015
import Batch021
import Batch027
import Batch032
import Batch036
import Batch038
import Batch042
import Batch049
import Batch050
import Batch055
import Batch059
import Batch062
import Batch064
import Batch067
import Batch068
import Batch074
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch113
import Batch114
import Batch120
import Batch123
import Batch125
import Batch128
import Batch132
import Batch133
import Batch137
import Batch138
import Batch141
import Batch142
import Batch143
import Batch145
import Batch146
import Batch147
import Batch165
import Batch166
import Batch171
import Batch175
import Batch180
import Batch183
import Batch185
import Batch197
import Batch201
import Batch203
import Batch205
import Batch213
import Batch217
import Batch218
import Batch219
import Batch220
import Batch233
import Batch240
import Batch243
import Batch247
import Batch250
import Batch255
import Batch256
import Batch258
import Batch260
import Batch262
import Batch263
import Batch284
import Batch287
import Batch288
import Batch291
import Batch292
import Batch294
import Batch295
import Batch296
import Batch297
import Batch305
import Batch309
import Batch311
import Batch324
import Batch325
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf4x15
def keys : List Nat := [10669749626355254347, 1191261370343766557771, 2371852991061177861195, 3552444611778589164619, 4733036232496000468043, 5913627853213411771467, 7094219473930823074891, 9455402715365645681739, 10635994336083056985163, 11816585956800468288587, 12997177577517879592011, 14177769198235290895435, 15358360818952702198859, 16538952439670113502283, 18900135681104936109131, 21261318922539758715979, 23622502163974581322827, 25983685405409403929675, 28344868646844226536523, 30706051888279049143371, 37789601612583516963915, 38970193233300928267339, 40150784854018339570763, 41331376474735750874187, 42511968095453162177611, 43692559716170573481035, 44873151336887984784459, 47234334578322807391307, 48414926199040218694731, 49595517819757629998155, 51956701061192452605003, 53137292681909863908427, 54317884302627275211851, 75568533475540678673483, 77929716716975501280331, 80290899958410323887179, 82652083199845146494027, 94457999407019259528267, 96819182648454082135115, 99180365889888904741963, 101541549131323727348811, 113347465338497840383051, 115708648579932662989899, 118069831821367485596747, 120431015062802308203595, 151126397201455002092619, 152306988822172413396043, 155848763684324647306315, 157029355305042058609739, 160571130167194292520011, 161751721787911703823435, 165293496650063937733707, 166474088270781349037131, 188905329064412163802187, 190085920685129575105611, 193627695547281809015883, 194808287167999220319307, 198350062030151454229579, 199530653650868865533003, 203072428513021099443275, 226684260927369325511755, 231406627410238970725451, 264463192790326487221323, 269185559273196132435019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 191 (v := 10669749626355254347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 130 (v := 1191261370343766557771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 144 (v := 2371852991061177861195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 90 (v := 3552444611778589164619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 43 (v := 4733036232496000468043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 59 (v := 5913627853213411771467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 32 (v := 7094219473930823074891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 148 (v := 9455402715365645681739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 135 (v := 10635994336083056985163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 27 (v := 11816585956800468288587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 60 (v := 12997177577517879592011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 146 (v := 14177769198235290895435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 35 (v := 15358360818952702198859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 169 (v := 16538952439670113502283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 31 (v := 18900135681104936109131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 71 (v := 21261318922539758715979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 78 (v := 23622502163974581322827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 148 (v := 25983685405409403929675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 90 (v := 28344868646844226536523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 168 (v := 30706051888279049143371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 149 (v := 37789601612583516963915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 77 (v := 38970193233300928267339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 14 (v := 40150784854018339570763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 142 (v := 41331376474735750874187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 138 (v := 42511968095453162177611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 35 (v := 43692559716170573481035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 158 (v := 44873151336887984784459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch137.checked 170 (v := 47234334578322807391307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 83 (v := 48414926199040218694731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch142.checked 182 (v := 49595517819757629998155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 115 (v := 51956701061192452605003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 129 (v := 53137292681909863908427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 58 (v := 54317884302627275211851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 187 (v := 75568533475540678673483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 99 (v := 77929716716975501280331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 10 (v := 80290899958410323887179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 99 (v := 82652083199845146494027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 24 (v := 94457999407019259528267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 88 (v := 96819182648454082135115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 70 (v := 99180365889888904741963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 63 (v := 101541549131323727348811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 75 (v := 113347465338497840383051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 18 (v := 115708648579932662989899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch218.checked 184 (v := 118069831821367485596747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 113 (v := 120431015062802308203595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 97 (v := 151126397201455002092619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 162 (v := 152306988822172413396043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 174 (v := 155848763684324647306315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch250.checked 94 (v := 157029355305042058609739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 144 (v := 160571130167194292520011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 153 (v := 161751721787911703823435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 49 (v := 165293496650063937733707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 28 (v := 166474088270781349037131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 127 (v := 188905329064412163802187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 140 (v := 190085920685129575105611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 40 (v := 193627695547281809015883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch292.checked 37 (v := 194808287167999220319307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 150 (v := 198350062030151454229579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 151 (v := 199530653650868865533003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 24 (v := 203072428513021099443275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 88 (v := 226684260927369325511755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 150 (v := 231406627410238970725451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 50 (v := 264463192790326487221323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 190 (v := 269185559273196132435019) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(8, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (24, [(11, 12)]), (40, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (56, [(11, 12)]), (72, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (296, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (328, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (360, [(11, 12)]), (448, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (480, [(0, 8), (2, 4), (3, 12), (4, 9), (5, 11), (6, 8), (7, 8), (10, 12)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1032, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1064, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1096, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1128, [(11, 12)]), (1288, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1320, [(11, 12)]), (1352, [(1, 3), (2, 3), (4, 5), (6, 7), (7, 9), (8, 11), (9, 12), (10, 12)]), (1384, [(11, 12)]), (2768, [(0, 12), (1, 4), (2, 7), (3, 9), (4, 6), (5, 11), (6, 10), (7, 8), (8, 12), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 10669749626355254347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10669749626355254347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10669749626355254347 keys moves eq walked)
end BirchLeaf4x15
namespace BirchLeaf4x16
def keys : List Nat := [11822671130962101323, 602118481489667753035, 1192414291848373404747, 2373005912565784708171, 4734189154000607315019, 5324484964359312966731, 5914780774718018618443, 7095372395435429921867, 9456555636870252528715, 10637147257587663832139, 11817738878305075135563, 14178922119739897742411, 15359513740457309045835, 16540105361174720349259, 18901288602609542956107, 21262471844044365562955, 28346021568348833383499, 30707204809783655990347, 37790754534088123810891, 38971346154805535114315, 40151937775522946417739, 42513121016957769024587, 43693712637675180328011, 44874304258392591631435, 47235487499827414238283, 48416079120544825541707, 49596670741262236845131, 51957853982697059451979, 54319037224131882058827, 75569686397045285520459, 76159982207403991172171, 77930869638480108127307, 80292052879914930734155, 80882348690273636385867, 82653236121349753341003, 94459152328523866375243, 96820335569958688982091, 113348618260002447230027, 115709801501437269836875, 118070984742872092443723, 120432167984306915050571, 151127550122959608939595, 152308141743677020243019, 153488733364394431546443, 160572283088698899366987, 161752874709416310670411, 162933466330133721973835, 188906481985916770649163, 190087073606634181952587, 191267665227351593256011, 198351214951656061076555, 199531806572373472379979, 200712398193090883683403, 226685413848873932358731, 229046597090308754965579, 264464345711831094068299, 266825528953265916675147]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 70 (v := 11822671130962101323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 98 (v := 602118481489667753035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 162 (v := 1192414291848373404747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 176 (v := 2373005912565784708171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 96 (v := 4734189154000607315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 101 (v := 5324484964359312966731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch038.checked 85 (v := 5914780774718018618443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 60 (v := 7095372395435429921867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch050.checked 18 (v := 9456555636870252528715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch055.checked 151 (v := 10637147257587663832139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 56 (v := 11817738878305075135563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 164 (v := 14178922119739897742411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 46 (v := 15359513740457309045835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 183 (v := 16540105361174720349259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 78 (v := 18901288602609542956107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 94 (v := 21262471844044365562955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 128 (v := 28346021568348833383499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 183 (v := 30707204809783655990347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch114.checked 20 (v := 37790754534088123810891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 88 (v := 38971346154805535114315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 33 (v := 40151937775522946417739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch128.checked 184 (v := 42513121016957769024587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch132.checked 43 (v := 43693712637675180328011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch133.checked 172 (v := 44874304258392591631435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch138.checked 23 (v := 47235487499827414238283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 89 (v := 48416079120544825541707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 5 (v := 49596670741262236845131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch145.checked 125 (v := 51957853982697059451979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch147.checked 64 (v := 54319037224131882058827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 51 (v := 75569686397045285520459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 65 (v := 76159982207403991172171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 110 (v := 77930869638480108127307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 54 (v := 80292052879914930734155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 34 (v := 80882348690273636385867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 109 (v := 82653236121349753341003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 58 (v := 94459152328523866375243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 96 (v := 96820335569958688982091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch213.checked 117 (v := 113348618260002447230027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 22 (v := 115709801501437269836875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 16 (v := 118070984742872092443723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 115 (v := 120432167984306915050571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 164 (v := 151127550122959608939595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch240.checked 173 (v := 152308141743677020243019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 30 (v := 153488733364394431546443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 10 (v := 160572283088698899366987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 159 (v := 161752874709416310670411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 15 (v := 162933466330133721973835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 183 (v := 188906481985916770649163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 146 (v := 190087073606634181952587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 133 (v := 191267665227351593256011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch294.checked 191 (v := 198351214951656061076555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 155 (v := 199531806572373472379979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch296.checked 68 (v := 200712398193090883683403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 142 (v := 226685413848873932358731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 129 (v := 229046597090308754965579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch324.checked 85 (v := 264464345711831094068299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch325.checked 27 (v := 266825528953265916675147) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(24, [(11, 12)]), (40, [(11, 12)]), (48, [(3, 4), (7, 8), (9, 10), (11, 12)]), (56, [(11, 12)]), (88, [(11, 12)]), (104, [(11, 12)]), (112, [(3, 4), (7, 8), (9, 10), (11, 12)]), (120, [(11, 12)]), (176, [(3, 4), (7, 8), (9, 10), (11, 12)]), (240, [(3, 4), (7, 8), (9, 10), (11, 12)]), (264, [(0, 3), (1, 9), (2, 3), (3, 11), (4, 7), (5, 12), (6, 11), (7, 8), (8, 9), (10, 12)]), (296, [(11, 12)]), (320, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (328, [(0, 3), (1, 9), (2, 3), (3, 11), (4, 7), (5, 12), (6, 11), (7, 8), (8, 9), (10, 12)]), (352, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (360, [(11, 12)]), (448, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (480, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (560, [(3, 4), (7, 8), (9, 10), (11, 12)]), (624, [(3, 4), (7, 8), (9, 10), (11, 12)]), (688, [(3, 4), (7, 8), (9, 10), (11, 12)]), (720, [(3, 4), (7, 8), (9, 10), (11, 12)]), (752, [(3, 4), (7, 8), (9, 10), (11, 12)]), (1064, [(11, 12)]), (1128, [(11, 12)]), (1288, [(0, 3), (1, 9), (2, 3), (3, 11), (4, 7), (5, 12), (6, 11), (7, 8), (8, 9), (10, 12)]), (1320, [(11, 12)]), (1344, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (1352, [(11, 12)]), (1376, [(0, 8), (2, 4), (3, 11), (4, 9), (5, 12), (6, 8), (7, 8), (8, 9), (9, 11), (10, 12)]), (1384, [(11, 12)]), (2096, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2224, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2608, [(3, 4), (7, 8), (9, 10), (11, 12)]), (2736, [(3, 4), (7, 8), (9, 10), (11, 12)])]
theorem walked : RowMask.check 11822671130962101323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 11822671130962101323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 11822671130962101323 keys moves eq walked)
end BirchLeaf4x16
