import Batch003
import Batch004
import Batch015
import Batch021
import Batch027
import Batch049
import Batch058
import Batch073
import Batch082
import Batch083
import Batch112
import Batch113
import Batch120
import Batch122
import Batch125
import Batch165
import Batch175
import Batch196
import Batch201
import Batch232
import Batch242
import Batch266
import Batch267
import Batch271
import Batch283
import Batch284
import Batch288
import Batch304
import Batch309
import Batch318
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf0x18
def keys : List Nat := [6940909322616898635, 9451673875061907326027, 18896406840801197753419, 37785872772279778608203, 75564804635236940317771, 94454270566715521172555, 151122668361151263736907, 170012134292629844591691, 188901600224108425446475, 226680532087065587156043, 245569998018544168010827]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch003.checked 174 (v := 6940909322616898635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 43 (v := 9451673875061907326027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 60 (v := 18896406840801197753419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 162 (v := 37785872772279778608203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 18 (v := 75564804635236940317771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 136 (v := 94454270566715521172555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 95 (v := 151122668361151263736907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch266.checked 178 (v := 170012134292629844591691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 146 (v := 188901600224108425446475) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 113 (v := 226680532087065587156043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 25 (v := 245569998018544168010827) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (704, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 6940909322616898635 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 6940909322616898635) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 6940909322616898635 keys moves eq walked)
end FjordLeaf0x18
namespace FjordLeaf0x19
def keys : List Nat := [7517370074920322123, 1188108990792331625547, 2368700611509742928971, 9452250335814210749515, 11813433577249033356363, 18896983301553501176907, 21258166542988323783755, 37786449233032082031691, 38967040853749493335115, 40147632474466904638539, 75565381095989243741259, 77926564337424066348107, 94454847027467824596043, 96816030268902647202891, 151123244821903567160395, 153484428063338389767243, 170012710753382148015179, 172373893994816970622027, 188902176684860728869963, 191263359926295551476811, 226681108547817890579531, 229042291789252713186379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 5 (v := 7517370074920322123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 56 (v := 1188108990792331625547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 13 (v := 2368700611509742928971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 53 (v := 9452250335814210749515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 156 (v := 11813433577249033356363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 82 (v := 18896983301553501176907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch082.checked 172 (v := 21258166542988323783755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch112.checked 182 (v := 37786449233032082031691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 50 (v := 38967040853749493335115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 132 (v := 40147632474466904638539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 39 (v := 75565381095989243741259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 44 (v := 77926564337424066348107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 149 (v := 94454847027467824596043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 62 (v := 96816030268902647202891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 117 (v := 151123244821903567160395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch242.checked 165 (v := 153484428063338389767243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 8 (v := 170012710753382148015179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 26 (v := 172373893994816970622027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 166 (v := 188902176684860728869963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch288.checked 102 (v := 191263359926295551476811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 134 (v := 226681108547817890579531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch309.checked 104 (v := 229042291789252713186379) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(11, 12)]), (144, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (560, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (592, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (624, [(11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (672, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (688, [(11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(11, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)]), (3360, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 7517370074920322123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7517370074920322123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 7517370074920322123 keys moves eq walked)
end FjordLeaf0x19
namespace FjordLeaf0x20
def keys : List Nat := [8093830827223745611, 2369277072262046352459, 9452826796566514173003, 11814010038001336779851, 18897559762305804600395, 21258743003740627207243, 37787025693784385455179, 40148208935219208062027, 75565957556741547164747, 77927140798176369771595, 94455423488220128019531, 96816606729654950626379, 151123821282655870583883, 170013287214134451438667, 188902753145613032293451, 226681685008570194003019, 245571150940048774857803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 31 (v := 8093830827223745611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 39 (v := 2369277072262046352459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch049.checked 64 (v := 9452826796566514173003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch058.checked 167 (v := 11814010038001336779851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 107 (v := 18897559762305804600395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 4 (v := 21258743003740627207243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 9 (v := 37787025693784385455179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 145 (v := 40148208935219208062027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 58 (v := 75565957556741547164747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 56 (v := 77927140798176369771595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 163 (v := 94455423488220128019531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 70 (v := 96816606729654950626379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 141 (v := 151123821282655870583883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 32 (v := 170013287214134451438667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch283.checked 185 (v := 188902753145613032293451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 152 (v := 226681685008570194003019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch318.checked 50 (v := 245571150940048774857803) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (672, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (736, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 8093830827223745611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8093830827223745611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8093830827223745611 keys moves eq walked)
end FjordLeaf0x20
namespace FjordLeaf0x21
def keys : List Nat := [8670291579527169099, 1189261912296938472523, 2369853533014349775947, 3550445153731761079371, 18898136223058108023883, 21259319464492930630731, 37787602154536688878667, 38968193775254100182091, 40148785395971511485515, 41329377016688922788939, 75566534017493850588235, 77927717258928673195083, 94455999948972431443019, 96817183190407254049867, 151124397743408174007371, 170013863674886754862155, 188903329606365335716939, 226682261469322497426507]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch004.checked 53 (v := 8670291579527169099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch015.checked 73 (v := 1189261912296938472523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch021.checked 53 (v := 2369853533014349775947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch027.checked 66 (v := 3550445153731761079371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch073.checked 128 (v := 18898136223058108023883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch083.checked 15 (v := 21259319464492930630731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch113.checked 22 (v := 37787602154536688878667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 54 (v := 38968193775254100182091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch122.checked 155 (v := 40148785395971511485515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch125.checked 134 (v := 41329377016688922788939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch165.checked 70 (v := 75566534017493850588235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch175.checked 61 (v := 77927717258928673195083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch196.checked 171 (v := 94455999948972431443019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 74 (v := 96817183190407254049867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch232.checked 156 (v := 151124397743408174007371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 48 (v := 170013863674886754862155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch284.checked 4 (v := 188903329606365335716939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch304.checked 164 (v := 226682261469322497426507) (by decide +kernel))
ExactSlot.empty))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (80, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (112, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (11, 12)]), (144, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9)]), (160, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (11, 12)]), (176, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (8, 11), (9, 12), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 8), (5, 10), (6, 10), (7, 10), (8, 10), (9, 11), (10, 12), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (416, [(0, 7), (3, 11), (4, 12), (5, 10), (10, 11), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (592, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (624, [(0, 4), (1, 11), (2, 12), (3, 4), (4, 10), (5, 8), (6, 8), (7, 8), (10, 11), (11, 12)]), (640, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (656, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (672, [(0, 7), (1, 2), (3, 11), (4, 10), (5, 12), (8, 9), (9, 11), (11, 12)]), (688, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (704, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (720, [(0, 4), (1, 10), (2, 12), (3, 8), (5, 11), (6, 9), (8, 10), (9, 12)]), (736, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (752, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (3328, [(0, 10), (1, 4), (2, 12), (3, 7), (4, 7), (5, 9), (6, 11), (7, 8), (8, 10), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 8670291579527169099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 8670291579527169099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 8670291579527169099 keys moves eq walked)
end FjordLeaf0x21
