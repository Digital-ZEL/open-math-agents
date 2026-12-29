import Batch005
import Batch006
import Batch007
import Batch008
import Batch022
import Batch023
import Batch032
import Batch033
import Batch034
import Batch042
import Batch043
import Batch051
import Batch060
import Batch075
import Batch084
import Batch088
import Batch089
import Batch115
import Batch116
import Batch123
import Batch124
import Batch129
import Batch130
import Batch134
import Batch139
import Batch143
import Batch167
import Batch168
import Batch181
import Batch214
import Batch219
import Batch235
import Batch236
import Batch248
import Batch256
import Batch257
import Batch267
import Batch268
import Batch273
import Batch306
import Batch307
import Batch312
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchLeaf6x23
def keys : List Nat := [13273534719855101003, 2374456776154677707851, 4735640017589500314699, 7096823259024322921547, 40153388639111839417419, 44875755121981484631115]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch005.checked 133 (v := 13273534719855101003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch022.checked 43 (v := 2374456776154677707851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch032.checked 135 (v := 4735640017589500314699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch042.checked 103 (v := 7096823259024322921547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 67 (v := 40153388639111839417419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 3 (v := 44875755121981484631115) (by decide +kernel))
ExactSlot.empty))))))
def moves : PivotRows.Table := [(16, [(3, 4), (6, 7), (10, 11)]), (48, [(3, 4), (6, 7), (10, 11)]), (80, [(3, 4), (6, 7), (10, 11)]), (112, [(3, 4), (6, 7), (10, 11)]), (128, [(3, 4), (6, 7), (10, 11)]), (160, [(3, 4), (6, 7), (10, 11)]), (192, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (224, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (512, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (576, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (640, [(3, 4), (6, 7), (10, 11)]), (672, [(3, 4), (6, 7), (10, 11)]), (704, [(0, 6), (4, 11), (5, 12), (7, 8), (9, 11), (10, 12)]), (1024, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1040, [(3, 4), (6, 7), (10, 11)]), (1088, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1104, [(3, 4), (6, 7), (10, 11)]), (1536, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (1600, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (2048, [(3, 4), (6, 7), (10, 11)]), (2176, [(3, 4), (6, 7), (10, 11)]), (2560, [(3, 4), (6, 7), (10, 11)]), (2688, [(3, 4), (6, 7), (10, 11)]), (3072, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)]), (3584, [(0, 8), (3, 10), (4, 11), (5, 9), (6, 7)])]
theorem walked : RowMask.check 13273534719855101003 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 13273534719855101003) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 13273534719855101003 keys moves eq walked)
end BirchLeaf6x23
namespace BirchLeaf6x24
def keys : List Nat := [18461681490585912395, 37797393544447747621963, 75576325407404909331531, 151134189133319232750667, 226692052859233556169803]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch006.checked 143 (v := 18461681490585912395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 52 (v := 37797393544447747621963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 70 (v := 75576325407404909331531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 22 (v := 151134189133319232750667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch306.checked 147 (v := 226692052859233556169803) (by decide +kernel))
ExactSlot.empty)))))
def moves : PivotRows.Table := [(1536, [(11, 12)])]
theorem walked : RowMask.check 18461681490585912395 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 18461681490585912395) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 18461681490585912395 keys moves eq walked)
end BirchLeaf6x24
namespace BirchLeaf6x25
def keys : List Nat := [19614602995192759371, 2380797844430015366219, 4741981085864837973067, 9464347568734483186763, 18909080534473773614155, 23631447017343418827851, 37798546465952354468939, 40159729707387177075787, 42520912948821999682635, 47243279431691644896331, 75577478328909516178507, 80299844811779161392203, 113356410191866677888075, 118078776674736323101771, 151135342054823839597643, 155857708537693484811339, 160580075020563130025035, 170024807986302420452427, 174747174469172065666123, 226693205780738163016779, 231415572263607808230475]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 24 (v := 19614602995192759371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 5 (v := 2380797844430015366219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 81 (v := 4741981085864837973067) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 24 (v := 9464347568734483186763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 34 (v := 18909080534473773614155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch088.checked 171 (v := 23631447017343418827851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 109 (v := 37798546465952354468939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch123.checked 174 (v := 40159729707387177075787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 140 (v := 42520912948821999682635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 0 (v := 47243279431691644896331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch167.checked 137 (v := 75577478328909516178507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 7 (v := 80299844811779161392203) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 86 (v := 113356410191866677888075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 100 (v := 118078776674736323101771) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 94 (v := 151135342054823839597643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 120 (v := 155857708537693484811339) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 108 (v := 160580075020563130025035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 92 (v := 170024807986302420452427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 65 (v := 174747174469172065666123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 19 (v := 226693205780738163016779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 64 (v := 231415572263607808230475) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (160, [(11, 12)]), (192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (288, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (672, [(11, 12)]), (704, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (736, [(11, 12)]), (2240, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (2496, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 19614602995192759371 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 19614602995192759371) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 19614602995192759371 keys moves eq walked)
end BirchLeaf6x25
namespace BirchLeaf6x26
def keys : List Nat := [20767524499799606347, 4743134007369444820043, 9465500490239090033739, 18910233455978380461131, 37799699387456961315915, 42522065870326606529611, 47244432353196251743307, 75578631250414123025483, 80300997733283768239179, 113357563113371284735051, 151136494976328446444619, 160581227942067736872011, 170025960907807027299403, 226694358702242769863755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 89 (v := 20767524499799606347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 138 (v := 4743134007369444820043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 81 (v := 9465500490239090033739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 85 (v := 18910233455978380461131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 158 (v := 37799699387456961315915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch129.checked 181 (v := 42522065870326606529611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 41 (v := 47244432353196251743307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 6 (v := 75578631250414123025483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 60 (v := 80300997733283768239179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 109 (v := 113357563113371284735051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch235.checked 155 (v := 151136494976328446444619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch256.checked 162 (v := 160581227942067736872011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 140 (v := 170025960907807027299403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 74 (v := 226694358702242769863755) (by decide +kernel))
ExactSlot.empty))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (320, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (1600, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 20767524499799606347 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 20767524499799606347) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 20767524499799606347 keys moves eq walked)
end BirchLeaf6x26
namespace BirchLeaf6x27
def keys : List Nat := [21920446004406453323, 2383103687439229060171, 4744286928874051667019, 7105470170308874273867, 9466653411743696880715, 11827836653178519487563, 18911386377482987308107, 21272569618917809914955, 23633752860352632521803, 37800852308961568162891, 40162035550396390769739, 42523218791831213376587, 44884402033266035983435, 47245585274700858590283, 49606768516135681197131, 75579784171918729872459, 80302150654788375086155, 113358716034875891582027, 118081082517745536795723, 151137647897833053291595, 160582380863572343718987, 170027113829311634146379, 226695511623747376710731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 130 (v := 21920446004406453323) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 67 (v := 2383103687439229060171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch033.checked 174 (v := 4744286928874051667019) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch043.checked 43 (v := 7105470170308874273867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch051.checked 118 (v := 9466653411743696880715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch060.checked 44 (v := 11827836653178519487563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 115 (v := 18911386377482987308107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 28 (v := 21272569618917809914955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 11 (v := 23633752860352632521803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch115.checked 190 (v := 37800852308961568162891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 29 (v := 40162035550396390769739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 13 (v := 42523218791831213376587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch134.checked 91 (v := 44884402033266035983435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch139.checked 70 (v := 47245585274700858590283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch143.checked 128 (v := 49606768516135681197131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 47 (v := 75579784171918729872459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 95 (v := 80302150654788375086155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 123 (v := 113358716034875891582027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 112 (v := 118081082517745536795723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 2 (v := 151137647897833053291595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 5 (v := 160582380863572343718987) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch267.checked 169 (v := 170027113829311634146379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 113 (v := 226695511623747376710731) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (9, 10), (10, 12), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (416, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)]), (448, [(0, 6), (4, 12), (5, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (704, [(0, 6), (4, 12), (5, 11), (10, 12)]), (736, [(11, 12)]), (2432, [(0, 7), (3, 4), (4, 10), (5, 12), (6, 7), (7, 8), (8, 10), (9, 12), (11, 12)])]
theorem walked : RowMask.check 21920446004406453323 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 21920446004406453323) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 21920446004406453323 keys moves eq walked)
end BirchLeaf6x27
namespace BirchLeaf6x28
def keys : List Nat := [23073367509013300299, 18912539298987594155083, 37802005230466175009867, 75580937093423336719435, 113359868956380498429003, 151138800819337660138571, 170028266750816240993355, 226696664545251983557707]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch007.checked 170 (v := 23073367509013300299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 149 (v := 18912539298987594155083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 30 (v := 37802005230466175009867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 84 (v := 75580937093423336719435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 140 (v := 113359868956380498429003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 39 (v := 151138800819337660138571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 7 (v := 170028266750816240993355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 148 (v := 226696664545251983557707) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := []
theorem walked : RowMask.check 23073367509013300299 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23073367509013300299) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 23073367509013300299 keys moves eq walked)
end BirchLeaf6x28
namespace BirchLeaf6x29
def keys : List Nat := [24226289013620147275, 2385409530448442754123, 4746592771883265360971, 18913692220492201002059, 21274875461927023608907, 23636058703361846215755, 37803158151970781856843, 40164341393405604463691, 42525524634840427070539, 75582090014927943566411, 80304456497797588780107, 113361021877885105275979, 118083388360754750489675, 151139953740842266985547, 155862320223711912199243, 170029419672320847840331, 174751786155190493054027, 226697817466756590404683, 231420183949626235618379]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch008.checked 15 (v := 24226289013620147275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch023.checked 110 (v := 2385409530448442754123) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 18 (v := 4746592771883265360971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch075.checked 185 (v := 18913692220492201002059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 58 (v := 21274875461927023608907) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 39 (v := 23636058703361846215755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch116.checked 56 (v := 37803158151970781856843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 60 (v := 40164341393405604463691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 38 (v := 42525524634840427070539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch168.checked 114 (v := 75582090014927943566411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch181.checked 124 (v := 80304456497797588780107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch214.checked 153 (v := 113361021877885105275979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch219.checked 123 (v := 118083388360754750489675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch236.checked 74 (v := 151139953740842266985547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch248.checked 170 (v := 155862320223711912199243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch268.checked 41 (v := 170029419672320847840331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 97 (v := 174751786155190493054027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch307.checked 173 (v := 226697817466756590404683) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch312.checked 101 (v := 231420183949626235618379) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (352, [(11, 12)]), (608, [(11, 12)])]
theorem walked : RowMask.check 24226289013620147275 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 24226289013620147275) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 24226289013620147275 keys moves eq walked)
end BirchLeaf6x29
