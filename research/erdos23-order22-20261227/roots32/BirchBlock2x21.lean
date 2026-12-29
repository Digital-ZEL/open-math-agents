import Batch004
import Batch005
import Batch015
import Batch021
import Batch031
import Batch032
import Batch042
import Batch049
import Batch059
import Batch064
import Batch068
import Batch073
import Batch074
import Batch080
import Batch083
import Batch088
import Batch092
import Batch096
import Batch102
import Batch165
import Batch166
import Batch175
import Batch179
import Batch180
import Batch185
import Batch197
import Batch201
import Batch203
import Batch205
import Batch233
import Batch243
import Batch247
import Batch251
import Batch255
import Batch259
import Batch262
import Batch263
import Batch305
import Batch309
import Batch311
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x19
def keys : List Nat := [9805193459723076683, 1190396814177134380107, 2370988434894545683531, 4732171676329368290379, 7093354917764190897227, 9454538159199013504075, 11815721400633836110923, 14176904642068658717771, 16538087883503481324619, 18899271124938303931467, 20079862745655715234891, 21260454366373126538315, 23621637607807949145163, 25982820849242771752011, 28344004090677594358859, 30705187332112416965707, 75567668919374046495819, 77928852160808869102667, 80290035402243691709515, 82651218643678514316363, 94457134850852627350603, 96818318092287449957451, 99179501333722272564299, 101540684575157095171147, 151125532645288369914955, 153486715886723192521803, 155847899128158015128651, 158209082369592837735499, 160570265611027660342347, 162931448852462482949195, 165292632093897305556043, 167653815335332128162891, 226683396371202693334091, 229044579612637515940939, 231405762854072338547787, 233766946095507161154635]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 133 (v := 9805193459723076683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 107 (v := 1190396814177134380107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 88 (v := 2370988434894545683531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 185 (v := 4732171676329368290379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 16 (v := 7093354917764190897227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 102 (v := 9454538159199013504075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 8 (v := 11815721400633836110923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 118 (v := 14176904642068658717771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 161 (v := 16538087883503481324619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 185 (v := 18899271124938303931467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 3 (v := 20079862745655715234891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 36 (v := 21260454366373126538315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 49 (v := 23621637607807949145163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 142 (v := 25982820849242771752011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 62 (v := 28344004090677594358859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 159 (v := 30705187332112416965707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 139 (v := 75567668919374046495819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 82 (v := 77928852160808869102667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 159 (v := 80290035402243691709515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 96 (v := 82651218643678514316363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 0 (v := 94457134850852627350603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 86 (v := 96818318092287449957451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 52 (v := 99179501333722272564299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 61 (v := 101540684575157095171147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 40 (v := 151125532645288369914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 6 (v := 153486715886723192521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 124 (v := 155847899128158015128651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 152 (v := 158209082369592837735499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 99 (v := 160570265611027660342347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch259.checked 188 (v := 162931448852462482949195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 23 (v := 165292632093897305556043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 132 (v := 167653815335332128162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 40 (v := 226683396371202693334091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 124 (v := 229044579612637515940939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 108 (v := 231405762854072338547787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 71 (v := 233766946095507161154635) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (144, [(11, 12)]), (176, [(11, 12)]), (208, [(11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (400, [(11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 9805193459723076683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9805193459723076683) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 9805193459723076683 keys moves eq walked)
end BirchLeaf2x19
namespace BirchLeaf2x20
def keys : List Nat := [10381654212026500171, 2371564895646849107019, 4732748137081671713867, 9455114619951316927563, 14177481102820962141259, 18899847585690607354955, 21261030827125429961803, 23622214068560252568651, 28344580551429897782347, 75568245380126349919307, 77929428621561172526155, 80290611862995995133003, 94457711311604930774091, 99180077794474575987787, 151126109106040673338443, 155848475588910318552139, 160570842071779963765835, 165293208554649608979531, 226683972831954996757579, 231406339314824641971275]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 165 (v := 10381654212026500171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 119 (v := 2371564895646849107019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 19 (v := 4732748137081671713867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 128 (v := 9455114619951316927563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 132 (v := 14177481102820962141259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 13 (v := 18899847585690607354955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 53 (v := 21261030827125429961803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 63 (v := 23622214068560252568651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 76 (v := 28344580551429897782347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 166 (v := 75568245380126349919307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 91 (v := 77929428621561172526155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 183 (v := 80290611862995995133003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 14 (v := 94457711311604930774091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 62 (v := 99180077794474575987787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 71 (v := 151126109106040673338443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 150 (v := 155848475588910318552139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 124 (v := 160570842071779963765835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 35 (v := 165293208554649608979531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 67 (v := 226683972831954996757579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 131 (v := 231406339314824641971275) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 10381654212026500171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10381654212026500171) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10381654212026500171 keys moves eq walked)
end BirchLeaf2x20
namespace BirchLeaf2x21
def keys : List Nat := [10958114964329923659, 2372141356399152530507, 4733324597833975137355, 7094507839268797744203, 9455691080703620351051, 11816874322138442957899, 14178057563573265564747, 16539240805008088171595, 18900424046442910778443, 21261607287877733385291, 23622790529312555992139, 25983973770747378598987, 28345157012182201205835, 30706340253617023812683, 75568821840878653342795, 77930005082313475949643, 80291188323748298556491, 82652371565183121163339, 94458287772357234197579, 96819471013792056804427, 99180654255226879411275, 101541837496661702018123, 151126685566792976761931, 155849052049662621975627, 160571418532532267189323, 165293785015401912403019, 226684549292707300181067, 231406915775576945394763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 18 (v := 10958114964329923659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 162 (v := 2372141356399152530507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 58 (v := 4733324597833975137355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 48 (v := 7094507839268797744203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 165 (v := 9455691080703620351051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch059.checked 43 (v := 11816874322138442957899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch064.checked 155 (v := 14178057563573265564747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch068.checked 178 (v := 16539240805008088171595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 46 (v := 18900424046442910778443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 86 (v := 21261607287877733385291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 88 (v := 23622790529312555992139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 153 (v := 25983973770747378598987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch096.checked 102 (v := 28345157012182201205835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 176 (v := 30706340253617023812683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 10 (v := 75568821840878653342795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 108 (v := 77930005082313475949643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 23 (v := 80291188323748298556491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 107 (v := 82652371565183121163339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 35 (v := 94458287772357234197579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 95 (v := 96819471013792056804427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 78 (v := 99180654255226879411275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 66 (v := 101541837496661702018123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch233.checked 114 (v := 151126685566792976761931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 188 (v := 155849052049662621975627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 159 (v := 160571418532532267189323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 57 (v := 165293785015401912403019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch305.checked 101 (v := 226684549292707300181067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 162 (v := 231406915775576945394763) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (112, [(11, 12)]), (144, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (176, [(11, 12)]), (208, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (240, [(11, 12)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (368, [(11, 12)]), (400, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (432, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (464, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (480, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3648, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 10958114964329923659 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 10958114964329923659) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 10958114964329923659 keys moves eq walked)
end BirchLeaf2x21
