import Batch010
import Batch011
import Batch017
import Batch024
import Batch025
import Batch035
import Batch044
import Batch053
import Batch061
import Batch077
import Batch078
import Batch081
import Batch084
import Batch085
import Batch090
import Batch093
import Batch117
import Batch118
import Batch121
import Batch131
import Batch170
import Batch174
import Batch182
import Batch190
import Batch199
import Batch200
import Batch204
import Batch215
import Batch216
import Batch220
import Batch238
import Batch239
import Batch244
import Batch249
import Batch252
import Batch258
import Batch260
import Batch269
import Batch271
import Batch273
import Batch274
import Batch286
import Batch287
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf2x29
def keys : List Nat := [41506610679445390411, 18930972542158026245195, 37820438473636607099979, 75599370336593768809547, 94488836268072349664331, 113378302199550930519115, 151157234062508092228683, 170046699993986673083467, 188936165925465253938251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 6 (v := 41506610679445390411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 52 (v := 18930972542158026245195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 116 (v := 37820438473636607099979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 9 (v := 75599370336593768809547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 2 (v := 94488836268072349664331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 94 (v := 113378302199550930519115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 47 (v := 151157234062508092228683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 24 (v := 170046699993986673083467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 118 (v := 188936165925465253938251) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 41506610679445390411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41506610679445390411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41506610679445390411 keys moves eq walked)
end CedarLeaf2x29
namespace CedarLeaf2x30
def keys : List Nat := [46118296697872778315, 18935584228176453633099, 37825050159655034487883, 75603982022612196197451, 94493447954090777052235, 113382913885569357907019, 151161845748526519616587, 188940777611483681326155]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 66 (v := 46118296697872778315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 107 (v := 18935584228176453633099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 168 (v := 37825050159655034487883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 67 (v := 75603982022612196197451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 48 (v := 94493447954090777052235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 135 (v := 113382913885569357907019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 104 (v := 151161845748526519616587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 167 (v := 188940777611483681326155) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 46118296697872778315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46118296697872778315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46118296697872778315 keys moves eq walked)
end CedarLeaf2x30
namespace CedarLeaf2x31
def keys : List Nat := [46694757450176201803, 1227286378167587505227, 2407877998884998808651, 4769061240319821415499, 7130244481754644022347, 9491427723189466629195, 11852610964624289236043, 18936160688928757056587, 20116752309646168360011, 21297343930363579663435, 23658527171798402270283, 37825626620407337911371, 39006218241124749214795, 42547993103276983125067, 75604558483364499620939, 76785150104081910924363, 80326924966234144834635, 85049291449103790048331, 94494024414843080475723, 95674616035560491779147, 99216390897712725689419, 113383490346321661330507, 114564081967039072633931, 118105856829191306544203, 151162422209278823040075, 153523605450713645646923, 155884788692148468253771, 158245971933583290860619, 160607155175018113467467, 162968338416452936074315, 188941354072235984749643, 193663720555105629963339]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 90 (v := 46694757450176201803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 139 (v := 1227286378167587505227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 158 (v := 2407877998884998808651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 111 (v := 4769061240319821415499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 37 (v := 7130244481754644022347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 70 (v := 9491427723189466629195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 46 (v := 11852610964624289236043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 128 (v := 18936160688928757056587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 3 (v := 20116752309646168360011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 191 (v := 21297343930363579663435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 5 (v := 23658527171798402270283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 188 (v := 37825626620407337911371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 21 (v := 39006218241124749214795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 29 (v := 42547993103276983125067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 81 (v := 75604558483364499620939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 29 (v := 76785150104081910924363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 147 (v := 80326924966234144834635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 17 (v := 85049291449103790048331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 61 (v := 94494024414843080475723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 148 (v := 95674616035560491779147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 71 (v := 99216390897712725689419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 147 (v := 113383490346321661330507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 157 (v := 114564081967039072633931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 19 (v := 118105856829191306544203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 128 (v := 151162422209278823040075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 85 (v := 153523605450713645646923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 106 (v := 155884788692148468253771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 98 (v := 158245971933583290860619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 0 (v := 160607155175018113467467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 148 (v := 162968338416452936074315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 186 (v := 188941354072235984749643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 169 (v := 193663720555105629963339) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (352, [(0, 8), (3, 9), (4, 12), (5, 11), (6, 7), (9, 11), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (592, [(11, 12)]), (1104, [(11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1616, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)])]
theorem walked : RowMask.check 46694757450176201803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46694757450176201803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46694757450176201803 keys moves eq walked)
end CedarLeaf2x31
namespace CedarLeaf2x32
def keys : List Nat := [48424139707086472267, 9493157105446376899659, 18937890071185667327051, 37827356002664248181835, 75606287865621409891403, 85051020831360700318795, 94495753797099990746187, 113385219728578571600971, 151164151591535733310539, 160608884557275023737931, 188943083454492895020107]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 119 (v := 48424139707086472267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 92 (v := 9493157105446376899659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 154 (v := 18937890071185667327051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 18 (v := 37827356002664248181835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 99 (v := 75606287865621409891403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 25 (v := 85051020831360700318795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 79 (v := 94495753797099990746187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 164 (v := 113385219728578571600971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 155 (v := 151164151591535733310539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 18 (v := 160608884557275023737931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 15 (v := 188943083454492895020107) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (192, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (7, 8)]), (1088, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (1216, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (7, 8)])]
theorem walked : RowMask.check 48424139707086472267 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48424139707086472267) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48424139707086472267 keys moves eq walked)
end CedarLeaf2x32
namespace CedarLeaf2x33
def keys : List Nat := [49000600459389895755, 1229592221176801199179, 2410183841894212502603, 9493733566198680323147, 11854916807633502929995, 18938466531937970750539, 20119058152655382053963, 21299649773372793357387, 37827932463416551605323, 39008524084133962908747, 75606864326373713314891, 76787455947091124618315, 85051597292113003742283, 94496330257852294169675, 95676921878569705473099, 113385796189330875024459, 114566387810048286327883, 151164728052288036734027, 153525911293722859340875, 160609461018027327161419, 162970644259462149768267, 188943659915245198443595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 137 (v := 49000600459389895755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 157 (v := 1229592221176801199179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 185 (v := 2410183841894212502603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 107 (v := 9493733566198680323147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 60 (v := 11854916807633502929995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 169 (v := 18938466531937970750539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 15 (v := 20119058152655382053963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 19 (v := 21299649773372793357387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 33 (v := 37827932463416551605323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 26 (v := 39008524084133962908747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 110 (v := 75606864326373713314891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 41 (v := 76787455947091124618315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 30 (v := 85051597292113003742283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 88 (v := 94496330257852294169675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 156 (v := 95676921878569705473099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 173 (v := 113385796189330875024459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 160 (v := 114566387810048286327883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 171 (v := 151164728052288036734027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 99 (v := 153525911293722859340875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 30 (v := 160609461018027327161419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 155 (v := 162970644259462149768267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 27 (v := 188943659915245198443595) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (112, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (336, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (7, 8)]), (592, [(0, 6), (4, 11), (5, 12), (7, 8)]), (1088, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 10), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (7, 8), (8, 11), (9, 12), (10, 11), (11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (7, 8)]), (1616, [(0, 6), (4, 11), (5, 12), (7, 8)])]
theorem walked : RowMask.check 49000600459389895755 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 49000600459389895755) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 49000600459389895755 keys moves eq walked)
end CedarLeaf2x33
namespace CedarLeaf2x34
def keys : List Nat := [55341668734727554123, 75613205394649050973259, 151171069120563374392395]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 0 (v := 55341668734727554123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 158 (v := 75613205394649050973259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 28 (v := 151171069120563374392395) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55341668734727554123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55341668734727554123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55341668734727554123 keys moves eq walked)
end CedarLeaf2x34
namespace CedarLeaf2x35
def keys : List Nat := [55918129487030977611, 1236509750204442281035, 2417101370921853584459, 4778284612356676191307, 7139467853791498798155, 18945384060965611832395, 21306567302400434439243, 23667750543835257046091, 26028933785270079652939, 75613781855401354396747, 76794373476118765700171, 80336148338270999610443, 94503247786879935251531, 99225614269749580465227, 151171645581315677815883, 153532828822750500422731, 155894012064185323029579, 158255195305620145636427, 170061111512794258670667, 172422294754229081277515, 174783477995663903884363, 177144661237098726491211]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 34 (v := 55918129487030977611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 180 (v := 1236509750204442281035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 24 (v := 2417101370921853584459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 173 (v := 4778284612356676191307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 66 (v := 7139467853791498798155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 1 (v := 18945384060965611832395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 31 (v := 21306567302400434439243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 35 (v := 23667750543835257046091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 83 (v := 26028933785270079652939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 175 (v := 75613781855401354396747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 58 (v := 76794373476118765700171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 187 (v := 80336148338270999610443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 106 (v := 94503247786879935251531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 85 (v := 99225614269749580465227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 62 (v := 151171645581315677815883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 117 (v := 153532828822750500422731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 141 (v := 155894012064185323029579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 112 (v := 158255195305620145636427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 72 (v := 170061111512794258670667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 119 (v := 172422294754229081277515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 165 (v := 174783477995663903884363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 173 (v := 177144661237098726491211) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (128, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (160, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (192, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (224, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (272, [(11, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (448, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (480, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1104, [(11, 12)]), (1152, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (1216, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (1296, [(11, 12)]), (1360, [(11, 12)]), (1408, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (1472, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2176, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2208, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (9, 11), (10, 11), (11, 12)]), (2240, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2272, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)]), (2528, [(0, 7), (3, 4), (4, 9), (5, 12), (6, 7), (7, 8), (8, 9), (9, 12), (10, 12), (11, 12)])]
theorem walked : RowMask.check 55918129487030977611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55918129487030977611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55918129487030977611 keys moves eq walked)
end CedarLeaf2x35
