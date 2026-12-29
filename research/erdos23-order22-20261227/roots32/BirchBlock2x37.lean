import Batch009
import Batch010
import Batch024
import Batch025
import Batch035
import Batch044
import Batch052
import Batch053
import Batch061
import Batch066
import Batch076
import Batch077
import Batch084
import Batch085
import Batch090
import Batch098
import Batch099
import Batch104
import Batch169
import Batch170
import Batch176
import Batch182
import Batch186
import Batch198
import Batch199
import Batch201
import Batch204
import Batch237
import Batch238
import Batch249
import Batch257
import Batch258
import Batch262
import Batch268
import Batch269
import Batch277
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x32
def keys : List Nat := [39204691827197674571, 4761571174696842888267, 9483937657566488101963, 18928670623305778529355, 28373403589045068956747, 75597068417741521093707, 80319434900611166307403, 94486534349220101948491, 151154932143655844512843, 160599665109395134940235, 170044398075134425367627, 179489131040873715795019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 109 (v := 39204691827197674571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 1 (v := 4761571174696842888267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 145 (v := 9483937657566488101963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 175 (v := 18928670623305778529355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 146 (v := 28373403589045068956747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 143 (v := 75597068417741521093707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 70 (v := 80319434900611166307403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 162 (v := 94486534349220101948491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 152 (v := 151154932143655844512843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 121 (v := 160599665109395134940235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 149 (v := 170044398075134425367627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 139 (v := 179489131040873715795019) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(11, 12)]), (1344, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 39204691827197674571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39204691827197674571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39204691827197674571 keys moves eq walked)
end BirchLeaf2x32
namespace BirchLeaf2x33
def keys : List Nat := [40357613331804521547, 2401540854766627128395, 4762724096201449735243, 7123907337636272342091, 9485090579071094948939, 11846273820505917555787, 18929823544810385376331, 21291006786245207983179, 28374556510549675803723, 30735739751984498410571, 75598221339246127940683, 77959404580680950547531, 80320587822115773154379, 82681771063550595761227, 94487687270724708795467, 96848870512159531402315, 151156085065160451359819, 160600818030899741787211, 170045550996639032214603, 179490283962378322641995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 174 (v := 40357613331804521547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 111 (v := 2401540854766627128395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 62 (v := 4762724096201449735243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 7 (v := 7123907337636272342091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 8 (v := 9485090579071094948939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 8 (v := 11846273820505917555787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 34 (v := 18929823544810385376331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 156 (v := 21291006786245207983179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 190 (v := 28374556510549675803723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 18 (v := 30735739751984498410571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 182 (v := 75598221339246127940683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 96 (v := 77959404580680950547531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 103 (v := 80320587822115773154379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 21 (v := 82681771063550595761227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 182 (v := 94487687270724708795467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 158 (v := 96848870512159531402315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 24 (v := 151156085065160451359819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 172 (v := 160600818030899741787211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 7 (v := 170045550996639032214603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 177 (v := 179490283962378322641995) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 40357613331804521547 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40357613331804521547) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40357613331804521547 keys moves eq walked)
end BirchLeaf2x33
namespace BirchLeaf2x34
def keys : List Nat := [46122220854838756427, 18935588152333419611211, 75603985946769162175563, 94493451878247743030347, 151161849672683485594699]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 72 (v := 46122220854838756427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 111 (v := 18935588152333419611211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 73 (v := 75603985946769162175563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 52 (v := 94493451878247743030347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 110 (v := 151161849672683485594699) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 46122220854838756427 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46122220854838756427) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46122220854838756427 keys moves eq walked)
end BirchLeaf2x34
namespace BirchLeaf2x35
def keys : List Nat := [47275142359445603403, 2408458383794268210251, 4769641625229090817099, 9492008108098736030795, 14214374590968381244491, 18936741073838026458187, 21297924315272849065035, 23659107556707671671883, 28381474039577316885579, 75605138868273769022539, 77966322109708591629387, 80327505351143414236235, 94494604799752349877323, 96855788041187172484171, 99216971282621995091019, 151163002594188092441675, 155885369077057737655371, 160607735559927382869067, 165330102042797028082763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 104 (v := 47275142359445603403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 172 (v := 2408458383794268210251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 123 (v := 4769641625229090817099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 80 (v := 9492008108098736030795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 54 (v := 14214374590968381244491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 140 (v := 18936741073838026458187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 9 (v := 21297924315272849065035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 12 (v := 23659107556707671671883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 48 (v := 28381474039577316885579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 90 (v := 75605138868273769022539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 135 (v := 77966322109708591629387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 155 (v := 80327505351143414236235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 69 (v := 94494604799752349877323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 182 (v := 96855788041187172484171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 75 (v := 99216971282621995091019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 141 (v := 151163002594188092441675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 118 (v := 155885369077057737655371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 9 (v := 160607735559927382869067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 170 (v := 165330102042797028082763) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 47275142359445603403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47275142359445603403) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 47275142359445603403 keys moves eq walked)
end BirchLeaf2x35
namespace BirchLeaf2x36
def keys : List Nat := [48428063864052450379, 9493161029603342877771, 18937893995342633305163, 28382626961081923732555, 75606291789778375869515, 94495757721256956724299, 151164155515692699288651, 160608888481431989716043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 124 (v := 48428063864052450379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 95 (v := 9493161029603342877771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 157 (v := 18937893995342633305163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 60 (v := 28382626961081923732555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 104 (v := 75606291789778375869515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 82 (v := 94495757721256956724299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 159 (v := 151164155515692699288651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 20 (v := 160608888481431989716043) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 48428063864052450379 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48428063864052450379) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48428063864052450379 keys moves eq walked)
end BirchLeaf2x36
namespace BirchLeaf2x37
def keys : List Nat := [49580985368659297355, 2410764226803481904203, 9494313951107949724747, 11855497192542772331595, 18939046916847240152139, 21300230158282062758987, 28383779882586530579531, 30744963124021353186379, 75607444711282982716491, 77968627952717805323339, 94496910642761563571275, 96858093884196386178123, 151165308437197306135627, 160610041402936596563019]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 147 (v := 49580985368659297355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 3 (v := 2410764226803481904203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 114 (v := 9494313951107949724747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 67 (v := 11855497192542772331595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 174 (v := 18939046916847240152139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 22 (v := 21300230158282062758987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 76 (v := 28383779882586530579531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 48 (v := 30744963124021353186379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 116 (v := 75607444711282982716491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 146 (v := 77968627952717805323339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 91 (v := 94496910642761563571275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 189 (v := 96858093884196386178123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 180 (v := 151165308437197306135627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 36 (v := 160610041402936596563019) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (96, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 49580985368659297355 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49580985368659297355) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49580985368659297355 keys moves eq walked)
end BirchLeaf2x37
