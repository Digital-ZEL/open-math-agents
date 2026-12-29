import Batch009
import Batch012
import Batch017
import Batch018
import Batch024
import Batch025
import Batch028
import Batch034
import Batch039
import Batch043
import Batch046
import Batch052
import Batch054
import Batch056
import Batch060
import Batch062
import Batch065
import Batch067
import Batch069
import Batch070
import Batch076
import Batch080
import Batch084
import Batch086
import Batch089
import Batch091
import Batch093
import Batch098
import Batch101
import Batch103
import Batch105
import Batch107
import Batch108
import Batch109
import Batch116
import Batch117
import Batch119
import Batch130
import Batch139
import Batch140
import Batch141
import Batch169
import Batch171
import Batch173
import Batch176
import Batch177
import Batch182
import Batch184
import Batch185
import Batch186
import Batch189
import Batch190
import Batch191
import Batch192
import Batch215
import Batch216
import Batch219
import Batch222
import Batch223
import Batch237
import Batch244
import Batch249
import Batch252
import Batch257
import Batch260
import Batch262
import Batch263
import Batch268
import Batch271
import Batch273
import Batch277
import Batch279
import Batch280
import Batch286
import Batch291
import Batch295
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberLeaf4x35
def keys : List Nat := [37479118004761855051, 1218070738722173158475, 2398662359439584461899, 4759845600874407068747, 9482212083744052282443, 14204578566613697496139, 18926945049483342709835, 23649311532352987923531, 28371678015222633137227, 33094044498092278350923, 37816410980961923564619, 42538777463831568778315, 47261143946701213992011, 75595342843919085274187, 76775934464636496577611, 77956526085353907881035, 80317709326788730487883, 85040075809658375701579, 113374274706876246983755, 118096641189745892197451, 122819007672615537411147, 151153206569833408693323, 153514389811268231300171, 155875573052703053907019, 160597939535572699120715, 165320306018442344334411, 170042672501311989548107, 174765038984181634761803, 179487405467051279975499, 184209771949920925189195, 188932138432790570402891, 193654504915660215616587, 198376871398529860830283]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 33 (v := 37479118004761855051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 36 (v := 1218070738722173158475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 16 (v := 2398662359439584461899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 126 (v := 4759845600874407068747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 94 (v := 9482212083744052282443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 166 (v := 14204578566613697496139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 119 (v := 18926945049483342709835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 103 (v := 23649311532352987923531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 102 (v := 28371678015222633137227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 23 (v := 33094044498092278350923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 184 (v := 37816410980961923564619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 115 (v := 42538777463831568778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 191 (v := 47261143946701213992011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 90 (v := 75595342843919085274187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 151 (v := 76775934464636496577611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 48 (v := 77956526085353907881035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 26 (v := 80317709326788730487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 105 (v := 85040075809658375701579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 17 (v := 113374274706876246983755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 157 (v := 118096641189745892197451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 105 (v := 122819007672615537411147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 78 (v := 151153206569833408693323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 8 (v := 153514389811268231300171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 31 (v := 155875573052703053907019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 74 (v := 160597939535572699120715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 132 (v := 165320306018442344334411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 94 (v := 170042672501311989548107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 116 (v := 174765038984181634761803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 100 (v := 179487405467051279975499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch280.checked 61 (v := 184209771949920925189195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 0 (v := 188932138432790570402891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 118 (v := 193654504915660215616587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 46 (v := 198376871398529860830283) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (96, [(4, 5), (11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (160, [(4, 5), (11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (224, [(4, 5), (11, 12)]), (240, [(11, 12)]), (272, [(11, 12)]), (288, [(4, 5), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(4, 5), (11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (416, [(4, 5), (11, 12)]), (432, [(11, 12)]), (464, [(11, 12)]), (480, [(4, 5), (11, 12)]), (496, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1120, [(4, 5), (11, 12)]), (1136, [(11, 12)]), (1168, [(11, 12)]), (1184, [(4, 5), (11, 12)]), (1200, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(11, 12)]), (1248, [(4, 5), (11, 12)]), (1264, [(11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2144, [(4, 5), (11, 12)]), (2208, [(4, 5), (11, 12)]), (2272, [(4, 5), (11, 12)]), (2336, [(4, 5), (11, 12)]), (2400, [(4, 5), (11, 12)]), (2464, [(4, 5), (11, 12)]), (2528, [(4, 5), (11, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37479118004761855051 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37479118004761855051) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37479118004761855051 keys moves eq walked)
end EmberLeaf4x35
namespace EmberLeaf4x36
def keys : List Nat := [37767348380913566795, 628063158739619218507, 1218358969098324870219, 1808654779457030521931, 2398950589815736173643, 2989246400174441825355, 3579542210533147477067, 4760133831250558780491, 5940725451967970083915, 7121317072685381387339, 8301908693402792690763, 9482500314120203994187, 10072796124478909645899, 10663091934837615297611, 11843683555555026601035, 13024275176272437904459, 14204866796989849207883, 15385458417707260511307, 16566050038424671814731, 17746641659142083118155, 18927233279859494421579, 20107824900576905725003, 21288416521294317028427, 22469008142011728331851, 23649599762729139635275, 24830191383446550938699, 26010783004163962242123, 27191374624881373545547, 28371966245598784848971, 29552557866316196152395, 30733149487033607455819, 31913741107751018759243, 33094332728468430062667, 34274924349185841366091, 35455515969903252669515, 36636107590620663972939, 37816699211338075276363, 38406995021696780928075, 42539065694207720490059, 47261432177077365703755, 47851727987436071355467, 75595631074295236985931, 76185926884653942637643, 76776222695012648289355, 77956814315730059592779, 78547110126088765244491, 79137405936447470896203, 80317997557164882199627, 81498589177882293503051, 82679180798599704806475, 83859772419317116109899, 85040364040034527413323, 85630659850393233065035, 86220955660751938716747, 87401547281469350020171, 88582138902186761323595, 113374562937252398695499, 113964858747611104347211, 118096929420122043909195, 122819295902991689122891, 123409591713350394774603, 151153494800209560405067, 153514678041644383011915, 155875861283079205618763, 158237044524514028225611, 160598227765948850832459, 162959411007383673439307, 165320594248818496046155, 167681777490253318653003, 170042960731688141259851, 172404143973122963866699, 179487693697427431687243, 181848876938862254294091, 188932426663166722114635, 193654793146036367328331, 198377159628906012542027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 56 (v := 37767348380913566795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch012.checked 186 (v := 628063158739619218507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 58 (v := 1218358969098324870219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch018.checked 58 (v := 1808654779457030521931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 39 (v := 2398950589815736173643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 167 (v := 2989246400174441825355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 71 (v := 3579542210533147477067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 148 (v := 4760133831250558780491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 41 (v := 5940725451967970083915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 150 (v := 7121317072685381387339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 49 (v := 8301908693402792690763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 113 (v := 9482500314120203994187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch054.checked 83 (v := 10072796124478909645899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 94 (v := 10663091934837615297611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 159 (v := 11843683555555026601035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch062.checked 151 (v := 13024275176272437904459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 180 (v := 14204866796989849207883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch067.checked 107 (v := 15385458417707260511307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 118 (v := 16566050038424671814731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch070.checked 87 (v := 17746641659142083118155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 137 (v := 18927233279859494421579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 139 (v := 20107824900576905725003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 130 (v := 21288416521294317028427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 34 (v := 22469008142011728331851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 119 (v := 23649599762729139635275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch091.checked 89 (v := 24830191383446550938699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 56 (v := 26010783004163962242123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 154 (v := 27191374624881373545547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 118 (v := 28371966245598784848971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 31 (v := 29552557866316196152395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 189 (v := 30733149487033607455819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch105.checked 30 (v := 31913741107751018759243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 31 (v := 33094332728468430062667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch108.checked 29 (v := 34274924349185841366091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 75 (v := 35455515969903252669515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch109.checked 157 (v := 36636107590620663972939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 13 (v := 37816699211338075276363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch119.checked 123 (v := 38406995021696780928075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 134 (v := 42539065694207720490059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 13 (v := 47261432177077365703755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 36 (v := 47851727987436071355467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 101 (v := 75595631074295236985931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 96 (v := 76185926884653942637643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 161 (v := 76776222695012648289355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 52 (v := 77956814315730059592779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 174 (v := 78547110126088765244491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 45 (v := 79137405936447470896203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 36 (v := 80317997557164882199627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 103 (v := 81498589177882293503051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 190 (v := 82679180798599704806475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 94 (v := 83859772419317116109899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 113 (v := 85040364040034527413323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 111 (v := 85630659850393233065035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch191.checked 63 (v := 86220955660751938716747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 54 (v := 87401547281469350020171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 117 (v := 88582138902186761323595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 26 (v := 113374562937252398695499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 99 (v := 113964858747611104347211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 165 (v := 118096929420122043909195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 110 (v := 122819295902991689122891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch223.checked 38 (v := 123409591713350394774603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 100 (v := 151153494800209560405067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 30 (v := 153514678041644383011915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 52 (v := 155875861283079205618763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 85 (v := 158237044524514028225611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 89 (v := 160598227765948850832459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 116 (v := 162959411007383673439307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 143 (v := 165320594248818496046155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 176 (v := 167681777490253318653003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 111 (v := 170042960731688141259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 90 (v := 172404143973122963866699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 111 (v := 179487693697427431687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch279.checked 41 (v := 181848876938862254294091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 21 (v := 188932426663166722114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 137 (v := 193654793146036367328331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 58 (v := 198377159628906012542027) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(56, [(11, 12)]), (152, [(11, 12)]), (168, [(4, 5), (11, 12)]), (184, [(11, 12)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1048, [(0, 3), (1, 11), (2, 12), (4, 6), (5, 8), (7, 10), (8, 11), (9, 12), (10, 11)]), (1080, [(11, 12)]), (1176, [(11, 12)]), (1192, [(4, 5), (11, 12)]), (1208, [(11, 12)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1248, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)]), (2368, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2400, [(0, 8), (1, 3), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (8, 11), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2528, [(0, 8), (2, 3), (3, 12), (4, 9), (5, 10), (7, 8), (9, 11), (10, 12)]), (2752, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 12), (11, 12)])]
theorem walked : RowMask.check 37767348380913566795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 37767348380913566795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 37767348380913566795 keys moves eq walked)
end EmberLeaf4x36
