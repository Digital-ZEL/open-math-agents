import Batch009
import Batch017
import Batch024
import Batch028
import Batch035
import Batch039
import Batch043
import Batch044
import Batch046
import Batch052
import Batch053
import Batch060
import Batch061
import Batch076
import Batch077
import Batch080
import Batch084
import Batch086
import Batch117
import Batch124
import Batch169
import Batch173
import Batch174
import Batch176
import Batch177
import Batch198
import Batch200
import Batch201
import Batch202
import Batch215
import Batch217
import Batch237
import Batch238
import Batch244
import Batch257
import Batch268
import Batch269
import Batch271
import Batch286
import Batch289
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x28
def keys : List Nat := [39204144270407042123, 4761570627140052255819, 18928670075748987896907, 37818136007227568751691, 75597067870184730461259, 94486533801663311316043, 113375999733141892170827, 151154931596099053880395, 170044397527577634735179, 188933863459056215589963]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 108 (v := 39204144270407042123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 0 (v := 4761570627140052255819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 174 (v := 18928670075748987896907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 47 (v := 37818136007227568751691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 142 (v := 75597067870184730461259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 161 (v := 94486533801663311316043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 55 (v := 113375999733141892170827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 151 (v := 151154931596099053880395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 148 (v := 170044397527577634735179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 52 (v := 188933863459056215589963) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1344, [(11, 12)]), (1600, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39204144270407042123 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39204144270407042123) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39204144270407042123 keys moves eq walked)
end CedarLeaf3x28
namespace CedarLeaf3x29
def keys : List Nat := [39780605022710465611, 1220372225740121769035, 2400963846457533072459, 4762147087892355679307, 5942738708609766982731, 7123330329327178286155, 9484513570762000893003, 11845696812196823499851, 18929246536501291320395, 20109838157218702623819, 21290429777936113927243, 37818712467979872175179, 40179895709414694782027, 75597644330937033884747, 76778235951654445188171, 77958827572371856491595, 94487110262415614739531, 95667701883133026042955, 96848293503850437346379, 113376576193894195594315, 115737759435329018201163, 151155508056851357303883, 153516691298286179910731, 170044973988329938158667, 172406157229764760765515, 188934439919808519013451, 191295623161243341620299]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 144 (v := 39780605022710465611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 85 (v := 1220372225740121769035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 81 (v := 2400963846457533072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 34 (v := 4762147087892355679307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 65 (v := 5942738708609766982731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 171 (v := 7123330329327178286155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 177 (v := 9484513570762000893003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 176 (v := 11845696812196823499851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 10 (v := 18929246536501291320395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 155 (v := 20109838157218702623819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 139 (v := 21290429777936113927243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 78 (v := 37818712467979872175179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 155 (v := 40179895709414694782027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 164 (v := 75597644330937033884747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch173.checked 183 (v := 76778235951654445188171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 83 (v := 77958827572371856491595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 172 (v := 94487110262415614739531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 124 (v := 95667701883133026042955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 153 (v := 96848293503850437346379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 70 (v := 113376576193894195594315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 54 (v := 115737759435329018201163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 186 (v := 151155508056851357303883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 44 (v := 153516691298286179910731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 175 (v := 170044973988329938158667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch271.checked 95 (v := 172406157229764760765515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 82 (v := 188934439919808519013451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 7 (v := 191295623161243341620299) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (304, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 12), (5, 11), (11, 12)]), (608, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1072, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1136, [(11, 12)]), (1328, [(11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2208, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2464, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 39780605022710465611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39780605022710465611) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39780605022710465611 keys moves eq walked)
end CedarLeaf3x29
namespace CedarLeaf3x30
def keys : List Nat := [40357065775013889099, 2401540307209836495947, 4762723548644659102795, 7123906790079481709643, 18929822997253594743883, 21291006238688417350731, 37819288928732175598667, 40180472170166998205515, 75598220791689337308235, 77959404033124159915083, 94487686723167918163019, 96848869964602740769867, 113377152654646499017803, 115738335896081321624651, 151156084517603660727371, 170045550449082241582155, 188935016380560822436939]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 172 (v := 40357065775013889099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 109 (v := 2401540307209836495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 60 (v := 4762723548644659102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 5 (v := 7123906790079481709643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 32 (v := 18929822997253594743883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 154 (v := 21291006238688417350731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 101 (v := 37819288928732175598667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 171 (v := 40180472170166998205515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 180 (v := 75598220791689337308235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 94 (v := 77959404033124159915083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 180 (v := 94487686723167918163019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 156 (v := 96848869964602740769867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 83 (v := 113377152654646499017803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 56 (v := 115738335896081321624651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 22 (v := 151156084517603660727371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 5 (v := 170045550449082241582155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 105 (v := 188935016380560822436939) (by decide +kernel))
ExactSlot.empty)))))))))))))))))
def moves : PivotRows.Table := [(128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 12), (5, 11), (11, 12)]), (608, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1632, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 40357065775013889099 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40357065775013889099) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40357065775013889099 keys moves eq walked)
end CedarLeaf3x30
namespace CedarLeaf3x31
def keys : List Nat := [40933526527317312587, 1221525147244728616011, 2402116767962139919435, 3582708388679551222859, 4763300009396962526283, 5943891630114373829707, 7124483250831785133131, 8305074871549196436555, 9485666492266607739979, 11846849733701430346827, 18930399458005898167371, 20110991078723309470795, 21291582699440720774219, 22472174320158132077643, 37819865389484479022155, 40181048630919301629003, 75598797252441640731723, 76779388873159052035147, 77959980493876463338571, 79140572114593874641995, 94488263183920221586507, 95668854804637632889931, 96849446425355044193355, 98030038046072455496779, 113377729115398802441291, 115738912356833625048139, 151156660978355964150859, 160601393944095254578251, 170046126909834545005643, 188935592841313125860427]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 185 (v := 40933526527317312587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 109 (v := 1221525147244728616011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 120 (v := 2402116767962139919435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 90 (v := 3582708388679551222859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 71 (v := 4763300009396962526283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 89 (v := 5943891630114373829707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 16 (v := 7124483250831785133131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch046.checked 59 (v := 8305074871549196436555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 18 (v := 9485666492266607739979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 17 (v := 11846849733701430346827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 42 (v := 18930399458005898167371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 171 (v := 20110991078723309470795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 161 (v := 21291582699440720774219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch086.checked 37 (v := 22472174320158132077643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 109 (v := 37819865389484479022155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 174 (v := 40181048630919301629003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 190 (v := 75598797252441640731723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 3 (v := 76779388873159052035147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 103 (v := 77959980493876463338571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch177.checked 58 (v := 79140572114593874641995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 186 (v := 94488263183920221586507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 130 (v := 95668854804637632889931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 159 (v := 96849446425355044193355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 19 (v := 98030038046072455496779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 87 (v := 113377729115398802441291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 57 (v := 115738912356833625048139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 35 (v := 151156660978355964150859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 182 (v := 160601393944095254578251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 15 (v := 170046126909834545005643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 112 (v := 188935592841313125860427) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(144, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (336, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (368, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (400, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (464, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (496, [(11, 12)]), (576, [(0, 6), (4, 12), (5, 11), (11, 12)]), (608, [(0, 6), (4, 12), (5, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1104, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1136, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1360, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1392, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 40933526527317312587 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40933526527317312587) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40933526527317312587 keys moves eq walked)
end CedarLeaf3x31
