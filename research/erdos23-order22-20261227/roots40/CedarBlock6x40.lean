import Batch009
import Batch011
import Batch017
import Batch024
import Batch035
import Batch036
import Batch039
import Batch043
import Batch052
import Batch053
import Batch056
import Batch060
import Batch076
import Batch077
import Batch078
import Batch084
import Batch089
import Batch093
import Batch098
import Batch099
import Batch117
import Batch118
import Batch124
import Batch130
import Batch134
import Batch150
import Batch152
import Batch154
import Batch155
import Batch237
import Batch238
import Batch239
import Batch244
import Batch257
import Batch260
import Batch268
import Batch286
import Batch289
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf6x37
def keys : List Nat := [39214259780603806795, 4761580742650249020491, 9483947225519894234187, 18928680191259184661579, 28373413156998475088971, 37818146122737765516363, 56707612054216346371147, 151154941711609250645067, 160599674677348541072459, 170044407643087831499851, 188933873574566412354635, 207823339506044993209419]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 119 (v := 39214259780603806795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 10 (v := 4761580742650249020491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 154 (v := 9483947225519894234187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 183 (v := 18928680191259184661579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 152 (v := 28373413156998475088971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 56 (v := 37818146122737765516363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 79 (v := 56707612054216346371147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 162 (v := 151154941711609250645067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 130 (v := 160599674677348541072459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 157 (v := 170044407643087831499851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 61 (v := 188933873574566412354635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 126 (v := 207823339506044993209419) (by decide +kernel))
ExactSlot.empty))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (832, [(11, 12)]), (2432, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 39214259780603806795 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39214259780603806795) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39214259780603806795 keys moves eq walked)
end CedarLeaf6x37
namespace CedarLeaf6x38
def keys : List Nat := [39790720532907230283, 1220382341250318533707, 2400973961967729837131, 4762157203402552443979, 5942748824119963747403, 7123340444837375050827, 9484523686272197657675, 10665115306989608961099, 11845706927707020264523, 18929256652011488085067, 21290439893446310691915, 23651623134881133298763, 26012806376315955905611, 28373989617750778512459, 37818722583490068939851, 40179905824924891546699, 42541089066359714153547, 44902272307794536760395, 56708188514968649794635, 59069371756403472401483, 61430554997838295008331, 63791738239273117615179, 151155518172361554068555, 153516701413796376675403, 160600251138100844495947, 162961434379535667102795, 170044984103840134923339, 188934450035318715778123, 191295633276753538384971, 207823915966797296632907]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 155 (v := 39790720532907230283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 96 (v := 1220382341250318533707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 92 (v := 2400973961967729837131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 45 (v := 4762157203402552443979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch039.checked 76 (v := 5942748824119963747403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 182 (v := 7123340444837375050827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 186 (v := 9484523686272197657675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 114 (v := 10665115306989608961099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 185 (v := 11845706927707020264523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 19 (v := 18929256652011488085067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 147 (v := 21290439893446310691915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 152 (v := 23651623134881133298763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch093.checked 65 (v := 26012806376315955905611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 178 (v := 28373989617750778512459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 88 (v := 37818722583490068939851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 161 (v := 40179905824924891546699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 172 (v := 42541089066359714153547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 166 (v := 44902272307794536760395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 91 (v := 56708188514968649794635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 155 (v := 59069371756403472401483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 79 (v := 61430554997838295008331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch155.checked 119 (v := 63791738239273117615179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 5 (v := 151155518172361554068555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 55 (v := 153516701413796376675403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 160 (v := 160600251138100844495947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 136 (v := 162961434379535667102795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 184 (v := 170044984103840134923339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 92 (v := 188934450035318715778123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch289.checked 13 (v := 191295633276753538384971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 138 (v := 207823915966797296632907) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (112, [(11, 12)]), (176, [(11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (208, [(11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (240, [(11, 12)]), (416, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 12), (8, 10), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (2336, [(0, 10), (1, 8), (2, 11), (3, 5), (4, 7), (6, 12), (9, 12)]), (2432, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 9), (5, 12), (6, 8), (7, 11), (8, 10), (9, 12), (10, 11), (11, 12)]), (2464, [(0, 7), (1, 10), (2, 12), (3, 10), (4, 12), (5, 9), (6, 8), (7, 9), (8, 11), (11, 12)]), (2848, [(0, 10), (1, 8), (2, 11), (3, 5), (4, 7), (6, 12), (9, 12)])]
theorem walked : RowMask.check 39790720532907230283 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39790720532907230283) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39790720532907230283 keys moves eq walked)
end CedarLeaf6x38
namespace CedarLeaf6x39
def keys : List Nat := [55355160845099664459, 37834287023802261374027, 151171082612673746502731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 24 (v := 55355160845099664459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 91 (v := 37834287023802261374027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 52 (v := 151171082612673746502731) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55355160845099664459 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55355160845099664459) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55355160845099664459 keys moves eq walked)
end CedarLeaf6x39
namespace CedarLeaf6x40
def keys : List Nat := [57661003854313358411, 4780027486723958572107, 9502393969593603785803, 18947126935332894213195, 28391859901072184640587, 37836592866811475067979, 56726058798290055922763]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 66 (v := 57661003854313358411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch036.checked 5 (v := 4780027486723958572107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 174 (v := 9502393969593603785803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 24 (v := 18947126935332894213195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 127 (v := 28391859901072184640587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 117 (v := 37836592866811475067979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 137 (v := 56726058798290055922763) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(0, 6), (1, 3), (2, 11), (3, 12), (4, 12), (5, 11), (6, 9), (7, 10), (8, 9), (9, 12), (10, 11)]), (832, [(11, 12)]), (2048, [(0, 10), (1, 3), (2, 11), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 12), (10, 12)]), (2176, [(0, 7), (1, 10), (2, 9), (3, 12), (4, 10), (5, 9), (6, 11), (7, 12), (9, 10), (10, 12), (11, 12)]), (2304, [(0, 10), (1, 3), (2, 11), (3, 7), (4, 5), (5, 8), (6, 9), (7, 9), (8, 10), (9, 12), (10, 12)]), (2432, [(0, 7), (1, 10), (2, 9), (3, 12), (4, 10), (5, 9), (6, 11), (7, 12), (9, 12), (11, 12)])]
theorem walked : RowMask.check 57661003854313358411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57661003854313358411) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57661003854313358411 keys moves eq walked)
end CedarLeaf6x40
