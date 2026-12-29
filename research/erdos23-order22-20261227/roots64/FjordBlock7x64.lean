import Batch010
import Batch017
import Batch024
import Batch035
import Batch044
import Batch053
import Batch061
import Batch066
import Batch069
import Batch077
import Batch081
import Batch090
import Batch099
import Batch107
import Batch117
import Batch118
import Batch121
import Batch131
import Batch140
import Batch146
import Batch150
import Batch154
import Batch158
import Batch161
import Batch170
import Batch174
import Batch176
import Batch182
import Batch186
import Batch190
import Batch192
import Batch194
import Batch195
import Batch199
import Batch200
import Batch204
import Batch207
import Batch210
import Batch215
import Batch216
import Batch220
import Batch222
import Batch224
import Batch225
import Batch226
import Batch227
import Batch228
import Batch238
import Batch244
import Batch249
import Batch252
import Batch257
import Batch258
import Batch260
import Batch262
import Batch263
import Batch269
import Batch286
import Batch287
import Batch291
import Batch295
import Batch297
import Batch298
import LastRow
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordLeaf7x61
def keys : List Nat := [44964293144991532107, 2406147534579814138955, 4767330776014636745803, 7128514017449459352651, 9489697258884281959499, 11850880500319104566347, 14212063741753927173195, 16573246983188749780043, 18934430224623572386891, 23656796707493217600587, 28379163190362862814283, 33101529673232508027979, 56713362087580734096459, 61435728570450379310155, 75602828019059314951243, 77964011260494137558091, 80325194501928960164939, 82686377743363782771787, 94492293950537895806027, 99214660433407541019723, 132271225813495057515595, 136993592296364702729291, 151160691744973638370379, 170050157676452219225163, 207829089539409380934731]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 52 (v := 44964293144991532107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 145 (v := 2406147534579814138955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 103 (v := 4767330776014636745803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 28 (v := 7128514017449459352651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 63 (v := 9489697258884281959499) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 39 (v := 11850880500319104566347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 44 (v := 14212063741753927173195) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 136 (v := 16573246983188749780043) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 95 (v := 18934430224623572386891) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 0 (v := 23656796707493217600587) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 33 (v := 28379163190362862814283) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 65 (v := 33101529673232508027979) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 115 (v := 56713362087580734096459) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 93 (v := 61435728570450379310155) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 54 (v := 75602828019059314951243) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 118 (v := 77964011260494137558091) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 140 (v := 80325194501928960164939) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 32 (v := 82686377743363782771787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 37 (v := 94492293950537895806027) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 67 (v := 99214660433407541019723) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 32 (v := 132271225813495057515595) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 5 (v := 136993592296364702729291) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 91 (v := 151160691744973638370379) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch269.checked 65 (v := 170050157676452219225163) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch298.checked 161 (v := 207829089539409380934731) (by decide +kernel))
ExactSlot.empty)))))))))))))))))))))))))
def moves : PivotRows.Table := [(512, [(8, 9)]), (576, [(8, 9)]), (640, [(8, 9)]), (704, [(8, 9)]), (896, [(0, 7), (5, 12), (6, 11), (11, 12)]), (960, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1152, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1184, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1216, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1248, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1408, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1472, [(0, 7), (2, 3), (5, 11), (6, 12), (8, 10), (9, 11), (10, 12), (11, 12)]), (1536, [(8, 9)]), (1600, [(8, 9)]), (1664, [(8, 9)]), (1728, [(8, 9)]), (1920, [(0, 7), (5, 12), (6, 11), (11, 12)]), (1984, [(0, 7), (5, 12), (6, 11), (11, 12)]), (2560, [(8, 9)])]
theorem walked : RowMask.check 44964293144991532107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 44964293144991532107) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 44964293144991532107 keys moves eq walked)
end FjordLeaf7x61
namespace FjordLeaf7x62
def keys : List Nat := [46117214649598379083, 18935583146128179233867, 37825049077606760088651, 75603980940563921798219, 94493446872042502653003, 113382912803521083507787, 151161844666478245217355, 188940776529435406926923]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 63 (v := 46117214649598379083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 104 (v := 18935583146128179233867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 165 (v := 37825049077606760088651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 64 (v := 75603980940563921798219) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 45 (v := 94493446872042502653003) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 132 (v := 113382912803521083507787) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 101 (v := 151161844666478245217355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 164 (v := 188940776529435406926923) (by decide +kernel))
ExactSlot.empty))))))))
def moves : PivotRows.Table := [(768, [(11, 12)]), (1792, [(11, 12)])]
theorem walked : RowMask.check 46117214649598379083 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46117214649598379083) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46117214649598379083 keys moves eq walked)
end FjordLeaf7x62
namespace FjordLeaf7x63
def keys : List Nat := [46693675401901802571, 1227285296119313105995, 2407876916836724409419, 4769060158271547016267, 7130243399706369623115, 9491426641141192229963, 11852609882576014836811, 14213793124010837443659, 16574976365445660050507, 18936159606880482657355, 20116751227597893960779, 23658526089750127871051, 28380892572619773084747, 33103259055489418298443, 37825625538359063512139, 39006217159076474815563, 42547992021228708725835, 47270358504098353939531, 51992724986967999153227, 56715091469837644366923, 61437457952707289580619, 66159824435576934794315, 70882190918446580008011, 75604557401316225221707, 76785149022033636525131, 77965740642751047828555, 80326923884185870435403, 82688107125620693042251, 85049290367055515649099, 87410473608490338255947, 89771656849925160862795, 92132840091359983469643, 94494023332794806076491, 95674614953512217379915, 99216389815664451290187, 103938756298534096503883, 108661122781403741717579, 113383489264273386931275, 114564080884990798234699, 118105855747143032144971, 122828222230012677358667, 127550588712882322572363, 132272955195751967786059, 136995321678621612999755, 141717688161491258213451, 146440054644360903427147, 151162421127230548640843, 153523604368665371247691, 155884787610100193854539, 158245970851535016461387, 160607154092969839068235, 162968337334404661675083, 165329520575839484281931, 167690703817274306888779, 188941352990187710350411, 193663719473057355564107, 198386085955927000777803, 203108452438796645991499]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 88 (v := 46693675401901802571) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch017.checked 137 (v := 1227285296119313105995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch024.checked 156 (v := 2407876916836724409419) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 109 (v := 4769060158271547016267) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch044.checked 35 (v := 7130243399706369623115) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 68 (v := 9491426641141192229963) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch061.checked 44 (v := 11852609882576014836811) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch066.checked 46 (v := 14213793124010837443659) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch069.checked 139 (v := 16574976365445660050507) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 126 (v := 18936159606880482657355) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch081.checked 1 (v := 20116751227597893960779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 3 (v := 23658526089750127871051) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 38 (v := 28380892572619773084747) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch107.checked 66 (v := 33103259055489418298443) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch117.checked 186 (v := 37825625538359063512139) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch121.checked 20 (v := 39006217159076474815563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 27 (v := 42547992021228708725835) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 96 (v := 47270358504098353939531) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch146.checked 83 (v := 51992724986967999153227) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 117 (v := 56715091469837644366923) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch154.checked 94 (v := 61437457952707289580619) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 21 (v := 66159824435576934794315) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch161.checked 49 (v := 70882190918446580008011) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 79 (v := 75604557401316225221707) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch174.checked 27 (v := 76785149022033636525131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch176.checked 128 (v := 77965740642751047828555) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 145 (v := 80326923884185870435403) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch186.checked 38 (v := 82688107125620693042251) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 15 (v := 85049290367055515649099) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch192.checked 87 (v := 87410473608490338255947) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch194.checked 56 (v := 89771656849925160862795) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch195.checked 14 (v := 92132840091359983469643) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 59 (v := 94494023332794806076491) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch200.checked 146 (v := 95674614953512217379915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 69 (v := 99216389815664451290187) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 182 (v := 103938756298534096503883) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch210.checked 99 (v := 108661122781403741717579) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 145 (v := 113383489264273386931275) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch216.checked 156 (v := 114564080884990798234699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 17 (v := 118105855747143032144971) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 159 (v := 122828222230012677358667) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch224.checked 60 (v := 127550588712882322572363) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 33 (v := 132272955195751967786059) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch226.checked 6 (v := 136995321678621612999755) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 90 (v := 141717688161491258213451) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch228.checked 116 (v := 146440054644360903427147) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 126 (v := 151162421127230548640843) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch244.checked 83 (v := 153523604368665371247691) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch249.checked 104 (v := 155884787610100193854539) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch252.checked 96 (v := 158245970851535016461387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch257.checked 190 (v := 160607154092969839068235) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch260.checked 146 (v := 162968337334404661675083) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch262.checked 164 (v := 165329520575839484281931) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch263.checked 179 (v := 167690703817274306888779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch286.checked 184 (v := 188941352990187710350411) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch291.checked 167 (v := 193663719473057355564107) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 111 (v := 198386085955927000777803) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch297.checked 42 (v := 203108452438796645991499) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
def moves : PivotRows.Table := [(48, [(11, 12)]), (80, [(11, 12)]), (112, [(11, 12)]), (336, [(11, 12)]), (592, [(11, 12)]), (784, [(11, 12)]), (848, [(11, 12)]), (1072, [(11, 12)]), (1104, [(11, 12)]), (1136, [(11, 12)]), (1360, [(11, 12)]), (1616, [(11, 12)]), (1808, [(11, 12)]), (1872, [(11, 12)])]
theorem walked : RowMask.check 46693675401901802571 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 46693675401901802571) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 46693675401901802571 keys moves eq walked)
end FjordLeaf7x63
namespace FjordLeaf7x64
def keys : List Nat := [48423057658812073035, 4770789540528457286731, 9493156023398102500427, 18937888989137392927819, 23660255472007038141515, 28382621954876683355211, 37827354920615973782603, 42549721403485618996299, 47272087886355264209995, 56716820852094554637387, 66161553817833845064779, 75606286783573135492171, 80328653266442780705867, 85051019749312425919563, 94495752715051716346955, 99218119197921361560651, 103940485680791006774347, 113385218646530297201739, 118107585129399942415435, 122829951612269587629131, 132274684578008878056523, 141719417543748168483915, 151164150509487458911307, 160608883475226749338699, 188943082372444620620875, 198387815338183911048267]
theorem checked : ExactSlot.covered keys :=
  (ExactSlot.add (ExactSlot.entry Batch010.checked 116 (v := 48423057658812073035) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch035.checked 133 (v := 4770789540528457286731) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch053.checked 89 (v := 9493156023398102500427) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch077.checked 151 (v := 18937888989137392927819) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch090.checked 20 (v := 23660255472007038141515) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch099.checked 56 (v := 28382621954876683355211) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch118.checked 15 (v := 37827354920615973782603) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch131.checked 45 (v := 42549721403485618996299) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch140.checked 110 (v := 47272087886355264209995) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch150.checked 121 (v := 56716820852094554637387) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch158.checked 23 (v := 66161553817833845064779) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch170.checked 96 (v := 75606286783573135492171) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch182.checked 160 (v := 80328653266442780705867) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch190.checked 22 (v := 85051019749312425919563) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch199.checked 76 (v := 94495752715051716346955) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch204.checked 78 (v := 99218119197921361560651) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch207.checked 188 (v := 103940485680791006774347) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch215.checked 161 (v := 113385218646530297201739) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch220.checked 28 (v := 118107585129399942415435) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch222.checked 165 (v := 122829951612269587629131) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch225.checked 36 (v := 132274684578008878056523) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch227.checked 91 (v := 141719417543748168483915) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch238.checked 152 (v := 151164150509487458911307) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch258.checked 15 (v := 160608883475226749338699) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch287.checked 12 (v := 188943082372444620620875) (by decide +kernel))
(ExactSlot.add (ExactSlot.entry Batch295.checked 121 (v := 198387815338183911048267) (by decide +kernel))
ExactSlot.empty))))))))))))))))))))))))))
def moves : PivotRows.Table := [(192, [(11, 12)]), (448, [(11, 12)]), (704, [(11, 12)]), (832, [(11, 12)]), (960, [(11, 12)]), (1216, [(11, 12)]), (1472, [(11, 12)]), (1728, [(11, 12)]), (1856, [(11, 12)]), (1984, [(11, 12)])]
theorem walked : RowMask.check 48423057658812073035 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 48423057658812073035) : LiveBranch.Valid H := by
  exact ExactSlot.finish peak checked (RowMask.step peak 48423057658812073035 keys moves eq walked)
end FjordLeaf7x64
