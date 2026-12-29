import Batch011
import Batch025
import Batch035
import Batch078
import Batch085
import Batch090
import Batch170
import Batch171
import Batch176
import Batch182
import Batch199
import Batch202
import Batch204
import Batch239
import Batch249
import Batch269
import Batch273
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace CedarLeaf3x40
def keys : List Nat := [55345045334902899787, 75613208771249226318923, 151171072497163549738059]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 8 (v := 55345045334902899787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 165 (v := 75613208771249226318923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 36 (v := 151171072497163549738059) (by decide +kernel))
ExactSlot.empty)))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 55345045334902899787 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55345045334902899787) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 55345045334902899787 keys moves eq walked)
end CedarLeaf3x40
namespace CedarLeaf3x41
def keys : List Nat := [56497966839509746763, 2417681208274332353611, 4778864449709154960459, 18945963898318090601547, 23668330381187735815243, 75614361692753833165899, 77975544934188655772747, 80336728175623478379595, 94503827624232414020683, 99226194107102059234379, 151172225418668156585035, 155894591901537801798731, 170061691350146737439819, 174784057833016382653515]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 41 (v := 56497966839509746763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 31 (v := 2417681208274332353611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 179 (v := 4778864449709154960459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 6 (v := 18945963898318090601547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 38 (v := 23668330381187735815243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 180 (v := 75614361692753833165899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 159 (v := 77975544934188655772747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 191 (v := 80336728175623478379595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 109 (v := 94503827624232414020683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 87 (v := 99226194107102059234379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 69 (v := 151172225418668156585035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 147 (v := 155894591901537801798731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 77 (v := 170061691350146737439819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 168 (v := 174784057833016382653515) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (480, [(11, 12)]), (1120, [(11, 12)]), (1312, [(11, 12)]), (1376, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2240, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (11, 12)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (2496, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 56497966839509746763 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 56497966839509746763) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 56497966839509746763 keys moves eq walked)
end CedarLeaf3x41
namespace CedarLeaf3x42
def keys : List Nat := [57650888344116593739, 18947116819822697448523, 75615514614258440012875, 94504980545737020867659, 151173378340172763432011, 170062844271651344286795]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 54 (v := 57650888344116593739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 14 (v := 18947116819822697448523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 190 (v := 75615514614258440012875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 116 (v := 94504980545737020867659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 82 (v := 151173378340172763432011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 85 (v := 170062844271651344286795) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1344, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 57650888344116593739 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 57650888344116593739) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 57650888344116593739 keys moves eq walked)
end CedarLeaf3x42
namespace CedarLeaf3x43
def keys : List Nat := [58803809848723440715, 2419987051283546047563, 18948269741327304295499, 21309452982762126902347, 75616667535763046859851, 77977850777197869466699, 94506133467241627714635, 96867316708676450321483, 151174531261677370278987, 170063997193155951133771]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch011.checked 73 (v := 58803809848723440715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch025.checked 37 (v := 2419987051283546047563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch078.checked 29 (v := 18948269741327304295499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch085.checked 35 (v := 21309452982762126902347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch171.checked 7 (v := 75616667535763046859851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 163 (v := 77977850777197869466699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 120 (v := 94506133467241627714635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch202.checked 2 (v := 96867316708676450321483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch239.checked 98 (v := 151174531261677370278987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 97 (v := 170063997193155951133771) (by decide +kernel))
ExactSlot.empty))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12)]), (96, [(0, 6), (4, 11), (5, 12)]), (128, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (160, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (416, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12)]), (1120, [(0, 6), (4, 11), (5, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (9, 11), (10, 12)]), (1376, [(11, 12)]), (2176, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8)]), (2432, [(0, 7), (3, 9), (4, 10), (5, 12), (6, 8), (8, 9), (9, 10), (10, 12), (11, 12)])]
theorem walked : RowMask.check 58803809848723440715 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 58803809848723440715) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 58803809848723440715 keys moves eq walked)
end CedarLeaf3x43
