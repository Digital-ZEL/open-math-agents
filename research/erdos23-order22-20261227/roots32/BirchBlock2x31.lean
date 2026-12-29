import Batch005
import Batch006
import Batch008
import Batch009
import Batch022
import Batch024
import Batch032
import Batch033
import Batch034
import Batch042
import Batch052
import Batch065
import Batch074
import Batch076
import Batch083
import Batch088
import Batch089
import Batch092
import Batch098
import Batch166
import Batch169
import Batch175
import Batch176
import Batch180
import Batch182
import Batch185
import Batch197
import Batch198
import Batch201
import Batch203
import Batch204
import Batch205
import Batch234
import Batch237
import Batch243
import Batch248
import Batch249
import Batch251
import Batch257
import Batch262
import Batch268
import Batch273
import Batch277
import Batch306
import Batch309
import Batch311
import Batch312
import Batch313
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x26
def keys : List Nat := [13840418725847041099, 18903306350204427895883, 75571704144640170460235, 94461170076118751315019, 151129567870554493879371, 226687431596468817298507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 150 (v := 13840418725847041099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 121 (v := 18903306350204427895883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 115 (v := 75571704144640170460235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 92 (v := 94461170076118751315019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 45 (v := 151129567870554493879371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 14 (v := 226687431596468817298507) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 13840418725847041099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13840418725847041099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13840418725847041099 keys moves eq walked)
end BirchLeaf2x26
namespace BirchLeaf2x27
def keys : List Nat := [14416879478150464587, 2375600120912973071435, 4736783362347795678283, 7097966603782618285131, 18903882810956731319371, 21265066052391553926219, 23626249293826376533067, 25987432535261199139915, 75572280605392473883723, 77933463846827296490571, 80294647088262119097419, 82655830329696941704267, 94461746536871054738507, 96822929778305877345355, 99184113019740699952203, 101545296261175522559051, 151130144331306797302859, 153491327572741619909707, 155852510814176442516555, 158213694055611265123403, 226688008057221120721995, 229049191298655943328843, 231410374540090765935691, 233771557781525588542539]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 3 (v := 14416879478150464587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 65 (v := 2375600120912973071435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 157 (v := 4736783362347795678283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 121 (v := 7097966603782618285131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 146 (v := 18903882810956731319371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 136 (v := 21265066052391553926219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 122 (v := 23626249293826376533067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 171 (v := 25987432535261199139915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 152 (v := 75572280605392473883723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 143 (v := 77933463846827296490571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 106 (v := 80294647088262119097419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 130 (v := 82655830329696941704267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 110 (v := 94461746536871054738507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 113 (v := 96822929778305877345355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 97 (v := 99184113019740699952203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 71 (v := 101545296261175522559051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 89 (v := 151130144331306797302859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch243.checked 72 (v := 153491327572741619909707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 28 (v := 155852510814176442516555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 182 (v := 158213694055611265123403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 47 (v := 226688008057221120721995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 146 (v := 229049191298655943328843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 187 (v := 231410374540090765935691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 80 (v := 233771557781525588542539) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1600, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1792, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1856, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8), (10, 12)]), (3648, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8), (10, 12)])]
theorem walked : RowMask.check 14416879478150464587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14416879478150464587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14416879478150464587 keys moves eq walked)
end BirchLeaf2x27
namespace BirchLeaf2x28
def keys : List Nat := [14993340230453888075, 2376176581665276494923, 4737359823100099101771, 18904459271709034742859, 21265642513143857349707, 23626825754578679956555, 75572857066144777307211, 77934040307579599914059, 80295223549014422520907, 94462322997623358161995, 96823506239058180768843, 99184689480493003375691, 151130720792059100726347, 155853087274928745940043, 226688584517973424145483, 231410951000843069359179]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 21 (v := 14993340230453888075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 83 (v := 2376176581665276494923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 172 (v := 4737359823100099101771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch074.checked 152 (v := 18904459271709034742859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 142 (v := 21265642513143857349707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 124 (v := 23626825754578679956555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch166.checked 166 (v := 75572857066144777307211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 149 (v := 77934040307579599914059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch180.checked 118 (v := 80295223549014422520907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch197.checked 115 (v := 94462322997623358161995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 116 (v := 96823506239058180768843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch203.checked 99 (v := 99184689480493003375691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch234.checked 107 (v := 151130720792059100726347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 43 (v := 155853087274928745940043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 61 (v := 226688584517973424145483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 6 (v := 231410951000843069359179) (by decide +kernel))
ExactSlot.empty))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1120, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 14993340230453888075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 14993340230453888075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 14993340230453888075 keys moves eq walked)
end BirchLeaf2x28
namespace BirchLeaf2x29
def keys : List Nat := [15569800982757311563, 2376753042417579918411, 4737936283852402525259, 7099119525287225132107, 21266218973896160773195, 23627402215330983380043, 25988585456765805986891, 77934616768331903337547, 82656983251201548551243, 101546449182680129406027]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 48 (v := 15569800982757311563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 107 (v := 2376753042417579918411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 5 (v := 4737936283852402525259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 133 (v := 7099119525287225132107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 155 (v := 21266218973896160773195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 137 (v := 23627402215330983380043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 174 (v := 25988585456765805986891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 159 (v := 77934616768331903337547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 135 (v := 82656983251201548551243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 73 (v := 101546449182680129406027) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (112, [(11, 12)]), (256, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (9, 10)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (368, [(11, 12)]), (512, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (576, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (768, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (832, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1024, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1088, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1280, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1312, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1344, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1536, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1600, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1792, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (1856, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (2048, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (2112, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (2560, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (2624, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (3072, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (3136, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (3584, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)]), (3648, [(0, 7), (3, 11), (4, 9), (5, 10), (6, 8)])]
theorem walked : RowMask.check 15569800982757311563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 15569800982757311563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 15569800982757311563 keys moves eq walked)
end BirchLeaf2x29
namespace BirchLeaf2x30
def keys : List Nat := [36898848817983980619, 75594762574732307399755, 151152626300646630818891]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 176 (v := 36898848817983980619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 61 (v := 75594762574732307399755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 29 (v := 151152626300646630818891) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 36898848817983980619 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36898848817983980619) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 36898848817983980619 keys moves eq walked)
end BirchLeaf2x30
namespace BirchLeaf2x31
def keys : List Nat := [38051770322590827595, 2399235011757413434443, 4760418253192236041291, 9482784736061881254987, 14205151218931526468683, 18927517701801171682379, 23649884184670816896075, 28372250667540462109771, 75595915496236914246731, 77957098737671736853579, 80318281979106559460427, 94485381427715495101515, 99207747910585140315211, 151153779222151237665867, 155876145705020882879563, 160598512187890528093259, 165320878670760173306955, 170043245153629818520651, 174765611636499463734347, 179487978119369108948043]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 69 (v := 38051770322590827595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 52 (v := 2399235011757413434443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 159 (v := 4760418253192236041291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 120 (v := 9482784736061881254987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch065.checked 186 (v := 14205151218931526468683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 147 (v := 18927517701801171682379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 127 (v := 23649884184670816896075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 125 (v := 28372250667540462109771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 113 (v := 75595915496236914246731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 64 (v := 77957098737671736853579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 46 (v := 80318281979106559460427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 143 (v := 94485381427715495101515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 32 (v := 99207747910585140315211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 113 (v := 151153779222151237665867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 63 (v := 155876145705020882879563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 96 (v := 160598512187890528093259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 149 (v := 165320878670760173306955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 121 (v := 170043245153629818520651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 137 (v := 174765611636499463734347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 118 (v := 179487978119369108948043) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2496, [(0, 7), (3, 12), (4, 9), (5, 10), (9, 12), (10, 12), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 38051770322590827595 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 38051770322590827595) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 38051770322590827595 keys moves eq walked)
end BirchLeaf2x31
