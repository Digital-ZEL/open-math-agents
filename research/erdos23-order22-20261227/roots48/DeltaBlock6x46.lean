import Batch008
import Batch017
import Batch023
import Batch028
import Batch052
import Batch056
import Batch060
import Batch076
import Batch080
import Batch084
import Batch098
import Batch101
import Batch103
import Batch116
import Batch120
import Batch124
import Batch139
import Batch141
import Batch143
import Batch150
import Batch152
import Batch157
import Batch236
import Batch257
import Group00
import Group01
import Group02
import Group03
import Group06
import Group07
import Group08
import Group09
import Group11
import Group13
import Group15
import Group16
import Group23
import Group24
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf6x42
def keys : List Nat := [29428490429155705931, 1210020111146567009355, 2390611731863978312779, 3571203352581389616203, 9474161456168446133323, 10654753076885857436747, 11835344697603268740171, 18918894421907736560715, 20099486042625147864139, 21280077663342559167563, 28363627387647026988107, 29544219008364438291531, 30724810629081849594955, 37808360353386317415499, 38988951974103728718923, 40169543594821140022347, 47253093319125607842891, 48433684939843019146315, 49614276560560430449739, 56697826284864898270283, 59059009526299720877131, 66142559250604188697675, 151145155942257802544203, 160589888907997092971595]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 98 (v := 29428490429155705931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 5 (v := 1210020111146567009355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 159 (v := 2390611731863978312779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch028.checked 54 (v := 3571203352581389616203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 27 (v := 9474161456168446133323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch056.checked 82 (v := 10654753076885857436747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 107 (v := 11835344697603268740171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 73 (v := 18918894421907736560715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch080.checked 128 (v := 20099486042625147864139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 98 (v := 21280077663342559167563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 43 (v := 28363627387647026988107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch101.checked 19 (v := 29544219008364438291531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 155 (v := 30724810629081849594955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 116 (v := 37808360353386317415499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch120.checked 189 (v := 38988951974103728718923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 95 (v := 40169543594821140022347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 143 (v := 47253093319125607842891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch141.checked 130 (v := 48433684939843019146315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 171 (v := 49614276560560430449739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 20 (v := 56697826284864898270283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 139 (v := 59059009526299720877131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch157.checked 131 (v := 66142559250604188697675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 147 (v := 151145155942257802544203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 39 (v := 160589888907997092971595) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(0, 4), (1, 10), (2, 11), (3, 12), (5, 6), (7, 8), (8, 9), (9, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(0, 4), (1, 10), (2, 11), (3, 12), (5, 6), (7, 9), (9, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (784, [(0, 10), (1, 8), (2, 9), (3, 4), (4, 5), (6, 11), (7, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2240, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 29428490429155705931 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 29428490429155705931) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 29428490429155705931 keys moves eq walked)
end DeltaLeaf6x42
namespace DeltaLeaf6x43
def keys : List Nat := [32310794190672823371, 9477043759929963250763, 18921776725669253678155, 28366509691408544105547, 37811242657147834532939, 47255975622887124960331, 56700708588626415387723, 151148038246019319661643]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 130 (v := 32310794190672823371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 56 (v := 9477043759929963250763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 96 (v := 18921776725669253678155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 68 (v := 28366509691408544105547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 141 (v := 37811242657147834532939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 162 (v := 47255975622887124960331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 41 (v := 56700708588626415387723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 179 (v := 151148038246019319661643) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(896, [(0, 8), (2, 11), (3, 12), (4, 11), (5, 10), (6, 7), (7, 9), (9, 12), (10, 11)])]
theorem walked : RowMask.check 32310794190672823371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32310794190672823371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32310794190672823371 keys moves eq walked)
end DeltaLeaf6x43
namespace DeltaLeaf6x44
def keys : List Nat := [32887254942976246859, 1213478875660387550283, 2394070496377798853707, 9477620220682266674251, 10658211841399677977675, 11838803462117089281099, 18922353186421557101643, 20102944807138968405067, 21283536427856379708491, 28367086152160847529035, 29547677772878258832459, 30728269393595670135883, 37811819117900137956427, 38992410738617549259851, 40173002359334960563275, 47256552083639428383819, 48437143704356839687243, 49617735325074250990667, 56701285049378718811211, 57881876670096130114635, 59062468290813541418059, 151148614706771623085131, 153509797948206445691979]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 55 (v := 32887254942976246859) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 59 (v := 1213478875660387550283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 42 (v := 2394070496377798853707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 12 (v := 9477620220682266674251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group06.checked 56 (v := 10658211841399677977675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group07.checked 3 (v := 11838803462117089281099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group08.checked 74 (v := 18922353186421557101643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 19 (v := 20102944807138968405067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 59 (v := 21283536427856379708491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 24 (v := 28367086152160847529035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 49 (v := 29547677772878258832459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group11.checked 78 (v := 30728269393595670135883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 6 (v := 37811819117900137956427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 53 (v := 38992410738617549259851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 84 (v := 40173002359334960563275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 42 (v := 47256552083639428383819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 64 (v := 48437143704356839687243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group15.checked 82 (v := 49617735325074250990667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 42 (v := 56701285049378718811211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 51 (v := 57881876670096130114635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group16.checked 63 (v := 59062468290813541418059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group23.checked 42 (v := 151148614706771623085131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group24.checked 25 (v := 153509797948206445691979) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (176, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (304, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (560, [(11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 8), (2, 11), (3, 12), (4, 11), (5, 10), (6, 7), (7, 9), (9, 12), (10, 11)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (2144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 32887254942976246859 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 32887254942976246859) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 32887254942976246859 keys moves eq walked)
end DeltaLeaf6x44
namespace DeltaLeaf6x45
def keys : List Nat := [33463715695279670347, 2394646957130102277195, 9478196681434570097739, 11839379922869392704587, 18922929647173860525131, 21284112888608683131979, 28367662612913150952523, 30728845854347973559371, 37812395578652441379915, 40173578820087263986763, 47257128544391731807307, 49618311785826554414155, 56701861510131022234699, 59063044751565844841547, 151149191167523926508619]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 140 (v := 33463715695279670347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 179 (v := 2394646957130102277195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 64 (v := 9478196681434570097739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 124 (v := 11839379922869392704587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch076.checked 99 (v := 18922929647173860525131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 106 (v := 21284112888608683131979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 75 (v := 28367662612913150952523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch103.checked 166 (v := 30728845854347973559371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 151 (v := 37812395578652441379915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 112 (v := 40173578820087263986763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 168 (v := 47257128544391731807307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 183 (v := 49618311785826554414155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 44 (v := 56701861510131022234699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch152.checked 145 (v := 59063044751565844841547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 188 (v := 151149191167523926508619) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (96, [(11, 12)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (224, [(11, 12)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (352, [(11, 12)]), (448, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (608, [(11, 12)]), (704, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (832, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)]), (896, [(0, 8), (2, 11), (3, 12), (4, 11), (5, 10), (6, 7), (7, 9), (9, 12), (10, 11)]), (2112, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 12), (11, 12)])]
theorem walked : RowMask.check 33463715695279670347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 33463715695279670347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 33463715695279670347 keys moves eq walked)
end DeltaLeaf6x45
namespace DeltaLeaf6x46
def keys : List Nat := [34040176447583093835, 1214631797164994397259, 2395223417882405700683, 3575815038599817004107, 20104097728643575252043, 38993563660122156106827, 40174155280839567410251]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Group00.checked 56 (v := 34040176447583093835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group01.checked 60 (v := 1214631797164994397259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group02.checked 43 (v := 2395223417882405700683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group03.checked 28 (v := 3575815038599817004107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group09.checked 20 (v := 20104097728643575252043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 54 (v := 38993563660122156106827) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Group13.checked 85 (v := 40174155280839567410251) (by decide +kernel))
ExactSlot.empty)))))))
def moves : PivotRows.Table := [(64, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (96, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (128, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (144, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (160, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (192, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (256, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (288, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (320, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (384, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (512, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (576, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (640, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)]), (768, [(0, 1), (2, 6), (3, 7), (4, 8), (5, 9), (10, 11)])]
theorem walked : RowMask.check 34040176447583093835 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 34040176447583093835) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 34040176447583093835 keys moves eq walked)
end DeltaLeaf6x46
