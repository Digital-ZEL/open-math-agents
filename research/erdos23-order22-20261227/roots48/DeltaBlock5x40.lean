import Batch009
import Batch010
import Batch024
import Batch034
import Batch035
import Batch044
import Batch052
import Batch053
import Batch061
import Batch077
import Batch084
import Batch089
import Batch098
import Batch104
import Batch117
import Batch124
import Batch130
import Batch131
import Batch169
import Batch170
import Batch176
import Batch182
import Batch189
import Batch190
import Batch192
import Batch198
import Batch199
import Batch201
import Batch204
import Batch207
import Batch209
import Batch215
import Batch217
import Batch220
import Batch237
import Batch238
import Batch249
import Batch257
import Batch269
import Batch273
import Batch277
import Batch286
import Batch291
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace DeltaLeaf5x35
def keys : List Nat := [39200203620733092939, 4761566686490378306635, 9483933169360023520331, 28373399100838604375115, 37818132066577894802507, 75597063929535056512075, 85041796895274346939467, 103931262826752927794251, 113375995792492218221643, 151154927655449379931211, 160599660621188670358603, 179489126552667251213387, 188933859518406541640779]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 99 (v := 39200203620733092939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch034.checked 184 (v := 4761566686490378306635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch052.checked 137 (v := 9483933169360023520331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 139 (v := 28373399100838604375115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 39 (v := 37818132066577894802507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 133 (v := 75597063929535056512075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 129 (v := 85041796895274346939467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 136 (v := 103931262826752927794251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 47 (v := 113375995792492218221643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch237.checked 142 (v := 151154927655449379931211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 113 (v := 160599660621188670358603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 132 (v := 179489126552667251213387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 44 (v := 188933859518406541640779) (by decide +kernel))
ExactSlot.empty)))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (256, [(7, 8)]), (320, [(11, 12)]), (448, [(11, 12)]), (576, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1216, [(11, 12)]), (1280, [(7, 8)]), (1344, [(11, 12)]), (1472, [(11, 12)]), (1600, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 39200203620733092939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 39200203620733092939) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 39200203620733092939 keys moves eq walked)
end DeltaLeaf5x35
namespace DeltaLeaf5x36
def keys : List Nat := [40353125125339939915, 2401536366560162546763, 4762719607994985153611, 7123902849429807760459, 9485086090864630367307, 11846269332299452974155, 28374552022343211222091, 30735735263778033828939, 37819284988082501649483, 40180468229517324256331, 42541651470952146863179, 75598216851039663359051, 77959400092474485965899, 85042949816778953786443, 87404133058213776393291, 103932415748257534641227, 106293598989692357248075, 113377148713996825068619, 115738331955431647675467, 151156080576953986778187, 160600813542693277205579, 179490279474171858060363, 188935012439911148487755]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch009.checked 169 (v := 40353125125339939915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 106 (v := 2401536366560162546763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 57 (v := 4762719607994985153611) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 2 (v := 7123902849429807760459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 6 (v := 9485086090864630367307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 6 (v := 11846269332299452974155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch098.checked 188 (v := 28374552022343211222091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch104.checked 16 (v := 30735735263778033828939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 99 (v := 37819284988082501649483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 170 (v := 40180468229517324256331) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch130.checked 182 (v := 42541651470952146863179) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch169.checked 177 (v := 75598216851039663359051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 91 (v := 77959400092474485965899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 159 (v := 85042949816778953786443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 66 (v := 87404133058213776393291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 156 (v := 103932415748257534641227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch209.checked 21 (v := 106293598989692357248075) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 81 (v := 113377148713996825068619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 55 (v := 115738331955431647675467) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 19 (v := 151156080576953986778187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 170 (v := 160600813542693277205579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch277.checked 175 (v := 179490279474171858060363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 103 (v := 188935012439911148487755) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(11, 12)]), (256, [(7, 8)]), (288, [(7, 8)]), (320, [(7, 8)]), (352, [(11, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1280, [(7, 8)]), (1312, [(7, 8)]), (1344, [(7, 8)]), (1376, [(11, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (9, 10), (10, 11), (11, 12)]), (1632, [(11, 12)]), (2304, [(7, 8)])]
theorem walked : RowMask.check 40353125125339939915 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 40353125125339939915) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 40353125125339939915 keys moves eq walked)
end DeltaLeaf5x36
namespace DeltaLeaf5x37
def keys : List Nat := [41506046629946786891, 9486239012369237214283, 18930971978108527641675, 37820437909587108496459, 75599369772544270206027, 85044102738283560633419, 94488835704022851060811, 113378301635501431915595, 151157233498458593625163, 170046699429937174479947, 188936165361415755334731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 3 (v := 41506046629946786891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 26 (v := 9486239012369237214283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 49 (v := 18930971978108527641675) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 114 (v := 37820437909587108496459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 6 (v := 75599369772544270206027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch189.checked 170 (v := 85044102738283560633419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch198.checked 191 (v := 94488835704022851060811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 92 (v := 113378301635501431915595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 44 (v := 151157233498458593625163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 21 (v := 170046699429937174479947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 116 (v := 188936165361415755334731) (by decide +kernel))
ExactSlot.empty)))))))))))
def moves : PivotRows.Table := [(384, [(11, 12)]), (1408, [(11, 12)])]
theorem walked : RowMask.check 41506046629946786891 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 41506046629946786891) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 41506046629946786891 keys moves eq walked)
end DeltaLeaf5x37
namespace DeltaLeaf5x38
def keys : List Nat := [42658968134553633867, 2403842209569376240715, 4765025451004198847563, 9487391933873844061259, 11848575175308666668107, 18932124899613134488651, 21293308141047957095499, 23654491382482779702347, 37821590831091715343435, 40182774072526537950283, 42543957313961360557131, 75600522694048877053003, 77961705935483699659851, 80322889176918522266699, 85045255659788167480395, 87406438901222990087243, 94489988625527457907787, 96851171866962280514635, 99212355108397103121483, 113379454557006038762571, 115740637798440861369419, 118101821039875683976267, 151158386419963200472139, 155880752902832845685835, 170047852351441781326923, 174770218834311426540619, 188937318282920362181707, 193659684765790007395403]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 32 (v := 42658968134553633867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 137 (v := 2403842209569376240715) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 89 (v := 4765025451004198847563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 51 (v := 9487391933873844061259) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 32 (v := 11848575175308666668107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 77 (v := 18932124899613134488651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 175 (v := 21293308141047957095499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch089.checked 181 (v := 23654491382482779702347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 140 (v := 37821590831091715343435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 184 (v := 40182774072526537950283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 11 (v := 42543957313961360557131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 34 (v := 75600522694048877053003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 112 (v := 77961705935483699659851) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 126 (v := 80322889176918522266699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 1 (v := 85045255659788167480395) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 79 (v := 87406438901222990087243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 22 (v := 94489988625527457907787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 165 (v := 96851171866962280514635) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 57 (v := 99212355108397103121483) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 113 (v := 113379454557006038762571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 60 (v := 115740637798440861369419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 8 (v := 118101821039875683976267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 72 (v := 151158386419963200472139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 96 (v := 155880752902832845685835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 48 (v := 170047852351441781326923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch273.checked 160 (v := 174770218834311426540619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 141 (v := 188937318282920362181707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 163 (v := 193659684765790007395403) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(96, [(11, 12)]), (192, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (224, [(11, 12)]), (352, [(11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(11, 12)]), (448, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (480, [(11, 12)]), (608, [(11, 12)]), (1120, [(11, 12)]), (1216, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1248, [(11, 12)]), (1376, [(11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(11, 12)]), (1472, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1504, [(11, 12)]), (1632, [(11, 12)])]
theorem walked : RowMask.check 42658968134553633867 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 42658968134553633867) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 42658968134553633867 keys moves eq walked)
end DeltaLeaf5x38
namespace DeltaLeaf5x39
def keys : List Nat := [43811889639160480843, 18933277821117741335627, 37822743752596322190411, 75601675615553483899979, 94491141547032064754763, 113380607478510645609547, 151159539341467807319115, 170049005272946388173899, 188938471204424969028683]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 40 (v := 43811889639160480843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 85 (v := 18933277821117741335627) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 146 (v := 37822743752596322190411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 42 (v := 75601675615553483899979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 29 (v := 94491141547032064754763) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 118 (v := 113380607478510645609547) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 80 (v := 151159539341467807319115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 56 (v := 170049005272946388173899) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 146 (v := 188938471204424969028683) (by decide +kernel))
ExactSlot.empty)))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 43811889639160480843 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 43811889639160480843) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 43811889639160480843 keys moves eq walked)
end DeltaLeaf5x39
namespace DeltaLeaf5x40
def keys : List Nat := [44964811143767327819, 2406148052578589934667, 18934430742622348182603, 21295613984057170789451, 37823896674100929037387, 40185079915535751644235, 75602828537058090746955, 77964011778492913353803, 94492294468536671601739, 96853477709971494208587, 113381760400015252456523, 115742943641450075063371, 151160692262972414166091, 170050158194450995020875, 188939624125929575875659]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 54 (v := 44964811143767327819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 147 (v := 2406148052578589934667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 97 (v := 18934430742622348182603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch084.checked 183 (v := 21295613984057170789451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 158 (v := 37823896674100929037387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch124.checked 189 (v := 40185079915535751644235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 56 (v := 75602828537058090746955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 120 (v := 77964011778492913353803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 39 (v := 94492294468536671601739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch201.checked 171 (v := 96853477709971494208587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 127 (v := 113381760400015252456523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch217.checked 62 (v := 115742943641450075063371) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 93 (v := 151160692262972414166091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 67 (v := 170050158194450995020875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 157 (v := 188939624125929575875659) (by decide +kernel))
ExactSlot.empty)))))))))))))))
def moves : PivotRows.Table := [(64, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (96, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (128, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (160, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (192, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (224, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (320, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (352, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (384, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (416, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (448, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (480, [(11, 12)]), (576, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (608, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1088, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1120, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1152, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1184, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (10, 11), (11, 12)]), (1216, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1248, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1344, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1376, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1408, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1440, [(0, 7), (3, 9), (4, 11), (5, 12), (6, 8), (8, 9), (9, 11), (10, 12)]), (1472, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1504, [(11, 12)]), (1600, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)]), (1632, [(0, 6), (4, 11), (5, 12), (8, 11), (9, 12), (10, 11), (11, 12)])]
theorem walked : RowMask.check 44964811143767327819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44964811143767327819) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44964811143767327819 keys moves eq walked)
end DeltaLeaf5x40
