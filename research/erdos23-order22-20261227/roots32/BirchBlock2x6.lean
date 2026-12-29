import Batch001
import Batch002
import Batch014
import Batch019
import Batch029
import Batch030
import Batch037
import Batch040
import Batch047
import Batch057
import Batch063
import Batch068
import Batch071
import Batch079
import Batch081
import Batch086
import Batch092
import Batch094
import Batch095
import Batch101
import Batch102
import Batch162
import Batch163
import Batch174
import Batch177
import Batch178
import Batch185
import Batch195
import Batch201
import Batch202
import Batch205
import Batch229
import Batch230
import Batch242
import Batch246
import Batch253
import Batch254
import Batch259
import Batch261
import Batch264
import Batch265
import Batch270
import Batch272
import Batch275
import Batch276
import Batch278
import Batch302
import Batch303
import Batch309
import Batch310
import Batch316
import Batch317
import Batch319
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x3
def keys : List Nat := [1158282175171724363, 2362341523609994331211, 4723524765044816938059, 9445891247914462151755, 14168257730784107365451, 18890624213653752579147, 23612990696523397792843, 28335357179393043006539, 75559022008089495143499, 80281388490959140357195, 94448487939568075998283, 99170854422437721211979, 151116885734003818562635, 155839252216873463776331, 160561618699743108990027, 165283985182612754203723, 170006351665482399417419, 174728718148352044631115, 179451084631221689844811, 226674749459918141981771, 231397115942787787195467, 245564215391396722836555, 250286581874266368050251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 11 (v := 1158282175171724363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 8 (v := 2362341523609994331211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 81 (v := 4723524765044816938059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 3 (v := 9445891247914462151755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 71 (v := 14168257730784107365451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 7 (v := 18890624213653752579147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 131 (v := 23612990696523397792843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 72 (v := 28335357179393043006539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch162.checked 147 (v := 75559022008089495143499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 175 (v := 80281388490959140357195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 84 (v := 94448487939568075998283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 73 (v := 99170854422437721211979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch229.checked 138 (v := 151116885734003818562635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 55 (v := 155839252216873463776331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch253.checked 163 (v := 160561618699743108990027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 120 (v := 165283985182612754203723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch264.checked 129 (v := 170006351665482399417419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 55 (v := 174728718148352044631115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 102 (v := 179451084631221689844811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 61 (v := 226674749459918141981771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 100 (v := 231397115942787787195467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch316.checked 177 (v := 245564215391396722836555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 98 (v := 250286581874266368050251) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1056, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3904, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 1158282175171724363 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1158282175171724363) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1158282175171724363 keys moves eq walked)
end BirchLeaf2x3
namespace BirchLeaf2x4
def keys : List Nat := [1734742927475147851, 2362917984362297754699, 4724101225797120361547, 7085284467231942968395, 9446467708666765575243, 11807650950101588182091, 14168834191536410788939, 16530017432971233395787, 18891200674406056002635, 21252383915840878609483, 23613567157275701216331, 25974750398710523823179, 28335933640145346430027, 30697116881580169036875, 75559598468841798566987, 77920781710276621173835, 80281964951711443780683, 82643148193146266387531, 94449064400320379421771, 96810247641755202028619, 99171430883190024635467, 101532614124624847242315, 151117462194756121986123, 155839828677625767199819, 160562195160495412413515, 165284561643365057627211, 170006928126234702840907, 174729294609104348054603, 179451661091973993268299, 226675325920670445405259, 231397692403540090618955, 245564791852149026260043, 250287158335018671473739]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 98 (v := 1734742927475147851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 86 (v := 2362917984362297754699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch029.checked 163 (v := 4724101225797120361547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 113 (v := 7085284467231942968395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 73 (v := 9446467708666765575243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 104 (v := 11807650950101588182091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch063.checked 125 (v := 14168834191536410788939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 39 (v := 16530017432971233395787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 74 (v := 18891200674406056002635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 143 (v := 21252383915840878609483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 186 (v := 23613567157275701216331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 10 (v := 25974750398710523823179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 132 (v := 28335933640145346430027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 173 (v := 30697116881580169036875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 25 (v := 75559598468841798566987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 131 (v := 77920781710276621173835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 44 (v := 80281964951711443780683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 17 (v := 82643148193146266387531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 121 (v := 94449064400320379421771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 4 (v := 96810247641755202028619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 102 (v := 99171430883190024635467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 33 (v := 101532614124624847242315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 32 (v := 151117462194756121986123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch246.checked 136 (v := 155839828677625767199819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 40 (v := 160562195160495412413515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch261.checked 174 (v := 165284561643365057627211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 3 (v := 170006928126234702840907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 109 (v := 174729294609104348054603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch275.checked 161 (v := 179451661091973993268299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 130 (v := 226675325920670445405259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch310.checked 158 (v := 231397692403540090618955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 20 (v := 245564791852149026260043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 126 (v := 250287158335018671473739) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (112, [(11, 12)]), (144, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (176, [(11, 12)]), (208, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (240, [(11, 12)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(11, 12)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (368, [(11, 12)]), (400, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3904, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 1734742927475147851 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1734742927475147851) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 1734742927475147851 keys moves eq walked)
end BirchLeaf2x4
namespace BirchLeaf2x5
def keys : List Nat := [2311203679778571339, 4724677686549423785035, 9447044169419068998731, 18891777135158359426123, 28336510100897649853515, 75560174929594101990475, 94449640861072682845259, 151118038655508425409611, 160562771621247715837003, 170007504586987006264395, 179452237552726296691787, 226675902381422748828747, 245565368312901329683531]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch001.checked 161 (v := 2311203679778571339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 29 (v := 4724677686549423785035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 125 (v := 9447044169419068998731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 114 (v := 18891777135158359426123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch094.checked 177 (v := 28336510100897649853515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 72 (v := 75560174929594101990475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 143 (v := 94449640861072682845259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 93 (v := 151118038655508425409611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 89 (v := 160562771621247715837003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 43 (v := 170007504586987006264395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 12 (v := 179452237552726296691787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch302.checked 177 (v := 226675902381422748828747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 42 (v := 245565368312901329683531) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(11, 12)]), (1088, [(11, 12)]), (1344, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 2311203679778571339 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2311203679778571339) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2311203679778571339 keys moves eq walked)
end BirchLeaf2x5
namespace BirchLeaf2x6
def keys : List Nat := [2887664432081994827, 1183479285149493298251, 2364070905866904601675, 4725254147301727208523, 5905845768019138511947, 7086437388736549815371, 9447620630171372422219, 11808803871606195029067, 18892353595910662849611, 20072945216628074153035, 21253536837345485456459, 28337086561649953277003, 30698269803084775883851, 75560751390346405413963, 77921934631781228020811, 80283117873216050627659, 82644301114650873234507, 94450217321824986268747, 96811400563259808875595, 151118615116260728833099, 153479798357695551439947, 160563348082000019260491, 162924531323434841867339, 170008081047739309687883, 172369264289174132294731, 179452814013478600115275, 181813997254913422722123, 226676478842175052252235, 229037662083609874859083, 245565944773653633107019, 247927128015088455713867]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 28 (v := 2887664432081994827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch014.checked 63 (v := 1183479285149493298251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch019.checked 140 (v := 2364070905866904601675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 80 (v := 4725254147301727208523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch037.checked 95 (v := 5905845768019138511947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch040.checked 164 (v := 7086437388736549815371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch047.checked 179 (v := 9447620630171372422219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch057.checked 151 (v := 11808803871606195029067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 154 (v := 18892353595910662849611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch079.checked 50 (v := 20072945216628074153035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 172 (v := 21253536837345485456459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 27 (v := 28337086561649953277003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 17 (v := 30698269803084775883851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 119 (v := 75560751390346405413963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 147 (v := 77921934631781228020811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 97 (v := 80283117873216050627659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 31 (v := 82644301114650873234507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 167 (v := 94450217321824986268747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 12 (v := 96811400563259808875595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch230.checked 151 (v := 151118615116260728833099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 59 (v := 153479798357695551439947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 142 (v := 160563348082000019260491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 127 (v := 162924531323434841867339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 83 (v := 170008081047739309687883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 136 (v := 172369264289174132294731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 53 (v := 179452814013478600115275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch278.checked 169 (v := 181813997254913422722123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 31 (v := 226676478842175052252235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 68 (v := 229037662083609874859083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 65 (v := 245565944773653633107019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 34 (v := 247927128015088455713867) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (144, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (400, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 2887664432081994827 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 2887664432081994827) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 2887664432081994827 keys moves eq walked)
end BirchLeaf2x6
