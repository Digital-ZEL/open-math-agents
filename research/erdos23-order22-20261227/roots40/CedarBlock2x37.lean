import Batch011
import Batch017
import Batch025
import Batch035
import Batch036
import Batch039
import Batch044
import Batch053
import Batch078
import Batch081
import Batch085
import Batch090
import Batch093
import Batch170
import Batch171
import Batch174
import Batch183
import Batch184
import Batch190
import Batch199
import Batch200
import Batch239
import Batch244
import Batch258
import Batch269
import Batch271
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x36
def keys : List Nat := [57647511743941248075, 4780013994613586461771, 9502380477483231675467, 18947113443222522102859, 75615511237658264667211, 80337877720527909880907, 85060244203397555094603, 94504977169136845521995, 151173374963572588086347, 160618107929311878513739, 170062840895051168941131]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 47 (v := 57647511743941248075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 184 (v := 4780013994613586461771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 157 (v := 9502380477483231675467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 10 (v := 18947113443222522102859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 184 (v := 75615511237658264667211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 1 (v := 80337877720527909880907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 64 (v := 85060244203397555094603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 112 (v := 94504977169136845521995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 75 (v := 151173374963572588086347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 52 (v := 160618107929311878513739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 81 (v := 170062840895051168941131) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (1216, [(11, 12)]), (1344, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 57647511743941248075 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57647511743941248075) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57647511743941248075 keys moves eq walked)
end CedarLeaf2x36
namespace CedarLeaf2x37
def keys : List Nat := [58223972496244671563, 1238815593213655974987, 2419407213931067278411, 4780590455365889885259, 5961182076083301188683, 7141773696800712492107, 18947689903974825526347, 20128281524692236829771, 21308873145409648133195, 23670056386844470740043, 26031239628279293346891, 75616087698410568090699, 76796679319127979394123, 80338454181280213304395, 81519045801997624607819, 94505553629889148945483, 95686145250606560248907, 151173951424324891509835, 153535134665759714116683, 170063417355803472364619, 172424600597238294971467]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 69 (v := 58223972496244671563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 185 (v := 1238815593213655974987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 33 (v := 2419407213931067278411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 8 (v := 4780590455365889885259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 118 (v := 5961182076083301188683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 71 (v := 7141773696800712492107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 27 (v := 18947689903974825526347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 27 (v := 20128281524692236829771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 34 (v := 21308873145409648133195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 40 (v := 23670056386844470740043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 85 (v := 26031239628279293346891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 3 (v := 75616087698410568090699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 61 (v := 76796679319127979394123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch183.checked 7 (v := 80338454181280213304395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch184.checked 149 (v := 81519045801997624607819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 118 (v := 94505553629889148945483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 163 (v := 95686145250606560248907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 95 (v := 151173951424324891509835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 122 (v := 153535134665759714116683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 96 (v := 170063417355803472364619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 122 (v := 172424600597238294971467) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (160, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1344, [(0, 6), (4, 12), (5, 11), (7, 8), (11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 58223972496244671563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 58223972496244671563) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 58223972496244671563 keys moves eq walked)
end CedarLeaf2x37
