import Batch002
import Batch003
import Batch020
import Batch030
import Batch031
import Batch041
import Batch048
import Batch058
import Batch071
import Batch072
import Batch082
import Batch087
import Batch092
import Batch095
import Batch102
import Batch163
import Batch164
import Batch174
import Batch175
import Batch178
import Batch179
import Batch185
import Batch195
import Batch196
import Batch201
import Batch202
import Batch205
import Batch231
import Batch242
import Batch247
import Batch251
import Batch254
import Batch255
import Batch265
import Batch266
import Batch270
import Batch272
import Batch274
import Batch276
import Batch303
import Batch304
import Batch309
import Batch311
import Batch313
import Batch317
import Batch319
import Batch320
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf2x7
def keys : List Nat := [3464125184385418315, 2364647366619208025163, 4725830608054030632011, 7087013849488853238859, 9448197090923675845707, 11809380332358498452555, 18892930056662966273099, 21254113298097788879947, 28337663022402256700491, 30698846263837079307339, 75561327851098708837451, 77922511092533531444299, 80283694333968354051147, 94450793782577289692235, 96811977024012112299083, 151119191577013032256587, 160563924542752322683979, 170008657508491613111371, 179453390474230903538763, 226677055302927355675723, 245566521234405936530507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 83 (v := 3464125184385418315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 3 (v := 2364647366619208025163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 126 (v := 4725830608054030632011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 22 (v := 7087013849488853238859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 35 (v := 9448197090923675845707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 7 (v := 11809380332358498452555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch071.checked 190 (v := 18892930056662966273099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 7 (v := 21254113298097788879947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 66 (v := 28337663022402256700491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 46 (v := 30698846263837079307339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch163.checked 167 (v := 75561327851098708837451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 165 (v := 77922511092533531444299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 139 (v := 80283694333968354051147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 188 (v := 94450793782577289692235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 18 (v := 96811977024012112299083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 9 (v := 151119191577013032256587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch254.checked 187 (v := 160563924542752322683979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 118 (v := 170008657508491613111371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 90 (v := 179453390474230903538763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 79 (v := 226677055302927355675723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 86 (v := 245566521234405936530507) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1120, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 3464125184385418315 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3464125184385418315) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 3464125184385418315 keys moves eq walked)
end BirchLeaf2x7
namespace BirchLeaf2x8
def keys : List Nat := [4040585936688841803, 2365223827371511448651, 4726407068806334055499, 7087590310241156662347, 9448773551675979269195, 11809956793110801876043, 18893506517415269696587, 21254689758850092303435, 28338239483154560123979, 30699422724589382730827, 75561904311851012260939, 77923087553285834867787, 80284270794720657474635, 82645454036155480081483, 94451370243329593115723, 96812553484764415722571, 151119768037765335680075, 160564501003504626107467, 170009233969243916534859, 179453966934983206962251, 226677631763679659099211, 245567097695158239953995]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 140 (v := 4040585936688841803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 55 (v := 2365223827371511448651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch030.checked 168 (v := 4726407068806334055499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 68 (v := 7087590310241156662347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch048.checked 87 (v := 9448773551675979269195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 54 (v := 11809956793110801876043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 39 (v := 18893506517415269696587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 40 (v := 21254689758850092303435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch095.checked 111 (v := 28338239483154560123979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch102.checked 78 (v := 30699422724589382730827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 21 (v := 75561904311851012260939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 183 (v := 77923087553285834867787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch178.checked 176 (v := 80284270794720657474635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 46 (v := 82645454036155480081483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 21 (v := 94451370243329593115723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 28 (v := 96812553484764415722571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 66 (v := 151119768037765335680075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch255.checked 47 (v := 160564501003504626107467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch265.checked 159 (v := 170009233969243916534859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch276.checked 135 (v := 179453966934983206962251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 124 (v := 226677631763679659099211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 110 (v := 245567097695158239953995) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (48, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (80, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (112, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12), (10, 11), (11, 12)]), (144, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (176, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (272, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (304, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (400, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (432, [(1, 4), (2, 5), (6, 9), (7, 11), (8, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 4), (1, 4), (2, 9), (3, 10), (4, 11), (5, 12), (6, 10), (7, 12), (8, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1600, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1856, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3840, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)])]
theorem walked : RowMask.check 4040585936688841803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4040585936688841803) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4040585936688841803 keys moves eq walked)
end BirchLeaf2x8
namespace BirchLeaf2x9
def keys : List Nat := [4617046688992265291, 18894082978167573120075, 75562480772603315684427, 94451946704081896539211, 151120344498517639103563, 170009810429996219958347, 226678208224431962522699, 245567674155910543377483]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch002.checked 184 (v := 4617046688992265291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 75 (v := 18894082978167573120075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 56 (v := 75562480772603315684427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 36 (v := 94451946704081896539211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 107 (v := 151120344498517639103563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 2 (v := 170009810429996219958347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch303.checked 159 (v := 226678208224431962522699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 125 (v := 245567674155910543377483) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1792, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)]), (3840, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 12), (7, 11), (8, 9), (9, 10), (10, 11), (11, 12)])]
theorem walked : RowMask.check 4617046688992265291 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4617046688992265291) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 4617046688992265291 keys moves eq walked)
end BirchLeaf2x9
namespace BirchLeaf2x10
def keys : List Nat := [5193507441295688779, 2366376748876118295627, 4727559990310940902475, 7088743231745763509323, 18894659438919876543563, 21255842680354699150411, 23617025921789521757259, 25978209163224344364107, 75563057233355619107915, 77924240474790441714763, 80285423716225264321611, 82646606957660086928459, 94452523164834199962699, 96813706406269022569547, 99174889647703845176395, 101536072889138667783243, 151120920959269942527051, 153482104200704765133899, 155843287442139587740747, 158204470683574410347595, 170010386890748523381835, 172371570132183345988683, 174732753373618168595531, 177093936615052991202379, 226678784685184265946187, 229039967926619088553035, 231401151168053911159883, 233762334409488733766731, 245568250616662846800971, 247929433858097669407819, 250290617099532492014667, 252651800340967314621515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 57 (v := 5193507441295688779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch020.checked 106 (v := 2366376748876118295627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch031.checked 36 (v := 4727559990310940902475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch041.checked 114 (v := 7088743231745763509323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch072.checked 138 (v := 18894659438919876543563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 81 (v := 21255842680354699150411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch087.checked 122 (v := 23617025921789521757259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch092.checked 84 (v := 25978209163224344364107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch164.checked 113 (v := 75563057233355619107915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 8 (v := 77924240474790441714763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch179.checked 36 (v := 80285423716225264321611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch185.checked 61 (v := 82646606957660086928459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 70 (v := 94452523164834199962699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 41 (v := 96813706406269022569547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 175 (v := 99174889647703845176395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch205.checked 47 (v := 101536072889138667783243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch231.checked 171 (v := 151120920959269942527051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 127 (v := 153482104200704765133899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch247.checked 17 (v := 155843287442139587740747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch251.checked 109 (v := 158204470683574410347595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 64 (v := 170010386890748523381835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch270.checked 182 (v := 172371570132183345988683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch272.checked 161 (v := 174732753373618168595531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch274.checked 127 (v := 177093936615052991202379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 23 (v := 226678784685184265946187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 90 (v := 229039967926619088553035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch311.checked 23 (v := 231401151168053911159883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch313.checked 52 (v := 233762334409488733766731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch317.checked 159 (v := 245568250616662846800971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 45 (v := 247929433858097669407819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch319.checked 151 (v := 250290617099532492014667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch320.checked 56 (v := 252651800340967314621515) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(16, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (272, [(0, 4), (1, 9), (2, 10), (3, 4), (4, 11), (5, 12), (6, 11), (8, 9), (9, 10), (10, 12)]), (304, [(11, 12)]), (336, [(11, 12)]), (368, [(11, 12)]), (512, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (576, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (768, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (832, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (1536, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1600, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1792, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (1856, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 10), (10, 11)]), (2560, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2624, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2816, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (2880, [(0, 9), (1, 3), (2, 4), (3, 5), (4, 7), (5, 12), (6, 9), (7, 10), (8, 12), (9, 10), (11, 12)]), (3584, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3648, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3840, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)]), (3904, [(0, 7), (1, 9), (2, 10), (3, 11), (4, 9), (5, 10), (6, 9), (7, 11), (8, 12), (9, 11)])]
theorem walked : RowMask.check 5193507441295688779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5193507441295688779) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 5193507441295688779 keys moves eq walked)
end BirchLeaf2x10
